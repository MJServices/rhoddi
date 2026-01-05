# Running RHODDI App on Mobile

## Steps to run on your mobile device:

### Option 1: USB Debugging (Recommended)
1. Enable Developer Options on your Android phone:
   - Go to Settings > About Phone
   - Tap "Build Number" 7 times
   - Go back to Settings > Developer Options
   - Enable "USB Debugging"

2. Connect your phone to computer via USB

3. Run in terminal:
   ```
   flutter devices
   flutter run
   ```

### Option 2: Wireless Debugging (Android 11+)
1. Enable Developer Options (same as above)
2. Enable "Wireless Debugging"
3. Connect to same WiFi network
4. Use `flutter run` and select your device

### Option 3: Flutter Inspector (Web Preview)
1. Run: `flutter run -d chrome`
2. Use Chrome DevTools mobile view
3. Set device dimensions to 430x932 (Figma design size)

## App Features:
✅ Pixel-perfect Figma design implementation
✅ Responsive scaling for different screen sizes
✅ Smooth animations and transitions
✅ Immersive full-screen experience (no status bar)
✅ Exact colors and positioning from Figma
✅ SVG assets loaded from Figma design

## Design Specifications:
- Frame: 430x932px (optimized for mobile)
- Colors: #FFFFFF, #3551B6, #32F0CD, #000000
- Font: TT Chocolates Trl
- All positioning matches Figma exactly with responsive scaling