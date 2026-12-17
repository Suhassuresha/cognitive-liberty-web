# Cognitive Liberty web app

A responsive, static browser version of the Cognitive Liberty reflection app. It uses plain HTML, CSS, and JavaScript, with no build step or package dependencies. Goals, journal entries, and settings are stored in the visitor’s browser using local storage. App-limit values are preferences only: a web page cannot detect or block other apps. A temporary mindful-session timer runs in page memory, can show an optional browser notification at the end, and never saves timer history. It stops if the page is closed or reloaded. The page has no external font, analytics, or API requests.

## Deploy on Vercel

**From GitHub:** push this project to a GitHub repository, import it in Vercel, and set the project root directory to `docs`. Choose the **Other** framework preset and leave the build command blank. Vercel can serve the HTML, CSS, and JavaScript directly.

**Without GitHub:** use [Vercel Drop](https://vercel.com/drop) and upload this `docs` folder. Select a project name and deploy. This creates a hosted site without connecting a repository.

## GitHub Pages alternative

In the repository’s **Settings → Pages**, choose **Deploy from a branch**, select your branch and the `/docs` folder, then save. GitHub will show the public URL in that screen.

## Local preview after checks

From this folder, run `python3 -m http.server 8000` and open <http://localhost:8000>.

This project also includes a native iPhone app. For local Xcode installs, Developer Mode is required on iOS 16 and later. With a free Personal Team, the development provisioning profile expires after 7 days, so rebuild and reinstall from Xcode after expiration. iOS Shortcuts interception and links that open other apps are native iPhone features and are not available in the browser version.
