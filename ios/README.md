# Cognitive Liberty for iPhone

Native SwiftUI iPhone app source for the Cognitive Liberty project. The web version is at the repository root.

## Open in Xcode

Open `CognitiveLiberty.xcodeproj` in Xcode, select an iPhone simulator or connected device, choose your Apple development team under Signing & Capabilities, and run the app. The project targets iOS 17 or later.

For local installs, Developer Mode is required on iOS 16 and later. A free Personal Team provisioning profile expires after 7 days; rebuild and reinstall from Xcode after it expires.

The app supports iOS Shortcuts app-open automations through `cognitiveliberty://checkin?app=<app_name>`. Shortcuts interception and app handoff are native iPhone features; they do not run in the website.
