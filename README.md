# HAIDER SCREEN CAST ULTIMATE

Wireless screen-casting starter for iPhone and iPad.

## Current scope
- Native SwiftUI control app.
- ReplayKit Broadcast Upload Extension scaffold.
- Receiver web page scaffold for a TV browser.
- XcodeGen project definition and GitHub Actions build workflow.

## Important compatibility notes
ReplayKit requires the user to start a system broadcast and grant permission. A Broadcast Upload Extension receives media sample buffers; it does not automatically make every TV a receiver. The receiver transport/signaling must be implemented and deployed for live playback. AirPlay, Google Cast and DLNA are separate protocols and are not universally available to third-party iOS apps for full-device mirroring.

## Build
Install Xcode and XcodeGen, then run:

```sh
xcodegen generate
xcodebuild -project HaiderScreenCast.xcodeproj -scheme HaiderScreenCast -destination 'generic/platform=iOS' build
```

The GitHub Actions workflow builds the iOS target on pushes and pull requests. A signed, installable IPA requires a valid Apple distribution/development signing identity and provisioning profile configured as GitHub Actions secrets. Do not commit certificates or passwords.

## Receiver
Open `receiver/index.html` on a compatible TV browser. It is currently a receiver UI scaffold, not a completed WebRTC receiver. Live cross-device streaming requires the matching signaling and media transport implementation.

## Privacy
Screen and microphone capture are initiated by the user through iOS ReplayKit. Do not broadcast sensitive information.
