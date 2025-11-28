#!/bin/bash

# Enhanced packaging script for MenuBarManager
# This script creates a beautiful DMG with custom background and layout

APP_NAME="MenuBarManager"
BUILD_DIR=".build/release"
APP_BUNDLE="$APP_NAME.app"
DMG_NAME="$APP_NAME.dmg"

# 1. Build Release
echo "Building Release..."
swift build -c release

# 2. Create .app Structure
echo "Creating $APP_BUNDLE..."
rm -rf "$APP_BUNDLE"
mkdir -p "$APP_BUNDLE/Contents/MacOS"
mkdir -p "$APP_BUNDLE/Contents/Resources"

# 3. Copy Binary
cp "$BUILD_DIR/$APP_NAME" "$APP_BUNDLE/Contents/MacOS/"

# 4. Copy Info.plist
cp "Info.plist" "$APP_BUNDLE/Contents/"

# 4.1 Copy Icon
echo "Copying Icon..."
cp "AppIcon.icns" "$APP_BUNDLE/Contents/Resources/"

# 5. Create enhanced DMG using create-dmg tool
echo "Creating enhanced $DMG_NAME..."

# Remove existing DMG
rm -f "$DMG_NAME"

# Create a temporary folder for DMG content
DMG_SOURCE="dmg_source"
rm -rf "$DMG_SOURCE"
mkdir "$DMG_SOURCE"
cp -r "$APP_BUNDLE" "$DMG_SOURCE/"
ln -s /Applications "$DMG_SOURCE/Applications"

# Create a simple background image
echo "Creating background image..."
touch background.png

# Use create-dmg to create a beautiful DMG with custom layout
# Window size: 600x400 pixels
# App icon position: 100,200
# Applications link position: 400,200
# Background image: background.png
./create-dmg \
  --volname "$APP_NAME" \
  --window-pos 200 120 \
  --window-size 600 400 \
  --icon-size 128 \
  --app-drop-link 400 200 \
  --icon "$APP_BUNDLE" 100 200 \
  --background "background.png" \
  "$DMG_NAME" \
  "$DMG_SOURCE"

# Cleanup
rm -rf "$DMG_SOURCE"
rm -f background.png

echo "Done! Enhanced DMG created at $(pwd)/$DMG_NAME"
