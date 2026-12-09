// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'RyVPN';

  @override
  String get tagline => 'A tiny VPN for your Firefox Account';

  @override
  String get madeBy => 'Made by ReutMC · github.com/ReutMC';

  @override
  String get signInIntro => 'Sign in with your Firefox Account to connect.';

  @override
  String get signInBrowser => 'Sign in with Firefox Account';

  @override
  String get signInHowHint =>
      'The page opens inside RyVPN. Google and Apple sign-in work too.';

  @override
  String get browserSignInBroken => 'The sign-in page could not open';

  @override
  String get signInFailed => 'Sign-in failed';

  @override
  String get signInTimedOut => 'The sign-in took too long. Try again.';

  @override
  String get signInCancelled => 'Sign-in cancelled';

  @override
  String get tryAgain => 'Try again';

  @override
  String get cancel => 'Cancel';

  @override
  String get statusConnected => 'Connected';

  @override
  String get statusConnecting => 'Connecting…';

  @override
  String get statusDisconnected => 'Not connected';

  @override
  String get statusOffline => 'No network';

  @override
  String get connect => 'Connect';

  @override
  String get disconnect => 'Disconnect';

  @override
  String get countryLabel => 'Country';

  @override
  String get automaticCountry => 'Automatic (best)';

  @override
  String get chooseCountry => 'Choose a country';

  @override
  String get searchCountry => 'Search countries';

  @override
  String get noCountries => 'No countries found';

  @override
  String latencyMs(int ms) {
    return '$ms ms';
  }

  @override
  String get latencyUnknown => '—';

  @override
  String get latencyMeasuring => 'Measuring…';

  @override
  String get signOut => 'Sign out';

  @override
  String get signOutConfirmTitle => 'Sign out?';

  @override
  String get signOutConfirmBody => 'You will need to sign in again to connect.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get theme => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get connectButton => 'Connect button';

  @override
  String get connectButtonStyle => 'Connect Button Style';

  @override
  String connectButtonStyleSubtitle(String style) {
    return '$style';
  }

  @override
  String get chooseConnectButtonStyle => 'Choose Connect Button Style';

  @override
  String get connectButtonPreviewOff => 'Disconnected';

  @override
  String get connectButtonPreviewConnecting => 'Connecting…';

  @override
  String get connectButtonPreviewOn => 'Connected';

  @override
  String get language => 'Language';

  @override
  String get languagePersian => 'فارسی';

  @override
  String get languageEnglish => 'English';

  @override
  String get about => 'About';

  @override
  String get aboutTitle => 'About RyVPN';

  @override
  String version(String version) {
    return 'Version $version';
  }

  @override
  String get license => 'License';

  @override
  String get licenseDetail => 'GPL-3.0';

  @override
  String get disclaimerTitle => 'Unofficial';

  @override
  String get disclaimerBody =>
      'RyVPN is an unofficial client. It is not made, owned, sponsored, or endorsed by Mozilla, and is not affiliated with Mozilla. You sign in with your own Firefox Account; Mozilla\'s terms and data limits apply.';

  @override
  String get portLimitTitle => 'Port limits';

  @override
  String get portLimitBody =>
      'Mozilla\'s servers carry only TCP 80, 443, 8080, and 8443, and a limited set of UDP ports. Other ports, such as email and SSH, do not go through.';

  @override
  String updateAvailable(String version) {
    return 'Version $version is available';
  }

  @override
  String get updateOpen => 'Open the release page';

  @override
  String get updateCheck => 'Check for updates';

  @override
  String get updateNone => 'You have the newest version';

  @override
  String get updateChecking => 'Checking…';

  @override
  String get updateFailed => 'The update check failed';

  @override
  String get coreStarting => 'Starting…';

  @override
  String get startingCore => 'The VPN engine is starting…';

  @override
  String get errNotAnswering =>
      'The VPN engine is not answering. Restart the app.';

  @override
  String get errRefused =>
      'Another program is answering at the VPN engine\'s address.';

  @override
  String errPortInUse(String port) {
    return 'The port $port is taken by another program.';
  }

  @override
  String errNoCore(String path) {
    return 'The VPN engine is missing: $path';
  }

  @override
  String errCoreExited(String detail) {
    return 'The VPN engine stopped: $detail';
  }

  @override
  String get tunInstallPrompt =>
      'RyVPN needs to install its tunnel service. Windows will ask for administrator permission.';

  @override
  String get tunInstallCancelled =>
      'The tunnel service was not installed, so the VPN cannot connect.';

  @override
  String tunInstallFailed(String error) {
    return 'The tunnel service could not be installed: $error';
  }

  @override
  String get tunInstallWaiting => 'Waiting for Windows\' permission…';

  @override
  String get tunMissing => 'The tunnel service is not installed.';

  @override
  String get tunNotRunning =>
      'The tunnel service is not running. Install it again.';

  @override
  String get tunOutdated => 'The tunnel service is outdated. Install it again.';

  @override
  String get tunAppOutdated =>
      'This version of RyVPN is too old for the tunnel service.';

  @override
  String get tunBusy => 'The tunnel service is busy. Try again.';

  @override
  String get tunNoDriver =>
      'Windows has no TUN driver available. Restart the computer and try again.';

  @override
  String get tunLost => 'The tunnel was lost. Connect again.';

  @override
  String get tunFailed => 'The tunnel could not start.';

  @override
  String get vpnDenied => 'Android did not allow the VPN.';

  @override
  String get connectFailed => 'Could not connect. Try again.';

  @override
  String get coreUnavailable =>
      'The VPN engine is not answering. Restart the app.';

  @override
  String errorGeneric(String error) {
    return 'Something went wrong: $error';
  }

  @override
  String get connectingHint => 'RyVPN is connecting to Mozilla\'s servers.';

  @override
  String connectedHint(String country) {
    return 'Your traffic goes through $country.';
  }
}
