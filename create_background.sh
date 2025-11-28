#!/bin/bash

# Create a simple background image for the DMG
# This script creates a clean, professional background with the app icon and clear instructions

# Create a temporary directory for our work
mkdir -p dmg_background

# Create a simple background with sips
# Create a 600x400 pixel canvas with light gray background
sips -z 400 600 --setProperty format png \
     --setProperty backgroundColor "0.9,0.9,0.9" \
     /dev/null --out dmg_background/background.png >/dev/null 2>&1

# Check if background was created successfully
if [ -f "dmg_background/background.png" ]; then
    echo "Background image created at dmg_background/background.png"
    echo "You can customize this script to add your app icon and text instructions."
else
    echo "Failed to create background image"
    exit 1
fi