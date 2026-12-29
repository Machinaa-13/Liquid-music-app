# Liquid Music for iOS

A native iPhone music app built with SwiftUI. The For You screen pairs one compact featured album with three plain track rows and a combined mini-player and tab-bar dock. Quiet translucent surfaces sit over a subtle ambient background that takes its colors from the current track’s cover and animates over 0.85 seconds when the track changes.

## Design previews

### Midnight Glass — purple and pink

![Midnight Glass album-reactive design preview](docs/ios-design-preview.png)

### Slow Motion — cyan and blue

![Slow Motion album-reactive design preview](docs/ios-design-preview-cyan.png)

These images are static design renders, not iOS Simulator captures. Both updated 390×844 renders were visually inspected for contrast, clipping, overlap, and the simplified layout. The app itself is implemented natively in SwiftUI.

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
- One compact featured album and three plain For You track rows
- A combined mini-player and tab-bar dock
- Quiet playlist and search surfaces over a subtle animated album-reactive background
- A full-screen Now Playing view with seek, repeat, like, previous, and next controls
- Simulated playback with sample tracks; no audio files or external media services
- Generated SwiftUI artwork and native app icons
- XCTest coverage for playback and filtering logic in `LiquidMusicTests/PlayerLogicTests.swift`

## Verification status

All 18 Swift sources pass a Tree-sitter Swift grammar parse. The simplified `TrackRowView` initializer and all three call sites pass consistency checks, and JSON, plist, and scheme XML validation pass. `git diff --check` also passes.

SwiftUI compilation, XCTest execution, and Simulator rendering require macOS and Xcode. The current Linux sandbox cannot perform those checks, so no simulator build or capture is claimed.
