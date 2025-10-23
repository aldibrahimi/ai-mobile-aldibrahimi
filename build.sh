#!/bin/bash

# Flutter Web Build Script for AI Mobile App
# This script rebuilds the Flutter web app

echo "Building Flutter web app..."

flutter build web --release

echo "Build complete! The app will be served from build/web/"
