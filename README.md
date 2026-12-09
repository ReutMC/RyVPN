<div align="center">

<img src="app/assets/logo.svg" alt="RyVPN logo" width="112">

# RyVPN

**A simple Firefox VPN client for Android and Windows.**

[Download the latest release](https://github.com/ReutMC/RyVPN/releases/latest) · [Report a problem](https://github.com/ReutMC/RyVPN/issues)

[![Latest release](https://img.shields.io/github/v/release/ReutMC/RyVPN?display_name=tag)](https://github.com/ReutMC/RyVPN/releases/latest)
[![License](https://img.shields.io/github/license/ReutMC/RyVPN)](LICENSE)

**English** · [فارسی](README_fa.md)

</div>

RyVPN gives you a straightforward way to use Firefox VPN on **Android** and **Windows**. Sign in with your Firefox Account, choose a location, and connect your device to the VPN.

RyVPN is an **unofficial third-party client**. It is not made, operated, sponsored, or endorsed by Mozilla, and is not affiliated with Mozilla.

## Features

- **Browser-based sign-in:** Sign in through Mozilla's own Firefox Account page inside RyVPN. This is the only sign-in method; RyVPN does not provide a separate email-and-password login form.
- **Device-wide VPN:** Route your device's IPv4 and IPv6 traffic through the VPN tunnel.
- **Location picker:** Choose Automatic (best) or select an available country. Search and view location flags and latency.
- **English and Persian:** Includes a fully right-to-left Persian interface.
- **Light and dark themes:** Switch the appearance from the app settings.
- **Simple controls:** Check the connection status, select a location, connect, and disconnect from one place.
- **Release updates:** Check for newer versions from the app and download them from GitHub Releases.

## Screenshots

<p align="center">
  <img src="app/docs/screenshots/login.png" width="190" alt="Firefox Account sign-in screen">
  &nbsp;&nbsp;
  <img src="app/docs/screenshots/home-dark.png" width="190" alt="RyVPN home screen">
  &nbsp;&nbsp;
  <img src="app/docs/screenshots/countries.png" width="190" alt="Country selection screen">
  &nbsp;&nbsp;
  <img src="app/docs/screenshots/settings.png" width="190" alt="RyVPN settings screen">
</p>

## Download

Get the latest version from the [GitHub Releases page](https://github.com/ReutMC/RyVPN/releases/latest).

| Platform | Download |
| --- | --- |
| Android — all devices | [Universal APK](https://github.com/ReutMC/RyVPN/releases/latest/download/RyVPN-Android-universal.apk) |
| Android — most modern phones | [ARM64 APK](https://github.com/ReutMC/RyVPN/releases/latest/download/RyVPN-Android-arm64-v8a.apk) |
| Android — older ARM phones | [ARMv7 APK](https://github.com/ReutMC/RyVPN/releases/latest/download/RyVPN-Android-armeabi-v7a.apk) |
| Android — x86_64 | [x86_64 APK](https://github.com/ReutMC/RyVPN/releases/latest/download/RyVPN-Android-x86_64.apk) |
| Windows — installer | [Setup x64](https://github.com/ReutMC/RyVPN/releases/latest/download/RyVPN-Windows-Setup-x64.exe) |
| Windows — portable | [Portable x64](https://github.com/ReutMC/RyVPN/releases/latest/download/RyVPN-Windows-Portable-x64.exe) |

**Which Android APK should I choose?** Universal works on all supported Android devices. ARM64 is recommended for most modern phones, ARMv7 is for older 32-bit ARM devices, and x86_64 is mainly for emulators and compatible tablets.

**Which Windows version should I choose?** Setup installs RyVPN normally. Portable runs without a standard installation and keeps its app data under %LOCALAPPDATA%\RyVPN.

Release checksums are available in SHA256SUMS.txt alongside each release.

## Getting started

1. Install and open RyVPN.
2. Select **Sign in with browser**. The Firefox Account page opens inside the app.
3. Complete sign-in on Mozilla's page, including any verification steps it requests.
4. Choose **Automatic** or select a country.
5. Press **Connect**. The first Android connection asks for VPN permission; Windows may request administrator permission to install its tunnel service.
6. Press **Disconnect** when you are finished.

RyVPN does not have a separate direct username-and-password login. Account authentication takes place on the Firefox Account page shown in the app's browser.

## Network limitations

Traffic availability depends on the remote VPN service. The service currently supports only a limited set of ports:

- **TCP:** 80, 443, 8080, and 8443.
- **UDP:** 80, 443, 3478, 8080, 8443, and 49152–65534.

Connections that use other ports may not work through the tunnel. Your Firefox Account must also have access to Firefox VPN, and the service's account limits and availability apply.

## Build from source

You will need Flutter (stable), the Go version specified in core/go.mod, the Android SDK and required NDK, JDK 17, and gomobile.

Android core library:

    cd core
    gomobile bind -target=android -androidapi 24 -trimpath -o ../app/android/app/libs/core.aar ./mobile

Android application:

    cd app
    flutter pub get
    flutter build apk --release

For Windows, build the Flutter Windows application and the Go tunnel components on a Windows machine. The complete release build, packaging, signing, and publishing process is defined in the .github/workflows/release.yml workflow.

## License

RyVPN is licensed under the **GNU General Public License, version 3**. See the LICENSE file.

## Disclaimer

Firefox and Mozilla are trademarks of their respective owner. RyVPN is an unofficial client and is not affiliated with or endorsed by Mozilla. Firefox VPN access, service availability, terms, and account limits are determined by the service provider.
