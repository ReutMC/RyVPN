/// The app's version, "major.minor.patch": `version` in pubspec.yaml, which
/// the build passes (--dart-define=APP_VERSION=1.0.0). "0.0.0" is a
/// development build.
const appVersion = String.fromEnvironment('APP_VERSION', defaultValue: '0.0.0');

/// The GitHub repository, "owner/name", for the links and the update check.
const githubRepo = 'ReutMC/RyVPN';

/// The releases page, and GitHub's API answer for the newest release.
const releasesUrl = 'https://github.com/$githubRepo/releases';
const latestReleaseApi = 'https://api.github.com/repos/$githubRepo/releases/latest';

/// The release's files, under their stable names so that
/// `releases/latest/download/<name>` always fetches the newest one.
const releaseAssets = {
  'android-universal': 'RyVPN-Android-universal.apk',
  'android-arm64-v8a': 'RyVPN-Android-arm64-v8a.apk',
  'android-armeabi-v7a': 'RyVPN-Android-armeabi-v7a.apk',
  'android-x86_64': 'RyVPN-Android-x86_64.apk',
  'windows-setup': 'RyVPN-Windows-Setup-x64.exe',
  'windows-portable': 'RyVPN-Windows-Portable-x64.exe',
};

/// The file of the newest release for this copy of the app: on a phone the
/// APK for its processor, on Windows the installer.
String assetName({
  required String os,
  String abi = '',
  required bool installed,
}) {
  if (os == 'android') {
    const abis = {'arm64-v8a', 'armeabi-v7a', 'x86_64'};
    return releaseAssets['android-${abis.contains(abi) ? abi : 'universal'}']!;
  }
  if (os == 'windows') {
    return releaseAssets[installed ? 'windows-setup' : 'windows-portable']!;
  }
  return '';
}

/// Where a person makes a Firefox Account.
const firefoxAccountSignUpUrl = 'https://accounts.firefox.com/signup';

/// Where an account without a password sets one.
const firefoxAccountSetPasswordUrl =
    'https://accounts.firefox.com/settings/change_password';

/// The newest release's file, under its stable name.
String releaseDownloadUrl(String asset) =>
    '$releasesUrl/latest/download/$asset';
