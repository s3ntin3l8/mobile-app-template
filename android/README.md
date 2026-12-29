# Android App Module

Native Android app module powered by Kotlin and Jetpack Compose.

## Requirements

- JDK 21
- Android SDK with `platforms;android-37.1` and `build-tools;36.0.0`, found through
  `ANDROID_HOME` or `sdk.dir` in `android/local.properties`

Gradle itself comes from the checked-in wrapper, which verifies the download against
`distributionSha256Sum`. The app does not use the Go core yet, so no NDK is needed.

## Build and test

```sh
make android         # debug APK in android/app/build/outputs/apk/debug/
make android-test    # unit tests + release compile
```

CI does not build the Android app: run both before merging a change or a Dependabot
bump under `android/`.

## Toolchain

- AGP 9 compiles Kotlin itself: don't apply `org.jetbrains.kotlin.android`. It is
  declared in `build.gradle.kts` only to pin the compiler version, which must equal the
  Compose plugin's.
- Update Gradle with `./gradlew wrapper --gradle-version <v> --gradle-distribution-sha256-sum <sha>`,
  using the checksum from <https://gradle.org/release-checksums/>. Run it twice, so the
  new version also regenerates the wrapper files.
