# Cognitive Liberty

A mindful-use project with two experiences: a static web app and a native SwiftUI iPhone app. The web app provides a personal session timer, reflection tools, and preferences for setting boundaries.

**Live web app:** [cognitive-liberty-web.vercel.app](https://cognitive-liberty-web.vercel.app/)

## Web app

- Run a mindful-use session timer and optionally receive an end notification.
- Keep goals, intentions, journal entries, and reflection metrics in the browser.
- Set personal app-limit preferences as reminders for your own boundaries.
- Use the responsive interface on desktop or mobile browsers.

### Privacy and browser limits

- Goals, journal entries, and preferences are stored in that browser's local storage.
- Timer sessions exist only in page memory. They are not saved or included in exports and end when the page closes or reloads.
- Browser notifications are optional and require permission. For the end notification to arrive, the page must remain open; the browser may display it while the tab is in the background.
- A website cannot inspect or block other apps. The web limit settings are personal planning tools, not device-enforced controls.

## Run or deploy the web app

The web app uses plain HTML, CSS, and JavaScript, with no build step or package installation:

```bash
git clone https://github.com/Suhassuresha/cognitive-liberty-web.git
cd cognitive-liberty-web
```

Open `index.html` in a browser, or serve the repository root with a static web server. To deploy on Vercel, import this repository, choose the **Other** framework preset, leave the build command blank, and serve the repository root. GitHub Pages can also serve the root directory from the `main` branch.

## Native iPhone app

The SwiftUI source and Xcode project are in [`ios/`](ios/). Open the project in Xcode, select an iPhone simulator or connected device, configure your Apple development team under **Signing & Capabilities**, and run it. The project targets iOS 17 or later.

The native app supports iOS Shortcuts app-open automations using `cognitiveliberty://checkin?app=<app_name>`. Shortcuts check-ins and app handoff are native iPhone features; they do not run on the website.

For local installation on iOS 16 or later, enable Developer Mode. A free Apple Personal Team development provisioning profile expires after seven days; rebuild and reinstall the app from Xcode when it expires.
