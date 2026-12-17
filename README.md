# Cognitive Liberty web app

A responsive static browser version of Cognitive Liberty built with plain HTML, CSS, and JavaScript. It has no build step, package dependencies, analytics, or external font requests.

**Live site:** [Cognitive Liberty](https://cognitive-liberty-web.vercel.app/)

## Features

- Mindful session timer with a live countdown and optional end notification.
- Goals, intentions, journal entries, and reflection metrics.
- App limit preferences that help set personal boundaries; a web page cannot detect or block other apps.

## Privacy

Goals, journal entries, and preferences stay in this browser’s local storage. Timer sessions stay in page memory only: they are never saved or included in exports, and they end when the page is closed or reloaded. Browser notifications are optional and require permission. An end notification requires the page to remain open; the browser may show it while the tab is in the background.

## Deploy

### Vercel

Import this repository into Vercel. Choose the **Other** framework preset, leave the build command blank, and serve the repository root.

### GitHub Pages

Open **Settings → Pages**, select **Deploy from a branch**, choose `main` and the root folder (`/`), then save.

## Related iPhone app

The native SwiftUI iPhone source and Xcode project are included in [`ios/`](ios/). iOS Shortcuts app check-ins are available only in the native app. Local Xcode installs require Developer Mode on iOS 16 and later. With a free Personal Team, the development provisioning profile expires after 7 days; rebuild and reinstall from Xcode when it expires.
