# Alabok Mobile App (Flutter)

Flutter mobile application for Alabok - Memorial & Tribute, with the same UI and implementations as the Next.js web app.

## Features

- **Landing** - Login, Sign up, Continue as guest
- **Auth** - Login, Welcome (signup type), Signup, Forgot password, Create password, Success
- **Home** - Feed with following section, posts, donation options
- **Inbox** - Messages / Talk to AI tabs, conversation list, chat with gift cards
- **Marketplace** - Shops grid, shop detail with products, cart
- **Profile** - User profile, deceased loved ones, deceased profile (About, Highlights, Events, Wall)
- **Following** - List with follow/unfollow

## Tech Stack

- Flutter 3.x
- Redux (flutter_redux) for state management
- Mock data (same structure as Next.js app)

## Project Structure

```
lib/
├── main.dart              # App entry, Redux store
├── app.dart               # Navigation/routing
├── models/                # Domain models (User, Conversation, etc.)
├── data/                  # Mock data
├── store/                 # Redux state, reducers, actions
└── screens/               # UI screens
    ├── landing_screen.dart
    ├── auth/              # Login, signup, etc.
    └── main/              # Home, Inbox, Marketplace, Profile
```

## Getting Started

1. Ensure Flutter is installed: https://flutter.dev/docs/get-started/install
2. From the `alabok-app` directory:
   ```bash
   flutter pub get
   flutter run
   ```

## Colors (from design)

- Primary: `#0d4f6e` (teal-blue)
- Primary Light: `#e0f4f8`
- Primary Dark: `#0C3E5A`
- Accent: `#f97316` (orange)
