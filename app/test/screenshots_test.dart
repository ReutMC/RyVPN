import 'package:material_ui/material_ui.dart';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ryvpn/app.dart';
import 'package:ryvpn/app_settings.dart';
import 'package:ryvpn/core/core_api.dart';
import 'package:ryvpn/core/core_controller.dart';
import 'package:ryvpn/core/models.dart';
import 'package:ryvpn/ui/country_picker.dart';
import 'package:ryvpn/ui/settings_page.dart';

/// Renders the app's screens with real fonts and a fake core, so the
/// README's screenshots are the real interface.
///
/// Skipped unless RYVPN_SCREENSHOTS is set: it reads the icon font from a
/// Flutter SDK on this machine. To make the pictures:
///
///     cd app
///     RYVPN_SCREENSHOTS=1 flutter test test/screenshots_test.dart \
///         --update-goldens --dart-define=APP_VERSION=1.0.0
///
/// The images land in app/docs/screenshots; move them to docs/screenshots.
class _FakeApi extends CoreApi {
  _FakeApi() : super(CoreEndpoint(Uri.parse('http://127.0.0.1:1/'), 'token'));

  @override
  Future<CoreStatus> status() async => CoreStatus.fromJson(_status);

  bool _empty = false;

  @override
  Future<AccountList> accounts() async => AccountList.fromJson({
    'accounts': _empty
        ? []
        : [
            {
              'id': 'a1',
              'name': 'Firefox',
              'email': 'person@example.com',
              'status': 'ready',
              'enabled': true,
              'active': true,
            },
          ],
  });

  @override
  Future<LocationList> locations() async =>
      LocationList.fromJson(_locations);
}

const _status = {
  'state': {'phase': 'running'},
  'proxy': {'started_at': '2026-12-08T10:00:00Z'},
  'active_account': {'id': 'a1', 'email': 'person@example.com'},
  'last_test': {'ok': true, 'at': '2026-12-08T10:01:00Z', 'response_ms': 42},
  'system_proxy': 'tun',
  'tun_supported': true,
  'tun': {'state': 'on', 'installed': true},
  'selection': 'de',
  'selection_name': 'Germany',
  'version': '1.0.0',
};

const _locations = {
  'locations': [
    {'code': 'de', 'name': 'Germany', 'ping_ms': 55},
    {'code': 'de', 'name': 'Germany', 'ping_ms': 55},
    {'code': 'nl', 'name': 'Netherlands', 'ping_ms': 61},
    {'code': 'us', 'name': 'United States', 'ping_ms': 120},
  ],
};

Future<void> _fonts() async {
  if (!Platform.environment.containsKey('RYVPN_SCREENSHOTS')) return;
  for (final entry in const {
    'Inter': 'assets/fonts/Inter',
    'Vazirmatn': 'assets/fonts',
  }.entries) {
    final loader = FontLoader(entry.key);
    for (final weight in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
      loader.addFont(
        rootBundle.load('${entry.value}/${entry.key}-$weight.ttf'),
      );
    }
    await loader.load();
  }
  // The icons the interface uses, from the Flutter SDK's own copy.
  final iconBytes = await File(
    '/tmp/flutter/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
  ).readAsBytes();
  final icons = FontLoader('MaterialIcons')
    ..addFont(Future.value(ByteData.view(iconBytes.buffer)));
  await icons.load();
}

Future<CoreController> _core({bool empty = false}) async {
  final api = _FakeApi().._empty = empty;
  final core = CoreController(() async => api)..start();
  await core.refresh(accountsToo: true);
  await core.loadLocations();
  return core;
}

void main() {
  final on = Platform.environment.containsKey('RYVPN_SCREENSHOTS');
  setUpAll(_fonts);

  testWidgets('login', (tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final core = await _core(empty: true);
    await tester.pumpWidget(RyApp(core: core, settings: AppSettings()));
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    await expectLater(
      find.byType(RyApp),
      matchesGoldenFile('../docs/screenshots/login.png'),
    );
    core.stopPolling();
  }, skip: !on);

  testWidgets('home', (tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final core = await _core();
    final settings = AppSettings()..themeMode = ThemeMode.dark;
    await tester.pumpWidget(RyApp(core: core, settings: settings));
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    await expectLater(
      find.byType(RyApp),
      matchesGoldenFile('../docs/screenshots/home-dark.png'),
    );
    core.stopPolling();
  }, skip: !on);

  testWidgets('countries', (tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final core = await _core();
    await tester.pumpWidget(RyApp(core: core, settings: AppSettings()));
    await tester.pump();
    final context = tester.element(find.byType(Scaffold).first);
    // The sheet's own future ends when the user picks; nobody waits here.
    // ignore: unawaited_futures
    showCountryPicker(context, core);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await expectLater(
      find.byType(RyApp),
      matchesGoldenFile('../docs/screenshots/countries.png'),
    );
    core.stopPolling();
  }, skip: !on);

  testWidgets('settings', (tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final core = await _core();
    await tester.pumpWidget(RyApp(core: core, settings: AppSettings()));
    await tester.pump();
    final context = tester.element(find.byType(Scaffold).first);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SettingsPage(core: core, settings: AppSettings()),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await expectLater(
      find.byType(RyApp),
      matchesGoldenFile('../docs/screenshots/settings.png'),
    );
    core.stopPolling();
  }, skip: !on);
}
