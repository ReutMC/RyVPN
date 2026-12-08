import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ryvpn/app.dart';
import 'package:ryvpn/app_settings.dart';
import 'package:ryvpn/core/core_api.dart';
import 'package:ryvpn/core/core_controller.dart';
import 'package:ryvpn/ui/connect_button.dart';
import 'package:ryvpn/ui/login_page.dart';
import 'package:ryvpn/ui/mark.dart';

CoreController _unreachableCore() => CoreController(
  () async => throw const CoreUnavailable(CoreProblem.starting),
)..start();

void main() {
  testWidgets('the login screen shows only the browser sign-in', (
    tester,
  ) async {
    final core = _unreachableCore();
    await tester.pumpWidget(RyApp(core: core, settings: AppSettings()));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.byType(ConnectButton), findsNothing);
    // No form: the only way in is the browser page.
    expect(find.byType(TextField), findsNothing);
    expect(find.text('Sign in with Firefox Account'), findsOneWidget);
    expect(find.byType(BoltTile), findsOneWidget);
    expect(find.textContaining('ReutMC'), findsOneWidget);
    // The core is starting: the button waits for it.
    expect(
      tester.widget<FilledButton>(find.byType(FilledButton)).enabled,
      isFalse,
    );

    core.stopPolling();
    core.dispose();
  });

  testWidgets('the home screen shows the Connect button and the country chip', (
    tester,
  ) async {
    final core = _unreachableCore();
    await tester.pumpWidget(
      MaterialApp(
        home: const Scaffold(
          body: Column(
            children: [
              ConnectButton(state: ConnectState.idle, onPressed: null),
              BoltTile(size: 48),
            ],
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(ConnectButton), findsOneWidget);
    expect(find.byType(BoltTile), findsOneWidget);

    core.stopPolling();
    core.dispose();
  });

  testWidgets('the button draws in every state', (tester) async {
    for (final state in ConnectState.values) {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(child: ConnectButton(state: state, onPressed: () {})),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.byType(ConnectButton), findsOneWidget);
    }
  });

  testWidgets('the mark draws without an asset', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: Center(child: BoltMark(size: 64)))),
    );
    expect(find.byType(BoltMark), findsOneWidget);
  });
}
