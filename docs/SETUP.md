# Transity Setup

## Local prerequisites
- Flutter stable on `C:\src\flutter` or another location.
- Android Studio and Android SDK/command-line tools.
- JDK 17.
- Windows device/emulator or connected Android device.

## Install/prepare
```powershell
$env:Path = "C:\src\flutter\bin;$env:Path"
flutter doctor
cd "C:\Users\Mithra M\OneDrive\Desktop\MOBILE APP\transity_app"
flutter pub get
flutter analyze
flutter test
flutter run
```

## Android SDK
Install Android Studio, accept SDK licenses, install an API 35/36 platform and emulator/system image, then run `flutter doctor --android-licenses`. Configure `ANDROID_SDK_ROOT` if Flutter cannot locate the SDK.

## App identity
- Launcher label: Transity.
- Android application ID: com.transity.transity_app.
