import 'package:flutter_test/flutter_test.dart';
import 'package:ryvpn/app_info.dart';
import 'package:ryvpn/core/updates.dart';

void main() {
  group('newerVersion', () {
    test('a newer patch is newer', () {
      expect(newerVersion('1.0.1', '1.0.0'), isTrue);
    });

    test('the same version is not newer', () {
      expect(newerVersion('1.0.0', '1.0.0'), isFalse);
    });

    test('an older version is not newer', () {
      expect(newerVersion('0.9.9', '1.0.0'), isFalse);
    });

    test('a newer minor is newer than a higher patch', () {
      expect(newerVersion('1.1.0', '1.0.9'), isTrue);
    });

    test('a leading v is accepted', () {
      expect(newerVersion('v1.0.1', '1.0.0'), isTrue);
    });

    test('a malformed version is not newer', () {
      expect(newerVersion('banana', '1.0.0'), isFalse);
      expect(newerVersion('1.0', '1.0.0'), isFalse);
    });
  });

  group('assetName', () {
    test('the universal APK by default', () {
      expect(
        assetName(os: 'android', installed: false),
        'RyVPN-Android-universal.apk',
      );
    });

    test('the APK of the phone processor', () {
      expect(
        assetName(os: 'android', abi: 'arm64-v8a', installed: false),
        'RyVPN-Android-arm64-v8a.apk',
      );
    });

    test('an unknown processor gets the universal APK', () {
      expect(
        assetName(os: 'android', abi: 'riscv64', installed: false),
        'RyVPN-Android-universal.apk',
      );
    });

    test('the Windows installer or the portable executable', () {
      expect(
        assetName(os: 'windows', installed: true),
        'RyVPN-Windows-Setup-x64.exe',
      );
      expect(
        assetName(os: 'windows', installed: false),
        'RyVPN-Windows-Portable-x64.exe',
      );
    });

    test('the download links use the latest release', () {
      expect(
        releaseDownloadUrl('RyVPN-Windows-Setup-x64.exe'),
        'https://github.com/ReutMC/RyVPN/releases/latest/download/'
        'RyVPN-Windows-Setup-x64.exe',
      );
    });
  });

  test('the app version is set for the build', () {
    expect(appVersion, isNotEmpty);
  });
}
