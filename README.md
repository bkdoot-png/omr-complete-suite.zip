# OMR Complete Suite (Android)

WebView app that bundles your OMR Complete Suite HTML (`app/src/main/assets/index.html`).

## Build the APK
1. Install Android Studio and open this folder (`omr-complete-suite`).
2. Let Gradle sync (needs internet the first time).
3. Build > Build Bundle(s) / APK(s) > Build APK(s). Or press Run with a phone connected.
   Output: `app/build/outputs/apk/debug/app-debug.apk`

## What was added for Android
- File picker for all upload buttons (gallery, camera, files)
- Downloads (JPG/PNG/PDF) saved to `Downloads/OMR-Complete-Suite/`
- Print buttons open the Android print dialog (printer or Save as PDF)
- Mobile layout (stacked panels) and finger-drag for 4-corner handles and PDF crop box

## Offline use
PDF, merge, sign and OCR tools load libraries from the internet. To bundle them,
run `download_libs.sh` once, then rebuild. OCR still downloads language data on first use.

## Change icon / name
Name: `app/src/main/res/values/strings.xml`. Icon: add launcher icons in `res/mipmap-*`
and set `android:icon` in `AndroidManifest.xml`.
