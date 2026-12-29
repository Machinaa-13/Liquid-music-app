# Liquid Music for iOS

A native iPhone music app built with SwiftUI. The interface combines the uploaded Apple mobile page’s large cards and bold typography with an all-glass treatment: ultra-thin materials, translucent artwork, refractive borders, and glass surfaces throughout the screens and player. The ambient background takes its colors from the current track’s cover and animates over 0.85 seconds when the track changes.

## Design previews

### Midnight Glass — purple and pink

![Midnight Glass album-reactive design preview](docs/ios-design-preview.png)

### Slow Motion — cyan and blue

![Slow Motion album-reactive design preview](docs/ios-design-preview-cyan.png)

These images are static design renders, not iOS Simulator captures. The app itself is implemented natively in SwiftUI.

## Requirements

- A Mac with Xcode 16 or later
- iOS 17 or later as the deployment target
- An Apple Developer team for signing when running on a physical device

## Open and run

1. Open `LiquidMusic.xcodeproj` in Xcode.
2. Select the shared `LiquidMusic` scheme and an iPhone Simulator.
3. Select your team under **Signing & Capabilities** if running on a physical device.
4. Press **Run**.

You can also build from the command line:

```sh
xcodebuild -project LiquidMusic.xcodeproj -scheme LiquidMusic \
  -destination 'generic/platform=iOS Simulator' build
```

Run the XCTest suite on an available simulator:

```sh
xcodebuild -project LiquidMusic.xcodeproj -scheme LiquidMusic \
  -destination 'platform=iOS Simulator,name=iPhone 16' test
```

Replace `iPhone 16` with a simulator from `xcrun simctl list devices available` if needed.

## Included

- For You, Browse, Library, and Search tabs
- Glass cards, lists, search, playlist surfaces, tab bar, and mini player over an animated album-reactive background
- A full-screen glass Now Playing view with seek, repeat, like, previous, and next controls
- Simulated playback with sample tracks; no audio files or external media services
- Generated SwiftUI artwork and native app icons
- XCTest coverage for playback and filtering logic in `LiquidMusicTests/PlayerLogicTests.swift`

## Verification status

The Swift sources pass a Tree-sitter Swift grammar parse, and the Xcode project passes independent pbxproj parsing, identifier-reference checks, JSON validation, plist validation, and scheme XML validation.

SwiftUI compilation, XCTest execution, and Simulator rendering require macOS and Xcode. The current Linux sandbox cannot perform those checks, so no simulator build or capture is claimed.
