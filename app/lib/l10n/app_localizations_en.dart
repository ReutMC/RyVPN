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
  String get signInIntro => 'Sign in with your Firefox Account to connect.';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get emailInvalid => 'Enter a valid email address';

  @override
  String get passwordEmpty => 'Enter your password';

  @override
  String get signIn => 'Sign in';

  @override
  String get signingIn => 'Signing in…';

  @override
  String get cancel => 'Cancel';

  @override
  String get close => 'Close';

  @override
  String get tryAgain => 'Try again';

  @override
  String get done => 'Done';

  @override
  String get continueLabel => 'Continue';

  @override
  String get codeLabel => 'Code';

  @override
  String get captchaLabel => 'The text in the picture';

  @override
  String stepEmailCode(String email) {
    return 'A code was emailed to $email. Enter it.';
  }

  @override
  String get stepTotp => 'Enter the code from your authenticator app.';

  @override
  String stepUnblockCode(String email) {
    return 'Mozilla needs an unblock code for $email. Check your email.';
  }

  @override
  String get stepCaptcha =>
      'Enter the text in the picture to prove you are not a robot.';

  @override
  String stepEmailLink(String email) {
    return 'Open the link Mozilla emailed to $email.';
  }

  @override
  String get signInFailed => 'Sign-in failed';

  @override
  String get signInCancelled => 'Sign-in cancelled';

  @override
  String get accountReady => 'Account ready';

  @override
  String get accountReadyHint => 'You can connect now.';

  @override
  String get signInNoAccount => 'No Firefox Account has this email.';

  @override
  String get signInNoAccountHint => 'Create one, then sign in here.';

  @override
  String get signInWrongPassword => 'Wrong password.';

  @override
  String get signInNoPassword =>
      'This account has no password. Set one on Mozilla\'s site.';

  @override
  String get signInTooManyAttempts => 'Too many attempts. Try again later.';

  @override
  String get signInUnblockRejected => 'That unblock code was rejected.';

  @override
  String get signInWrongCode => 'That code is wrong.';

  @override
  String get signInWrongTotp => 'That authenticator code is wrong.';

  @override
  String get signInTooManyCodes => 'Too many codes. Try again later.';

  @override
  String get signInTimedOut => 'The sign-in took too long. Try again.';

  @override
  String get signInNetwork => 'No connection to Mozilla. Check your network.';

  @override
  String get signInDns => 'Mozilla\'s address could not be resolved.';

  @override
  String get createAccountButton => 'Create an account';

  @override
  String get setPasswordButton => 'Set a password';

  @override
  String get captchaBroken => 'The picture could not be shown.';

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
  String signedInAs(String email) {
    return 'Signed in as $email';
  }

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
  String get coreMissing => 'The VPN engine is missing. Reinstall the app.';

  @override
  String get coreLost => 'The VPN engine stopped. Restart the app.';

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
