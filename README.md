# YouTube Assist Loop (Automatic) — v3

Complete Android Studio / Kotlin project with full **AccessibilityService** automation, **MediaProjection** foreground service, Gradle wrapper, SDK 34 / JDK 17 setup, and APK signing config.

## How the Automatic Loop Works
1. Opens **Chrome** and searches for the **Subscribe** button (works whether on the left or right side).
2. Taps **Subscribe** and waits for the redirect to **YouTube**.
3. Opens **Recents** and switches back to **Chrome** (falls back to launching Chrome directly if needed).
4. Finds and taps **Get Credit** (or Claim / Verify / Confirm).
5. Repeats automatically with your configured delay (default `1000` ms).

## Setup & Build
1. Extract `YouTubeAssistLoop-v3.zip` and open the folder in **Android Studio**.
2. Set **Gradle JDK** to **JDK 17** and ensure **Android SDK Platform 34** is installed.
3. For a signed release APK, run:
   ```bash
   keytool -genkey -v -keystore app/release.keystore -keyalg RSA -keysize 2048 -validity 10000 -alias my-key-alias
   ```
   Copy `keystore.properties.example` to `keystore.properties`, fill in your values, and run `./gradlew assembleRelease`.

## Usage on Phone
1. Tap **1. Enable Accessibility Service** and turn on **YouTube Assist Loop**.
2. Tap **2. Grant Screen Capture Permission** and approve the dialog.
3. Tap **Start Auto Loop**. Tap **Stop** anytime to end the loop.
