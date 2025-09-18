# blinkr
Blinkr - Glassmorphic P2P Chat (Flutter + Supabase)
===================================================

Tech stack
- Flutter 3.x (Material 3, Null Safety)
- Riverpod for state
- GoRouter for navigation
- Supabase (Auth, Realtime, Postgres, Storage)
- Hive for offline caching
- Local notifications

Prerequisites
- Flutter installed (flutter doctor OK)
- Supabase project with URL and anon key
- (Optional) Android/iOS tooling if targeting mobile

Configure environment
Create a file `dart-define` values or export env vars when running:
- SUPABASE_URL
- SUPABASE_ANON_KEY

Apply database schema
Run this SQL in your Supabase project (or use Supabase SQL Editor):
```
supabase/schema.sql
```

Run the app (Linux desktop)
```
flutter run -d linux \
  --dart-define=NEXT_PUBLIC_SUPABASE_URL=https://YOUR-PROJECT.supabase.co \
  --dart-define=NEXT_PUBLIC_SUPABASE_ANON_KEY=YOUR-ANON-KEY
```

Build release (Linux desktop)
```
flutter build linux --release \
  --dart-define=NEXT_PUBLIC_SUPABASE_URL=https://YOUR-PROJECT.supabase.co \
  --dart-define=NEXT_PUBLIC_SUPABASE_ANON_KEY=YOUR-ANON-KEY
```

The built app will be in `build/linux/x64/release/bundle/blinkr`

Navigation flow to verify
- Splash → Onboarding → Auth → Chats

Notes
- Dark mode is default; glassmorphism via BackdropFilter.
- Real Supabase implementations are used; ensure keys are set.
A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
