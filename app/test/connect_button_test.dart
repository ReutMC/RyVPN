import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ryvpn/app_settings.dart';
import 'package:ryvpn/l10n/app_localizations.dart';
import 'package:ryvpn/ui/connect_button/connect_button_picker_page.dart';
import 'package:ryvpn/ui/connect_button/ry_connect_button.dart';

Widget _app(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  // Every design paints in every state.
  testWidgets('every one of the 32 styles paints in every state', (
    tester,
  ) async {
    for (final style in RyConnectButtonStyle.values) {
      for (final state in RyConnectState.values) {
        await tester.pumpWidget(
          _app(RyConnectButton(style: style, state: state, onTap: () {})),
        );
        await tester.pump(const Duration(milliseconds: 120));
        expect(tester.takeException(), isNull,
            reason: 'style ${style.name} threw while ${state.name}');
      }
    }
  });

  // The circular designs keep the constructor's promise about their
  // size, and the compact preview keeps the design's own measures.
  testWidgets('the button keeps its size', (tester) async {
    await tester.pumpWidget(
      _app(
        RyConnectButton(
          style: RyConnectButtonStyle.ripple,
          state: RyConnectState.off,
          size: 200,
          onTap: () {},
        ),
      ),
    );
    await tester.pump();
    expect(tester.getSize(find.byType(RyConnectButton)), const Size(200, 200));

    await tester.pumpWidget(
      _app(
        RyConnectButton(
          style: RyConnectButtonStyle.pillSwitch,
          state: RyConnectState.off,
          onTap: () {},
        ),
      ),
    );
    await tester.pump();
    expect(tester.getSize(find.byType(RyConnectButton)), const Size(202, 67));
  });

  // A press reaches the app only when the button is enabled: the button
  // itself only paints.
  testWidgets('a tap calls back, a disabled one does not', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      _app(
        RyConnectButton(
          style: RyConnectButtonStyle.ripple,
          state: RyConnectState.off,
          onTap: () => taps++,
        ),
      ),
    );
    await tester.tap(find.byType(RyConnectButton));
    await tester.pump();
    expect(taps, 1);

    await tester.pumpWidget(
      _app(
        RyConnectButton(
          style: RyConnectButtonStyle.ripple,
          state: RyConnectState.off,
          enabled: false,
          onTap: () => taps++,
        ),
      ),
    );
    await tester.tap(find.byType(RyConnectButton), warnIfMissed: false);
    await tester.pump();
    expect(taps, 1);
  });

  // The storage round-trip: every name comes back, and the broken and
  // the unknown fall back to the ripple, the app's own design.
  test('the storage value round-trips, and the unknown fall back', () {
    for (final style in RyConnectButtonStyle.values) {
      expect(RyConnectButtonStyleX.fromStorage(style.storageValue), style,
          reason: style.storageValue);
    }
    expect(
        RyConnectButtonStyleX.fromStorage(null), RyConnectButtonStyle.ripple);
    expect(RyConnectButtonStyleX.fromStorage(''), RyConnectButtonStyle.ripple);
    expect(RyConnectButtonStyleX.fromStorage('nonsense'),
        RyConnectButtonStyle.ripple);
  });

  // Every design names itself in both languages.
  test('the styles name themselves in both languages', () {
    for (final style in RyConnectButtonStyle.values) {
      expect(style.label(fa: false), isNotEmpty);
      expect(style.label(fa: true), isNotEmpty);
    }
    expect(RyConnectButtonStyle.ripple.label(fa: false), 'V2 Ripple');
    expect(RyConnectButtonStyle.ripple.label(fa: true), 'موجی');
    expect(RyConnectButtonStyle.orbitRunner.label(fa: false), 'Orbit Runner');
  });

  // The settings keep the choice and fall back over a broken one.
  test('the settings keep the chosen style', () {
    final s = AppSettings();
    expect(s.connectButtonStyle, RyConnectButtonStyle.ripple);
    s.update(connectButtonStyle: RyConnectButtonStyle.liquidFill);
    expect(s.connectButtonStyle, RyConnectButtonStyle.liquidFill);
    expect(s.connectButtonStyle.storageValue, 'liquidFill');
  });

  // The picker: the 32 designs, a live demo of the chosen one, and a
  // tap that chooses, saves, and closes.
  testWidgets('the picker chooses a style and closes', (tester) async {
    final settings = AppSettings();
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(),
      ),
    );
    final nav = tester.state<NavigatorState>(find.byType(Navigator));
    nav.push(
      MaterialPageRoute(
        builder: (_) => ConnectButtonPickerPage(settings: settings),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    // The demo of the chosen one, and a tile for every design.
    expect(find.byType(RyConnectButton), findsNWidgets(33));
    // The chosen design's name: once under the demo, once on its tile.
    expect(find.text('V2 Ripple'), findsNWidgets(2));

    // A tap on a tile's preview chooses it and closes the page.
    final tile = find.byWidgetPredicate(
      (w) => w is RyConnectButton && w.style == RyConnectButtonStyle.liquidFill,
    );
    expect(tile, findsOneWidget);
    await tester.ensureVisible(tile);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(tile, warnIfMissed: false);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 100));

    expect(settings.connectButtonStyle, RyConnectButtonStyle.liquidFill);
    expect(find.byType(ConnectButtonPickerPage), findsNothing);
    expect(nav.canPop(), isFalse);
  });
}
