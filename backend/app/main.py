import os
from typing import Literal
from dotenv import load_dotenv
from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel, Field

load_dotenv()
app = FastAPI(title="CINE RECAP API", version="0.2.0")
app.add_middleware(
    CORSMiddleware,
    allow_origins=os.getenv("CORS_ORIGINS", "http://localhost").split(","),
    allow_credentials=False,
    allow_methods=["GET", "POST"],
    allow_headers=["Content-Type", "Authorization"],
)

class RecapRequest(BaseModel):
    title: str = Field(min_length=1, max_length=200)
    source_text: str = Field(min_length=100, max_length=30000,
        description="Authorized synopsis/story material supplied by the content owner.")
    language: Literal["my", "en"] = "en"
    length: Literal["short", "standard", "detailed"] = "standard"

class RecapResponse(BaseModel):
    title: str
    language: str
    recap: str
    status: str

@app.get("/health")
def health():
    return {"status": "ok", "service": "cine-recap-api"}

@app.post("/api/recaps/generate", response_model=RecapResponse)
def generate_recap(payload: RecapRequest):
    if not os.getenv("OPENAI_API_KEY"):
        raise HTTPException(status_code=503, detail="AI service is not configured on the server.")
    try:
        from openai import OpenAI
        client = OpenAI(api_key=os.environ["OPENAI_API_KEY"])
        language_name = "Burmese (Myanmar)" if payload.language == "my" else "English"
        length_guide = {
            "short": "150-250 words",
            "standard": "400-600 words",
            "detailed": "800-1000 words",
        }[payload.length]
        response = client.responses.create(
            model=os.getenv("OPENAI_MODEL", "gpt-4.1-mini"),
            input=[
                {"role": "system", "content":
                 "Create an original movie-story recap based only on the supplied authorized source material. "
                 "Do not invent events, dialogue, or facts. Do not reproduce long passages verbatim. "
                 "Use these headings: Introduction, Beginning, Main Story, Climax, Ending. "
                 "Write naturally in the requested language. This is a draft that requires human review."},
                {"role": "user", "content":
                 f"Title: {payload.title}\nLanguage: {language_name}\nLength: {length_guide}\n\n"
                 f"Authorized source material:\n{payload.source_text}"},
            ],
        )
        recap = response.output_text.strip()
        if not recap:
            raise HTTPException(status_code=502, detail="AI returned an empty recap.")
        return RecapResponse(title=payload.title, language=payload.language,
                             recap=recap, status="draft_review_required")
    except HTTPException:
        raise
    except Exception as exc:
        # Avoid returning provider internals or secrets to the client.
        raise HTTPException(status_code=502, detail=f"Recap generation failed: {type(exc).__name__}") from exc
