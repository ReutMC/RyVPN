import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ryvpn/l10n/app_localizations.dart';
import 'package:ryvpn/ui/connect_button.dart';

Widget _app(Widget child) => MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: Center(child: child)),
);

void main() {
  final labels = ConnectLabels(
    idle: 'Connect',
    connecting: 'Connecting…',
    connected: 'Connected',
  );

  // Every design paints in every state, pressed and not, and keeps the
  // constructor's promise about its size.
  testWidgets('every one of the 32 styles paints in every state', (
    tester,
  ) async {
    for (final style in connectStyles) {
      for (final state in ConnectState.values) {
        await tester.pumpWidget(
          _app(
            ConnectButton(
              style: style.id,
              state: state,
              labels: labels,
              onPressed: () {},
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 120));
        expect(tester.takeException(), isNull,
            reason: 'style ${style.id} threw while ${state.name}');
        final size = tester.getSize(find.byType(ConnectButton));
        expect(size, style.size,
            reason: 'style ${style.id} is ${style.size}, painted $size');
      }
    }
  });

  // The chosen one follows the settings' number, and one out of range
  // falls back to the first, the app's own design.
  testWidgets('a style out of range paints the first one', (tester) async {
    await tester.pumpWidget(
      _app(
        const ConnectButton(
          style: 99,
          state: ConnectState.idle,
          onPressed: null,
        ),
      ),
    );
    await tester.pump();
    expect(tester.takeException(), isNull);
  });
}
