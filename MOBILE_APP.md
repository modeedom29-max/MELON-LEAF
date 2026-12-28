# Melon Leaf mobile app

The Android Capacitor app opens the owner management portal. The website remains
available as an installable PWA: visit its HTTPS URL in Chrome on Android and
choose **Install app**, or in Safari on iPhone choose **Share → Add to Home
Screen**.

`index.html`, `owner.html`, `styles.css`, and the PWA files remain the source
files; `npm run build:web` copies them into the app's local web bundle.

## Set up

Requirements: Node.js 24 or newer and Android Studio with the Android SDK for
local Android builds.

```sh
npm install
npm run cap:sync
```

The Android platform folder is included in the repository. Run `npm run
cap:sync` after changing the website to refresh the bundled app content.

## Build and run

```sh
npm run android
```

Run the **Build Android Owner APK** workflow from GitHub Actions to create a
debug APK and publish it as a GitHub Release. Installing the APK directly
requires allowing installs from the browser or file manager; it is not a
Play Store release.
