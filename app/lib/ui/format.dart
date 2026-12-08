/// Formatting for people: sizes use the familiar names (GB = GiB), as the
/// core's quota does, and numbers keep Latin digits so addresses and sizes
/// read the same in every language.
library;

/// An email with its name hidden but for the first two letters, for
/// screens others may see: al•••••@example.com.
String maskEmail(String email) {
  final at = email.indexOf('@');
  final name = at < 0 ? email : email.substring(0, at);
  final domain = at < 0 ? '' : email.substring(at);
  final shown = name.substring(0, name.length < 4 ? (name.isEmpty ? 0 : 1) : 2);
  return '$shown•••••$domain';
}

String formatBytes(int bytes) {
  const units = ['B', 'KB', 'MB', 'GB', 'TB'];
  var value = bytes.toDouble();
  var unit = 0;
  while (value >= 1024 && unit < units.length - 1) {
    value /= 1024;
    unit++;
  }
  final digits = unit == 0 || value >= 100 ? 0 : 1;
  return ltr('${value.toStringAsFixed(digits)} ${units[unit]}');
}

/// Keeps "694 KB/s" in this order inside right-to-left text (a Unicode
/// left-to-right isolate).
String ltr(String s) => '\u2066$s\u2069';

/// Folds text for a search field: lower case, trimmed, and the letters a
/// Persian keyboard and an Arabic one write differently made one, so a name
/// written with either is found by the other. The zero-width non-joiner
/// becomes a space, so a name joined with it is found by typing a space.
String foldForSearch(String text) => text
    .toLowerCase()
    .trim()
    .replaceAll('\u064A', '\u06CC')
    .replaceAll('\u0643', '\u06A9')
    .replaceAll('\u200C', ' ');
