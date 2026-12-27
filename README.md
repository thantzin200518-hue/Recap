# 🎬 CINE RECAP

AI-powered bilingual (Myanmar / English) movie recap Android application built with Flutter.

## Included in this starter
- Netflix-inspired dark Flutter interface
- Home, search, movie details, recap, watchlist and settings screens
- Firebase initialization, email/password authentication and Firestore watchlist/history helpers
- FastAPI endpoint for AI recap drafts
- Myanmar / English recap selection
- Device Text-to-Speech playback
- Firestore security rules and project documentation

> This is an MVP starter, not a fully deployed production service. Demo movie data is illustrative. Replace it with licensed metadata and authorized source material.

## 1. Requirements
- Flutter SDK and Android Studio
- Python 3.11+
- Firebase project (for accounts and cloud persistence)
- OpenAI API key (for AI recap generation)

## 2. Flutter setup
```bash
flutter create . --platforms=android
flutter pub get
```

Configure Firebase:
```bash
dart pub global activate flutterfire_cli
flutterfire configure
```
Enable Email/Password in Firebase Authentication. Create a Firestore database and publish `firestore.rules` using the Firebase CLI or console.

Run:
```bash
flutter run
```

Without Firebase configuration, the app starts in demo mode. Authentication and cloud persistence remain unavailable until Firebase is configured.

## 3. Run the AI backend
```bash
cd backend
python -m venv .venv
# Windows: .venv\Scripts\activate
# macOS/Linux: source .venv/bin/activate
pip install -r requirements.txt
cp .env.example .env
```
Add your OpenAI key to `backend/.env`, then:
```bash
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```
API docs: http://127.0.0.1:8000/docs

Android emulator uses `http://10.0.2.2:8000` to reach the host computer. For a physical device, change the app's API URL to your computer's LAN IP. For production, use HTTPS.

## 4. Build APK
```bash
flutter build apk --release
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

## Security
- Never put AI provider keys in Flutter code.
- Never commit `.env`, service-account JSON, signing keys, or passwords.
- Restrict Firebase access with the included Firestore rules.
- Protect the backend endpoint with authentication, quotas, rate limits, and abuse monitoring before public deployment.
- Only submit source materials you own or are licensed to use. Review AI output for accuracy and rights compliance.

## Current limitations
- Movie catalogue is local demo data, not live TMDB integration.
- Watchlist/history cloud helpers are implemented; full cloud movie catalogue and sync UI need further integration.
- AI recap generation requires backend availability and an OpenAI key.
- TTS availability and Myanmar voice quality depend on the Android device's installed speech engines.
- Google sign-in, subscriptions, downloads, push notifications and admin dashboard are not implemented yet.

## License
MIT for original project code; third-party assets and services remain subject to their own terms.
