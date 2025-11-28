#!/bin/bash

APP_NAME="MenuBarManager"
BUILD_DIR=".build/release"
APP_BUNDLE="$APP_NAME.app"
DMG_NAME="$APP_NAME.dmg"
DMG_TEMP="temp_$APP_NAME.dmg"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

echo_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

echo_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

echo_error() {
    echo -e "${RED}❌ $1${NC}"
}

# 1. Build Release
echo_info "Building Release..."
swift build -c release
if [ $? -ne 0 ]; then
    echo_error "Build failed!"
    exit 1
fi
echo_success "Build completed"

# 2. Create .app Structure
echo_info "Creating $APP_BUNDLE..."
rm -rf "$APP_BUNDLE"
mkdir -p "$APP_BUNDLE/Contents/MacOS"
mkdir -p "$APP_BUNDLE/Contents/Resources"

# 3. Copy Binary
cp "$BUILD_DIR/$APP_NAME" "$APP_BUNDLE/Contents/MacOS/"
echo_success "Binary copied"

# 4. Copy Info.plist
cp "Info.plist" "$APP_BUNDLE/Contents/"
echo_success "Info.plist copied"

# 4.1 Copy Icon (if exists)
if [ -f "AppIcon.icns" ]; then
    echo_info "Copying Icon..."
    cp "AppIcon.icns" "$APP_BUNDLE/Contents/Resources/"
    echo_success "Icon copied"
else
    echo_warning "AppIcon.icns not found, skipping icon"
fi

# 5. Create background image
echo_info "Creating DMG background image..."
if command -v python3 &> /dev/null; then
    python3 create_background.py
    if [ $? -eq 0 ]; then
        echo_success "Background image created"
    else
        echo_warning "Failed to create background image, using default"
    fi
else
    echo_warning "Python3 not found, skipping background image creation"
fi

# 6. Create enhanced DMG with custom layout
echo_info "Creating enhanced $DMG_NAME..."
rm -f "$DMG_NAME" "$DMG_TEMP"

# Create a temporary folder for DMG content
DMG_SOURCE="dmg_source"
rm -rf "$DMG_SOURCE"
mkdir "$DMG_SOURCE"
cp -r "$APP_BUNDLE" "$DMG_SOURCE/"
ln -s /Applications "$DMG_SOURCE/Applications"

# Copy background image if it exists
if [ -f "background.png" ]; then
    # Create a hidden .background folder and put the image there
    mkdir "$DMG_SOURCE/.background"
    cp "background.png" "$DMG_SOURCE/.background/background.png"
fi

# Create temporary DMG
echo_info "Creating temporary DMG..."
hdiutil create -srcfolder "$DMG_SOURCE" -volname "$APP_NAME" -fs HFS+ -fsargs "-c c=64,a=16,e=16" -format UDRW "$DMG_TEMP"

# Mount the temporary DMG
echo_info "Mounting DMG for customization..."
device=$(hdiutil attach -readwrite -noverify -noautoopen "$DMG_TEMP" | grep -E '^/dev/' | sed 1q | awk '{print $1}')
volume_path="/Volumes/$APP_NAME"

# Wait for mount
sleep 2

# Apply custom layout using AppleScript
echo_info "Applying custom layout..."
osascript <<EOF
tell application "Finder"
    tell disk "$APP_NAME"
        open
        set current view of container window to icon view
        set toolbar visible of container window to false
        set statusbar visible of container window to false
        set the bounds of container window to {400, 100, 1000, 500}
        set viewOptions to the icon view options of container window
        set arrangement of viewOptions to not arranged
        set icon size of viewOptions to 128
        
        -- Set background image correctly
        set background picture of viewOptions to file ".background:background.png"
        
        -- Position icons
        set position of item "$APP_BUNDLE" of container window to {100, 200}
        set position of item "Applications" of container window to {400, 200}
        
        -- Update and close
        update without registering applications
        delay 2
        close
    end tell
end tell
EOF

# Unmount the DMG
echo_info "Unmounting DMG..."
hdiutil detach "$device"

# Convert to compressed format
echo_info "Converting to compressed format..."
hdiutil convert "$DMG_TEMP" -format UDZO -imagekey zlib-level=9 -o "$DMG_NAME"

# Cleanup
rm -f "$DMG_TEMP"
rm -rf "$DMG_SOURCE"
rm -f "background.png"

echo_success "Enhanced DMG created at $(pwd)/$DMG_NAME"
echo_info "DMG Features:"
echo "  • Custom background with clear drag instructions"
echo "  • Optimized window size (600x400)"
echo "  • Professional icon layout"
echo "  • Visual drag indicators"
echo ""
echo_success "Installation: Users can now easily drag $APP_NAME to Applications!"
