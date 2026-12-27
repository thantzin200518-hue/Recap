# CINE RECAP API

Local base URL: `http://127.0.0.1:8000`

- `GET /health` — health check
- `POST /api/recaps/generate` — create a recap draft from authorized source material

Example:
```json
{
  "title": "Example Film",
  "source_text": "At least 100 characters of authorized synopsis or story material...",
  "language": "my",
  "length": "standard"
}
```

Possible languages: `my`, `en`. Lengths: `short`, `standard`, `detailed`.

The endpoint returns `status: draft_review_required`; review generated content before publishing. Add authentication, rate limiting, quotas, request logging without sensitive source text, and HTTPS before production.
