#!/bin/bash

# Flutter Web Build Script for AI Mobile App
# This script rebuilds the Flutter web app with Supabase environment variables

echo "Building Flutter web app with Supabase credentials..."

flutter clean
flutter build web --release \
  --dart-define=SUPABASE_URL="${SUPABASE_URL}" \
  --dart-define=SUPABASE_ANON_KEY="${SUPABASE_ANON_KEY}"

echo "Build complete! The app will be served from build/web/"
