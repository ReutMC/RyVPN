import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'app.dart';
import 'app_settings.dart';
import 'core/android_core.dart';
import 'core/core_api.dart';
import 'core/core_controller.dart';
import 'core/core_process.dart';
import 'core/ports.dart';
import 'core/tun_service.dart';

/// Windows: the core runs as this app's child process (`-app`) and exits
/// when the app does. Arguments: `--data-dir=<path>` (default: see
/// [CoreLocator.dataDir]) and `--core=<path>` (default:
/// [CoreProcess.executableFrom], `core\ryvpn-core.exe` beside the app).
/// Android: the core runs in this app's process, in a foreground service
/// that keeps the VPN up while the UI is closed.
Future<void> main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();
  if (Platform.isAndroid) return runAndroid();

  final dataDir = CoreLocator.dataDir(args);
  final settings = await AppSettings.load(dataDir);
  final process = CoreProcess(
    executable: CoreProcess.executableFrom(args),
    dataDir: dataDir,
  );
  final core = CoreController(
    process.connect,
    moveStoppedCore: (port) async {
      final listen = await CoreLocator.dashboardListen(dataDir);
      await CoreLocator.setDashboardListen(dataDir, withPort(listen, port));
      process.retryNow();
    },
    retryStoppedCore: () async => process.retryNow(),
    tunService: TunService.besideCore(process.executable),
  )..start();
  AppLifecycleListener(
    onResume: core.retryNow,
    onShow: () => core.onScreen = true,
    onHide: () => core.onScreen = false,
  );
  runApp(RyApp(core: core, settings: settings));
}

/// Android: the core runs in this app's process, in a foreground service
/// that keeps the VPN up while the UI is closed.
Future<void> runAndroid() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Edge to edge: the home page's colors the status bar.
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
    ),
  );
  final dataDir = await AndroidCore.dataDir();
  final settings = await AppSettings.load(dataDir);
  final core = CoreController(
    AndroidCore(dataDir).connect,
    turnOn: AndroidCore.setOn,
  )..start();
  AppLifecycleListener(
    onResume: core.retryNow,
    onShow: () => core.onScreen = true,
    onHide: () => core.onScreen = false,
  );
  runApp(RyApp(core: core, settings: settings));
}
