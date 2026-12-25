# SignSteps (Flutter)

Sign-first ASL alphabet practice for Deaf and hard-of-hearing learners —
the mobile companion to my SignSteps/SignSpeak accessibility work.

## Features
- **Flashcards** for all 26 ASL fingerspelling letters, each with a plain-language
  handshape cue (no audio dependency — everything is visual).
- **Quiz mode**: pick the letter for a shown handshape cue, instant feedback,
  streak tracking.
- **Progress**: per-letter mastery stored in app state, summary ring on home.
- Material 3, accessible tap targets, high-contrast palette, works offline.

## Run
```bash
flutter pub get
flutter run
```

## Structure
- `lib/main.dart` — app entry, theme
- `lib/data/letters.dart` — ASL letter data + cues
- `lib/screens/` — home, flashcards, quiz
- `test/` — widget + unit tests

Built by Anirudh Annaboina · github.com/Anirudh-0617
