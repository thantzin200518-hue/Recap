# Database Plan

Suggested Firestore collections:

- `users/{uid}`: display name, preferred language, preferences
- `movies/{movieId}`: licensed metadata, poster/backdrop URLs, genres
- `recaps/{recapId}`: movie ID, status, chapters, language versions
- `audio_recaps/{audioId}`: recap ID, language, voice, storage URL, duration
- `users/{uid}/watchlist/{movieId}`: saved movie reference and timestamp
- `users/{uid}/history/{movieId}`: progress and last opened timestamp
- `ai_jobs/{jobId}`: job status, error code, timestamps

Use Firebase Security Rules so users can only read/write their own private profile, watchlist, and history. Public published movie/recap data should be read-only for clients. Admin writes must be performed through trusted backend credentials.
