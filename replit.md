# AI Mobile App - aldibrahimi

## Overview
A Flutter mobile application with Supabase authentication, featuring login and registration functionality. The app is built for web deployment and can also be compiled for mobile platforms.

## Current State
- **Status**: Fully implemented with authentication system
- **Framework**: Flutter 3.32.0
- **Database**: Supabase (credentials stored in Replit Secrets)
- **Deployment**: Web build served on port 5000

## Features
- User registration with email/password
- User login with email/password
- Secure session management with Supabase
- Beautiful gradient UI with Material Design
- Responsive design for web and mobile
- Password visibility toggle
- Form validation
- Error handling and user feedback

## Project Structure
```
lib/
├── main.dart                 # App entry point, Supabase initialization
├── services/
│   └── auth_service.dart     # Authentication service wrapper
└── screens/
    ├── login_screen.dart     # Login UI
    ├── register_screen.dart  # Registration UI
    └── home_screen.dart      # Home page after login
```

## Recent Changes
- 2025-10-23: Created Flutter project with full authentication system
- 2025-10-23: Integrated Supabase authentication with flutter_dotenv for environment management
- 2025-10-23: Built responsive UI for login, register, and home screens
- 2025-10-23: Implemented AuthGate for proper session management and navigation
- 2025-10-23: Fixed registration flow to properly handle email confirmation requirements
- 2025-10-23: Configured for web deployment with runtime environment variable loading

## Configuration

### Environment Variables
The app requires two Supabase credentials stored in Replit Secrets:
- `SUPABASE_URL`: Your Supabase project URL
- `SUPABASE_ANON_KEY`: Your Supabase anonymous key

These are automatically loaded from the `.env` file at runtime using flutter_dotenv.

### Building the App
To rebuild the web app:
```bash
./build.sh
```

Or manually:
```bash
flutter build web --release
```

### Running the App
The app is automatically served via the configured workflow:
- **Workflow**: Flutter Web
- **Command**: `python -m http.server 5000 --directory build/web`
- **Port**: 5000
- **URL**: Available in the Replit webview

## Dependencies
Key packages used in this project:
- `supabase_flutter: ^2.5.0` - Supabase client for Flutter
- `flutter_secure_storage: ^9.0.0` - Secure credential storage
- `cupertino_icons` - iOS-style icons
- `flutter/material` - Material Design components

## Supabase Setup
Ensure your Supabase project has:
1. Email authentication enabled
2. Email confirmations configured (optional)
3. Proper authentication policies set up

## Known Issues
- Flutter web in Replit's iframe preview may experience service worker caching issues
- If the app doesn't load, try clearing browser cache or using the "Open in new tab" option
- First build takes 40-45 seconds to compile

## Development Notes
- The app uses `flutter_dotenv` for runtime environment variable loading
- Environment variables are loaded from the `.env` file which is automatically created from Replit Secrets
- Authentication state is managed by Supabase's built-in session management with an AuthGate
- Navigation is handled by AuthGate which responds to auth state changes
- Registration checks for valid sessions and handles email confirmation properly
- All screens follow Material Design 3 guidelines
- Form validation ensures data integrity before API calls

## Future Enhancements
- Password reset functionality
- Email verification flow
- Social authentication (Google, Apple)
- User profile management
- Biometric authentication for mobile
- Remember me functionality
- Multi-factor authentication

## User Preferences
Not yet specified
