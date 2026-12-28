# Melon Leaf mobile app

The Android and iOS apps package the existing customer menu and ordering site in
a Capacitor shell. The website is also an installable PWA: visit its HTTPS URL
in Chrome on Android and choose **Install app**, or in Safari on iPhone choose
**Share → Add to Home Screen**.

`index.html`, `owner.html`, `styles.css`, and the PWA files remain the source
files; `npm run build:web` copies them into the app's local web bundle.

## Set up

Requirements: Node.js 22 or newer, Android Studio with the Android SDK for
Android builds, and macOS with Xcode for iOS builds.

```sh
npm install
npm run cap:sync
```

The Android and iOS platform folders are included in the repository. Run
`npm run cap:sync` after changing the website to refresh the bundled app
content. If creating a platform folder from scratch, run `npx cap add android`
or `npx cap add ios` once before syncing.

## Build and run

```sh
npm run android
npm run ios
```

`npm run ios` requires macOS and Xcode. Store submission also requires app-store
developer accounts, signing credentials, and store listing assets.
