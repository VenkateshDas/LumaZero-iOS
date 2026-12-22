# LumaZero for iOS

A clean, minimal, OLED-dark SwiftUI port of **LumaZero** for iOS 16+.

## How iOS Sub-Zero Dimming Works
Unlike Android (`TYPE_APPLICATION_OVERLAY`), iOS sandboxes third-party apps from drawing overlays over other apps. **LumaZero for iOS** solves this tactically in two ways:
1. **In-App Sub-Zero Dimmer & Night Web Reader**: Floors `UIScreen.main.brightness` to `0.0` and applies a hardware-composited sub-zero dimming + warm amber (`6500K` → `1800K`) overlay with presets (*Reading*, *Bedtime*, *Ultra Dark*, *Candlelight*) and Shake-to-Rescue.
2. **System-Wide iOS Setup + Apple Shortcuts (`AppIntents`)**: Built-in guided setup for Apple's native **Reduce White Point** + **Accessibility Shortcut** (triple-click side button) + **Sunset Automation**, so your friend gets true sub-zero dimming across *every* iOS app.

## Build on macOS (1 Command)
1. Install [XcodeGen](https://github.com/yonaskolb/XcodeGen) (`brew install xcodegen`) and Xcode 16+.
2. Generate and open the Xcode project:
   ```bash
   xcodegen generate
   open LumaZero.xcodeproj
   ```
3. In Xcode → **Signing & Capabilities**, select your Apple Developer Team.

## Proper Ways to Send to Your Friend
- **Option 1 — TestFlight (Recommended, cleanest)**:
  1. In Xcode, select **Any iOS Device (arm64)** → **Product → Archive**.
  2. Click **Distribute App → TestFlight & App Store**.
  3. In App Store Connect → **TestFlight**, invite your friend's Apple ID email (or share a public link). They install via the official TestFlight app — valid for 90 days, no cables needed.
- **Option 2 — Direct Install (Free Apple ID)**:
  1. Plug your friend's iPhone into your Mac, select their device in Xcode, and hit **Run (⌘R)**.
  2. On their iPhone, go to **Settings → General → VPN & Device Management** and trust your developer certificate.
