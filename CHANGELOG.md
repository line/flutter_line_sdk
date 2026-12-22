## Unreleased

### Changed

* Require Flutter 3.47.0 / Dart 3.13.0 or later. [#162](https://github.com/line/flutter_line_sdk/pull/162)

## 3.0.1

### Changed

* Android: upgrade LINE SDK Android from 5.11.1 to 5.14.0. This includes a fix for a crash related to Android Keystore, and improves the handling of access token storage failures. [#158](https://github.com/line/flutter_line_sdk/pull/158)

### Fixed

* iOS: use `normal` as the default bot prompt value when `LoginOption` is omitted, matching Android. As a result, `LoginResult.isFriendshipStatusChanged` may contain friendship status change information returned by the LINE Platform. [#154](https://github.com/line/flutter_line_sdk/issues/154) [#155](https://github.com/line/flutter_line_sdk/pull/155)
* Android: fix the `expires_in` value missing from the result of `verifyAccessToken`. [#156](https://github.com/line/flutter_line_sdk/issues/156) [#157](https://github.com/line/flutter_line_sdk/pull/157)

## 3.0.0

This major release aligns the plugin with the current Flutter toolchain. It now requires **Flutter 3.44.0 / Dart 3.12.0 or later**, **iOS 15.0+**, and an AGP 9 era Android toolchain. If your project is still on an older Flutter version, keep using `flutter_line_sdk` 2.x.

### Changed

* **[Breaking]** Require Flutter 3.44.0 / Dart 3.12.0 or later. [#150](https://github.com/line/flutter_line_sdk/pull/150)
* **[Breaking]** Android: migrate to Flutter's built-in Kotlin. The plugin no longer applies the Kotlin Gradle Plugin by itself, which removes the KGP deprecation warning and fixes app builds under AGP 9. The toolchain is aligned with the Flutter 3.44 templates (AGP 9.0.1, Kotlin 2.3.20, Gradle 9.1.0, compileSdk 36, Java 17). [#150](https://github.com/line/flutter_line_sdk/pull/150) [#148](https://github.com/line/flutter_line_sdk/issues/148)
* **[Breaking]** iOS: raise the minimum deployment target to 15.0 (Xcode 27 only supports building for iOS 15.0 or later) and depend on LINE SDK iOS 5.17. [#152](https://github.com/line/flutter_line_sdk/pull/152)
* iOS: add the `FlutterFramework` dependency to the plugin's Swift package following the Flutter 3.44 plugin-author guideline, removing the warning printed on every iOS build. Swift Package Manager is now the default integration path, with CocoaPods support in maintenance mode. [#152](https://github.com/line/flutter_line_sdk/pull/152)

## 2.7.2

### Fixed

* Fix crash when scope or token type is absent from access token response data. [#145](https://github.com/line/flutter_line_sdk/pull/145)

## 2.7.1

### Fixed

* Bump minimum LINE SDK iOS dependency to 5.16.0 to fix Xcode 26 compilation errors caused by Swift 6 strict concurrency checks. [#140](https://github.com/line/flutter_line_sdk/issues/140)

## 2.7.0

### Added

* Add UIScene lifecycle support for the iOS plugin. This ensures the LINE login callback works correctly when the host app adopts the UIScene-based lifecycle (required by Apple post-iOS 26). The plugin now registers both `UIApplicationDelegate` and `FlutterSceneLifeCycleDelegate` callbacks for full backward compatibility. [#137](https://github.com/line/flutter_line_sdk/pull/137)

### Changed

* Bump minimum Flutter SDK requirement to 3.38.0 and Dart SDK to 3.8.0 for `FlutterSceneLifeCycleDelegate` support.

## 2.6.2

### Fixed

* Upgrade LINE SDK Android version to solve a potential issue related to obfuscation. [#133](https://github.com/line/flutter_line_sdk/pull/133)

## 2.6.1

### Fixed

* A compiling issue on iOS when using CocoaPods to setup the plugin. This is caused by the incompatible Swift language version is used. [#131](https://github.com/line/flutter_line_sdk/pull/131)

## 2.6.0

### Added

* Upgrade the iOS native LINE SDK to version 5.13.0. This version includes the Swift Concurrency support and compatible with the latest SDKs. [#129](https://github.com/line/flutter_line_sdk/pull/129)

## 2.5.2

### Fixed

* Update default build settings for Android. Now the build should run in a more stable way. [#126](https://github.com/line/flutter_line_sdk/pull/126)

## 2.5.1

### Fixed

* A stable `source` field in Podspec file. It avoids the checksum mismatch issue when building the iOS part on difference machines. [#122](https://github.com/line/flutter_line_sdk/pull/122)

## 2.5.0

### Removed

* The old & deprecated `PluginRegistry` symbols (which belong to Flutter Android Plugin v1) are removed from the plugin system. This may cause compilation issues if you're using the old v1 plugin system in later Flutter versions. [#119](https://github.com/line/flutter_line_sdk/pull/119)

## 2.4.0

### Added

* Swift Package Manager integration. Now you can add this package [as a Swift Package](https://docs.flutter.dev/packages-and-plugins/swift-package-manager/for-app-developers) on iOS. [#117](https://github.com/line/flutter_line_sdk/pull/117)

### Fixed

* Integrate Flutter lints. Update and follow linter rules to improve code quality. [#115](https://github.com/line/flutter_line_sdk/pull/115)

## 2.3.8

### Fixed

* A build issue of mismatching between the required language version for newer Flutter versions and the plugin. Now the plugin is compatible with the latest Flutter versions. [#103](https://github.com/line/flutter_line_sdk/pull/103)

## 2.3.7

### Fixed

* Exclude "lifecycle-extensions" of AndroidX from the plugin. This solves some conflicts when building with other plugins. [#94](https://github.com/line/flutter_line_sdk/pull/94)

## 2.3.6

### Fixed

* Upgrade the wrapped Android LINE SDK version. Algin its `minSdk` and `compileSdk` to the native SDK. [#87](https://github.com/line/flutter_line_sdk/pull/87/files)

## 2.3.5

### Fixed

* Update license holder name in all source code files. Now LY Corporation is the license holder of LINE SDK Swift. The license content and terms itself is not changed so you can still use the SDK under the same condition as before. [#86](https://github.com/line/flutter_line_sdk/pull/86)
* Increase the minimum deploy version to iOS 13.0 and Android API Level 24 (Android 7.0) to match modern development requirements.

## 2.3.4

### Fixed

* Some terminology that is used in API references for legal purposes.

## 2.3.3

### Fixed

* The deprecated `jcenter` repository is removed from the Android part. Now this project uses the latest native LINE SDK on `mavenCentral`. [#80](https://github.com/line/flutter_line_sdk/pull/80)
* Loosen the environment requirement of `dart` SDK to contain dart 3.x. [#82](https://github.com/line/flutter_line_sdk/pull/82)

## 2.3.2

### Fixed

* Upgrade Kotlin version and compile SDK version for Android native part. [#73](https://github.com/line/flutter_line_sdk/pull/73)

## 2.3.1

### Fixed

* Algin the deploy target of iOS with LINE SDK Swift to iOS 11.0. This allows the LINE Flutter SDK continue to compile with the latest LINE SDK. [#65](https://github.com/line/flutter_line_sdk/issues/65)

## 2.3.0

### Added

* Add support for building as static library in the hosting project. By default Flutter uses plugins as framework on iOS, but you are now also free to remove `use_framework!` in Flutter's Podfile and LINE SDK won't compliant about it anymore. [#62](https://github.com/line/flutter_line_sdk/pull/62)

### Fixed

* An issue in the example app that crashes when the user is not setting a valid status message. [#63](https://github.com/line/flutter_line_sdk/pull/63)

## 2.2.0

### Added

* Now you can get the user email address through the `email` getter in `AccessToken` once the user grant you the permission. [#58](https://github.com/line/flutter_line_sdk/pull/58)

### Fixed

* Modernize project settings and upgrade Dark SDK version.

## 2.1.0

### Added

* A new `idTokenNonce` in `LoginOption` to allow a customize nonce set in the ID token. You can use it to implement the [Secure Login](https://developers.line.biz/zh-hant/docs/line-login/secure-login-process/#using-openid-to-register-new-users) in guide. [#50](https://github.com/line/flutter_line_sdk/pull/50)

## 2.0.0

### Added

* Support for Dart null safety. [#39](https://github.com/line/flutter_line_sdk/pull/39)

## 1.3.0

### Added

* A new `idToken` field in `AccessToken` to help decoding and getting the ID Token in a dictionary format. [#33](https://github.com/line/flutter_line_sdk/pull/33)
* Fully support for Flutter Add to App feature by adapting the new Flutter v2 plugin model. [#34](https://github.com/line/flutter_line_sdk/pull/34)

### Fixed

* Now `idTokenRaw` on Android returns correct raw token string instead of a decoded JSON string, which aligns the behavior as on iOS. [#31](https://github.com/line/flutter_line_sdk/issues/31)
* Upgrade the `minSdkVersion` for Android platform to 21, which matches the LINE client app on the same platform.

## 1.2.11

### Fixed

* Align `minSdkVersion` of Android part to the same version (API Level 18) as the native LINE SDK Android.
* A issue which causes example app crashing in Android versions earlier than 5.0 (API Level 21).

## 1.2.10

### Fixed

* The `pictureUrlSmall` of user profile now returns the correct smaller version of profile image now. [#25](https://github.com/line/flutter_line_sdk/pull/25)

## 1.2.9

### Fixed

* Now customized scope string are supported for Android. [#23](https://github.com/line/flutter_line_sdk/pull/23)

## 1.2.8

### Fixed

* A regression that `getCurrentAccessToken` returns error instead of a `null` value on Android. [#22](https://github.com/line/flutter_line_sdk/pull/22)

## 1.2.7

### Fixed

* An issue on Android that handler be called twice in some cases. [#18](https://github.com/line/flutter_line_sdk/issues/18)
* The `AccessToken.expiresIn` now returns value of seconds on Android too. Behaviors on both iOS and Android align to the documentation. [#20](https://github.com/line/flutter_line_sdk/pull/20)

## 1.2.6

### Fixed

* Hot restarting will no longer cause a connection lost on iOS simulator and device. [#17](https://github.com/line/flutter_line_sdk/pull/17)

## 1.2.5

### Fixed

* Remove version specified annotation. Now Android SDK can be built without problem. [#15](https://github.com/line/flutter_line_sdk/pull/15)

## 1.2.4

### Fixed

* A problem that some result in model types are obfuscated when building with Release configuration on Android. [#12](https://github.com/line/flutter_line_sdk/pull/12)

## 1.2.3

### Fixed

* An issue that some classes are stripped unexpectedly when building with release configuration. [#10](https://github.com/line/flutter_line_sdk/issues/10)

## 1.2.2

### Fixed

* An issue that example app crashes when using Flutter SDK 1.12.13. [#38464@flutter](https://github.com/flutter/flutter/pull/38464)

## 1.2.1

### Fixed

* Now `currentAccessToken` returns `null` instead of throwing an error when there is no access token stored locally. This behavior now matches what it is done on iOS. [#9](https://github.com/line/flutter_line_sdk/pull/9)

## 1.2.0

### Added

* A parameter for Android to specify the activity request code when login. [#4](https://github.com/line/flutter_line_sdk/issues/4)

## 1.1.0

### Added

* Add `idTokenNonce` to LoginResult. This value can be used against the ID token verification API as a parameter.

## 1.0.3

### Fixed

* Improve reference rendering for async APIs.

## 1.0.2

### Fixed

* Explicitly declare the main dispatcher to run coroutine on Android, which is compatible with changes in the [latest flutter](https://github.com/flutter/flutter/issues/34993). [#2](https://github.com/line/flutter_line_sdk/issues/2)

## 1.0.1

### Fixed

* Internal code formatting and better structure.
* Improve API reference.

## 1.0.0

* Initial release of flutter plugin for LINE SDK.
