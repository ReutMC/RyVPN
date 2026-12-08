<div align="center">

**English** &nbsp;·&nbsp; [فارسی](README_fa.md)

</div>

<h1 align="center">RyVPN</h1>

<p align="center"><b>Unofficial.</b> RyVPN is an independent project. It is not made, owned, sponsored, or endorsed by Mozilla, and is not affiliated with Mozilla in any way. See the <a href="#notice">notice</a>.</p>

RyVPN is a very small client for Mozilla's Firefox VPN, for **Android** and **Windows**, made by [ReutMC](https://github.com/ReutMC). You sign in with your own Firefox Account, pick a country, and tap Connect: all of the device's traffic then goes through the VPN tunnel.

It is built on the open-source [Arman VPN](https://github.com/armanlife/arman-vpn-client) client, with its Go core and Flutter interface, and keeps only what this app needs: signing in, choosing a country, the full tunnel, the theme, the language, and an update check against this repository's releases.

## Notice

- RyVPN is **unofficial**. Mozilla did not make it, does not own, sponsor, or endorse it, and has no part in its development or support. Questions and problems belong in [this repository](https://github.com/ReutMC/RyVPN/issues), not with Mozilla.
- You sign in with **your own Firefox Account**. Mozilla's terms, data limits, and availability apply to that account. Your password and sign-in tokens stay on your device.
- RyVPN has **no telemetry and no analytics**. It talks to Mozilla's own endpoints, and to GitHub to check for a newer release. Nothing else.

## Features

- **One screen.** The status, the country, a Connect button, and a timer. Nothing else.
- **Sign in with a Firefox Account.** The sign-in page opens inside the app, exactly as Mozilla made it: the Firefox Account password, Google or Apple sign-in, the email confirmation and the CAPTCHA all happen there, and RyVPN reads the session the page signs in with — the password never touches the app. Connect stays unreachable until you are signed in.
- **Full tunnel.** On Android the VPN routes all IPv4 and IPv6 traffic. On Windows a Wintun adapter with automatic routes carries everything. DNS goes through the tunnel, resolved over DNS-over-HTTPS inside it.
- **Country choice.** "Automatic (best)" or a country from Mozilla's server list, with its flag and its delay, and a search field.
- **Two languages, two themes.** English and Persian (fully right-to-left), with a light and a dark theme.
- **No split tunneling.** Every app goes through the VPN; there are no per-app rules to get wrong.

## Screenshots

<p align="center">
<img src="docs/screenshots/login.png" width="260" alt="Signing in with a Firefox Account">
&nbsp;
<img src="docs/screenshots/home-dark.png" width="260" alt="The home screen">
&nbsp;
<img src="docs/screenshots/countries.png" width="260" alt="Choosing a country">
&nbsp;
<img src="docs/screenshots/settings.png" width="260" alt="The settings">
</p>

## Download

| System | File |
| --- | --- |
| Android, every phone | [RyVPN-Android-universal.apk](https://github.com/ReutMC/RyVPN/releases/latest/download/RyVPN-Android-universal.apk) |
| Android, most phones (ARM64) | [RyVPN-Android-arm64-v8a.apk](https://github.com/ReutMC/RyVPN/releases/latest/download/RyVPN-Android-arm64-v8a.apk) |
| Android, older phones (ARMv7) | [RyVPN-Android-armeabi-v7a.apk](https://github.com/ReutMC/RyVPN/releases/latest/download/RyVPN-Android-armeabi-v7a.apk) |
| Android, x86_64 | [RyVPN-Android-x86_64.apk](https://github.com/ReutMC/RyVPN/releases/latest/download/RyVPN-Android-x86_64.apk) |
| Windows installer (x64) | [RyVPN-Windows-Setup-x64.exe](https://github.com/ReutMC/RyVPN/releases/latest/download/RyVPN-Windows-Setup-x64.exe) |
| Windows portable (x64) | [RyVPN-Windows-Portable-x64.exe](https://github.com/ReutMC/RyVPN/releases/latest/download/RyVPN-Windows-Portable-x64.exe) |

The newest release is on the [releases page](https://github.com/ReutMC/RyVPN/releases/latest); its `SHA256SUMS.txt` holds every file's checksum.

**Which file should I download?**

- **Android:** if you are not sure, take **Universal**; it installs on every phone. **ARM64** is for most phones today and is smaller. **ARMv7** is for older phones. **x86_64** is for emulators and a few tablets.
- **Windows:** **Setup** is a normal installer. **Portable** is a single executable that needs no installation: it unpacks itself into `%LOCALAPPDATA%\RyVPN` and runs from there, keeping its account and settings even when you replace it with a newer one.

## How to use

1. Open RyVPN and sign in with your Firefox Account.
2. Tap the country chip to keep **Automatic** or to choose a country.
3. Tap **Connect**. Android asks for permission to set up the VPN the first time; Windows asks for administrator permission once, to install its tunnel service.
4. Tap the button again to disconnect. Your normal network and DNS settings come back.

To check that it works, visit an IP-lookup site while connected: it should show the country you chose. A DNS-leak test should show only Mozilla's resolvers.

## Known limitations

Mozilla's servers carry only a limited set of ports:

- **TCP:** 80, 443, 8080, and 8443. Other ports, such as email (25, 465, 587, 993) and SSH (22), are refused. Git over SSH to GitHub is the exception: it goes through port 443 by itself.
- **UDP:** 80, 443, 3478, 8080, 8443, and 49152-65534. Calls and games on other ports do not go through.

Also:

- RyVPN needs a Firefox Account with VPN access; Mozilla's data limit for the account applies.
- The tunnel is only as reliable as Mozilla's service; RyVPN adds no servers of its own.

## Build from source

You need Flutter (stable), Go (the version in [`core/go.mod`](core/go.mod)), the Android SDK with the NDK named in [`app/android/app/build.gradle.kts`](app/android/app/build.gradle.kts), a JDK 17, and `gomobile`.

```sh
# The Go core, as an Android library.
cd core
gomobile bind -target=android -androidapi 24 -trimpath \
  -o ../app/android/app/libs/core.aar ./mobile

# The Android app.
cd ../app
flutter pub get
flutter build apk --release

# The Windows app (on Windows), its core, and the installer.
flutter build windows --release
cd ../core
go generate ./cmd/ryvpn-core ./cmd/ryvpn-tun
mkdir -p ../app/build/windows/x64/runner/Release/core
go build -trimpath -o ../app/build/windows/x64/runner/Release/core/ryvpn-core.exe ./cmd/ryvpn-core
go build -trimpath -o ../app/build/windows/x64/runner/Release/core/ryvpn-tun.exe ./cmd/ryvpn-tun

# The single-file portable executable, from the same app folder.
cd ..
powershell Compress-Archive -Path app/build/windows/x64/runner/Release/* -DestinationPath app.zip
cp app.zip core/cmd/ryvpn-portable/app.zip
cd core
go generate ./cmd/ryvpn-portable
go build -trimpath -ldflags "-X main.version=1.0.0" -o ../RyVPN-Portable.exe ./cmd/ryvpn-portable
```

The release workflow in [`.github/workflows/release.yml`](.github/workflows/release.yml) does all of this, signs the APKs, and publishes them.

## License

RyVPN is free software under the **GNU General Public License, version 3**. See [LICENSE](LICENSE).

## Credits

RyVPN is made by [ReutMC](https://github.com/ReutMC). It is a fork of [Arman VPN](https://github.com/armanlife/arman-vpn-client) by its own developer; thank you for the core, the tunnel, and the sign-in flow. It is built on the work of these open-source projects:

- [Flutter](https://flutter.dev)
- [Go](https://go.dev)
- [quic-go](https://github.com/quic-go/quic-go)
- [uTLS](https://github.com/refraction-networking/utls)
- [sing-tun](https://github.com/SagerNet/sing-tun)
- [gVisor](https://gvisor.dev)
- [Wintun](https://www.wintun.net)
- [hev-socks5-tunnel](https://github.com/heiher/hev-socks5-tunnel)
- [flag-icons](https://github.com/lipis/flag-icons)
- [Vazirmatn](https://github.com/rastikerdar/vazirmatn) and [Inter](https://github.com/rsms/inter), under the SIL Open Font License

Mozilla and Fastly provide the service RyVPN connects to; neither is involved in this project.

RyVPN uses the names "Firefox" and "Mozilla" only to describe what it connects to. It ships no Mozilla or Firefox logo or artwork.
