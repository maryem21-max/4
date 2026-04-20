# Stootie-style MVP (Flutter + Supabase)

Starter app for a services marketplace inspired by the original Stootie model.

## Features included
- Email/password authentication (Supabase)
- Create service requests (client)
- Browse open requests (provider)
- Make offers on requests (provider)
- View offers for your own requests (client)

## Project structure
- `lib/main.dart`: app bootstrap + auth state routing
- `lib/screens/`: app screens
- `lib/services/supabase_service.dart`: data-access helper
- `supabase/schema.sql`: database schema

## Quick start
1. Create a Supabase project.
2. Run SQL from `supabase/schema.sql` in the SQL editor.
3. Enable Email auth in Supabase.
4. Put your keys in `lib/main.dart`:

```dart
const supabaseUrl = 'https://YOUR-PROJECT.supabase.co';
const supabaseAnonKey = 'YOUR-ANON-KEY';
```

5. Install deps and run:

```bash
flutter pub get
flutter run
```

## Next steps
- Add real-time chat with `messages` table
- Add Stripe Connect payments
- Add profile verification and ratings
