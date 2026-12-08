import 'dart:io';

import '../core/android_core.dart';

/// Opens [url] in the system's browser.
Future<void> openLink(String url) async {
  if (Platform.isAndroid) {
    await AndroidCore.openUrl(url);
    return;
  }
  if (Platform.isWindows) {
    await Process.run('cmd', ['/c', 'start', '', url]);
  }
}
