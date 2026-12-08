import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../app_info.dart';

/// A newer release of the app, as GitHub's API describes it.
class AppUpdate {
  const AppUpdate({required this.version, required this.url});

  /// "major.minor.patch", without the leading v.
  final String version;

  /// The release's page.
  final String url;
}

/// Whether [version] is newer than [current] (both "major.minor.patch").
bool newerVersion(String version, String current) {
  final v = _numbers(version);
  final c = _numbers(current);
  if (v == null || c == null) return false;
  for (var i = 0; i < 3; i++) {
    if (v[i] != c[i]) return v[i] > c[i];
  }
  return false;
}

List<int>? _numbers(String version) {
  final parts = version.replaceFirst(RegExp('^[vV]'), '').split('.');
  if (parts.length != 3) return null;
  final numbers = <int>[];
  for (final part in parts) {
    final n = int.tryParse(part);
    if (n == null) return null;
    numbers.add(n);
  }
  return numbers;
}

/// Asks GitHub for the newest release; null when this is the newest one or
/// when the repository has no release yet. Only the update check talks to
/// GitHub; nothing else leaves the device except Mozilla's own endpoints.
Future<AppUpdate?> checkForUpdate({
  String current = appVersion,
  String? api,
  HttpClient? client,
}) async {
  final http = client ?? HttpClient();
  try {
    final request = await http
        .getUrl(Uri.parse(api ?? latestReleaseApi))
        .timeout(const Duration(seconds: 20));
    request.headers
      ..set(HttpHeaders.acceptHeader, 'application/vnd.github+json')
      ..set(HttpHeaders.userAgentHeader, 'RyVPN/$current');
    final response = await request.close().timeout(const Duration(seconds: 20));
    // GitHub's answer for a repository without releases.
    if (response.statusCode == 404) {
      await response.drain<void>();
      return null;
    }
    if (response.statusCode != 200) {
      await response.drain<void>();
      throw HttpException('HTTP ${response.statusCode}');
    }
    final body = await utf8.decodeStream(response);
    final json = jsonDecode(body);
    if (json is! Map<String, Object?>) return null;
    final tag = json['tag_name'];
    final url = json['html_url'];
    if (tag is! String || url is! String) return null;
    final version = tag.replaceFirst(RegExp('^[vV]'), '');
    if (!newerVersion(version, current)) return null;
    return AppUpdate(version: version, url: url);
  } on Exception {
    rethrow;
  } finally {
    if (client == null) http.close(force: true);
  }
}
