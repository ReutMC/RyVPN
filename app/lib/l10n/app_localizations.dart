import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fa.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fa'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'RyVPN'**
  String get appTitle;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'A tiny VPN for your Firefox Account'**
  String get tagline;

  /// No description provided for @signInIntro.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your Firefox Account to connect.'**
  String get signInIntro;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @emailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get emailInvalid;

  /// No description provided for @passwordEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get passwordEmpty;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @signingIn.
  ///
  /// In en, this message translates to:
  /// **'Signing in…'**
  String get signingIn;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @codeLabel.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get codeLabel;

  /// No description provided for @captchaLabel.
  ///
  /// In en, this message translates to:
  /// **'The text in the picture'**
  String get captchaLabel;

  /// No description provided for @stepEmailCode.
  ///
  /// In en, this message translates to:
  /// **'A code was emailed to {email}. Enter it.'**
  String stepEmailCode(String email);

  /// No description provided for @stepTotp.
  ///
  /// In en, this message translates to:
  /// **'Enter the code from your authenticator app.'**
  String get stepTotp;

  /// No description provided for @stepUnblockCode.
  ///
  /// In en, this message translates to:
  /// **'Mozilla needs an unblock code for {email}. Check your email.'**
  String stepUnblockCode(String email);

  /// No description provided for @stepCaptcha.
  ///
  /// In en, this message translates to:
  /// **'Enter the text in the picture to prove you are not a robot.'**
  String get stepCaptcha;

  /// No description provided for @stepEmailLink.
  ///
  /// In en, this message translates to:
  /// **'Open the link Mozilla emailed to {email}.'**
  String stepEmailLink(String email);

  /// No description provided for @signInFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign-in failed'**
  String get signInFailed;

  /// No description provided for @signInCancelled.
  ///
  /// In en, this message translates to:
  /// **'Sign-in cancelled'**
  String get signInCancelled;

  /// No description provided for @accountReady.
  ///
  /// In en, this message translates to:
  /// **'Account ready'**
  String get accountReady;

  /// No description provided for @accountReadyHint.
  ///
  /// In en, this message translates to:
  /// **'You can connect now.'**
  String get accountReadyHint;

  /// No description provided for @signInNoAccount.
  ///
  /// In en, this message translates to:
  /// **'No Firefox Account has this email.'**
  String get signInNoAccount;

  /// No description provided for @signInNoAccountHint.
  ///
  /// In en, this message translates to:
  /// **'Create one, then sign in here.'**
  String get signInNoAccountHint;

  /// No description provided for @signInWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Wrong password.'**
  String get signInWrongPassword;

  /// No description provided for @signInNoPassword.
  ///
  /// In en, this message translates to:
  /// **'This account has no password. Set one on Mozilla\'s site.'**
  String get signInNoPassword;

  /// No description provided for @signInTooManyAttempts.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Try again later.'**
  String get signInTooManyAttempts;

  /// No description provided for @signInUnblockRejected.
  ///
  /// In en, this message translates to:
  /// **'That unblock code was rejected.'**
  String get signInUnblockRejected;

  /// No description provided for @signInWrongCode.
  ///
  /// In en, this message translates to:
  /// **'That code is wrong.'**
  String get signInWrongCode;

  /// No description provided for @signInWrongTotp.
  ///
  /// In en, this message translates to:
  /// **'That authenticator code is wrong.'**
  String get signInWrongTotp;

  /// No description provided for @signInTooManyCodes.
  ///
  /// In en, this message translates to:
  /// **'Too many codes. Try again later.'**
  String get signInTooManyCodes;

  /// No description provided for @signInTimedOut.
  ///
  /// In en, this message translates to:
  /// **'The sign-in took too long. Try again.'**
  String get signInTimedOut;

  /// No description provided for @signInNetwork.
  ///
  /// In en, this message translates to:
  /// **'No connection to Mozilla. Check your network.'**
  String get signInNetwork;

  /// No description provided for @signInDns.
  ///
  /// In en, this message translates to:
  /// **'Mozilla\'s address could not be resolved.'**
  String get signInDns;

  /// No description provided for @createAccountButton.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get createAccountButton;

  /// No description provided for @setPasswordButton.
  ///
  /// In en, this message translates to:
  /// **'Set a password'**
  String get setPasswordButton;

  /// No description provided for @captchaBroken.
  ///
  /// In en, this message translates to:
  /// **'The picture could not be shown.'**
  String get captchaBroken;

  /// No description provided for @statusConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get statusConnected;

  /// No description provided for @statusConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting…'**
  String get statusConnecting;

  /// No description provided for @statusDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Not connected'**
  String get statusDisconnected;

  /// No description provided for @statusOffline.
  ///
  /// In en, this message translates to:
  /// **'No network'**
  String get statusOffline;

  /// No description provided for @connect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get connect;

  /// No description provided for @disconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get disconnect;

  /// No description provided for @countryLabel.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get countryLabel;

  /// No description provided for @automaticCountry.
  ///
  /// In en, this message translates to:
  /// **'Automatic (best)'**
  String get automaticCountry;

  /// No description provided for @chooseCountry.
  ///
  /// In en, this message translates to:
  /// **'Choose a country'**
  String get chooseCountry;

  /// No description provided for @searchCountry.
  ///
  /// In en, this message translates to:
  /// **'Search countries'**
  String get searchCountry;

  /// No description provided for @noCountries.
  ///
  /// In en, this message translates to:
  /// **'No countries found'**
  String get noCountries;

  /// No description provided for @latencyMs.
  ///
  /// In en, this message translates to:
  /// **'{ms} ms'**
  String latencyMs(int ms);

  /// No description provided for @latencyUnknown.
  ///
  /// In en, this message translates to:
  /// **'—'**
  String get latencyUnknown;

  /// No description provided for @signedInAs.
  ///
  /// In en, this message translates to:
  /// **'Signed in as {email}'**
  String signedInAs(String email);

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @signOutConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get signOutConfirmTitle;

  /// No description provided for @signOutConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'You will need to sign in again to connect.'**
  String get signOutConfirmBody;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languagePersian.
  ///
  /// In en, this message translates to:
  /// **'فارسی'**
  String get languagePersian;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @aboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About RyVPN'**
  String get aboutTitle;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String version(String version);

  /// No description provided for @license.
  ///
  /// In en, this message translates to:
  /// **'License'**
  String get license;

  /// No description provided for @licenseDetail.
  ///
  /// In en, this message translates to:
  /// **'GPL-3.0'**
  String get licenseDetail;

  /// No description provided for @disclaimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Unofficial'**
  String get disclaimerTitle;

  /// No description provided for @disclaimerBody.
  ///
  /// In en, this message translates to:
  /// **'RyVPN is an unofficial client. It is not made, owned, sponsored, or endorsed by Mozilla, and is not affiliated with Mozilla. You sign in with your own Firefox Account; Mozilla\'s terms and data limits apply.'**
  String get disclaimerBody;

  /// No description provided for @portLimitTitle.
  ///
  /// In en, this message translates to:
  /// **'Port limits'**
  String get portLimitTitle;

  /// No description provided for @portLimitBody.
  ///
  /// In en, this message translates to:
  /// **'Mozilla\'s servers carry only TCP 80, 443, 8080, and 8443, and a limited set of UDP ports. Other ports, such as email and SSH, do not go through.'**
  String get portLimitBody;

  /// No description provided for @updateAvailable.
  ///
  /// In en, this message translates to:
  /// **'Version {version} is available'**
  String updateAvailable(String version);

  /// No description provided for @updateOpen.
  ///
  /// In en, this message translates to:
  /// **'Open the release page'**
  String get updateOpen;

  /// No description provided for @updateCheck.
  ///
  /// In en, this message translates to:
  /// **'Check for updates'**
  String get updateCheck;

  /// No description provided for @updateNone.
  ///
  /// In en, this message translates to:
  /// **'You have the newest version'**
  String get updateNone;

  /// No description provided for @updateChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get updateChecking;

  /// No description provided for @updateFailed.
  ///
  /// In en, this message translates to:
  /// **'The update check failed'**
  String get updateFailed;

  /// No description provided for @coreStarting.
  ///
  /// In en, this message translates to:
  /// **'Starting…'**
  String get coreStarting;

  /// No description provided for @coreMissing.
  ///
  /// In en, this message translates to:
  /// **'The VPN engine is missing. Reinstall the app.'**
  String get coreMissing;

  /// No description provided for @coreLost.
  ///
  /// In en, this message translates to:
  /// **'The VPN engine stopped. Restart the app.'**
  String get coreLost;

  /// No description provided for @tunInstallPrompt.
  ///
  /// In en, this message translates to:
  /// **'RyVPN needs to install its tunnel service. Windows will ask for administrator permission.'**
  String get tunInstallPrompt;

  /// No description provided for @tunInstallCancelled.
  ///
  /// In en, this message translates to:
  /// **'The tunnel service was not installed, so the VPN cannot connect.'**
  String get tunInstallCancelled;

  /// No description provided for @tunInstallFailed.
  ///
  /// In en, this message translates to:
  /// **'The tunnel service could not be installed: {error}'**
  String tunInstallFailed(String error);

  /// No description provided for @tunInstallWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for Windows\' permission…'**
  String get tunInstallWaiting;

  /// No description provided for @tunMissing.
  ///
  /// In en, this message translates to:
  /// **'The tunnel service is not installed.'**
  String get tunMissing;

  /// No description provided for @tunNotRunning.
  ///
  /// In en, this message translates to:
  /// **'The tunnel service is not running. Install it again.'**
  String get tunNotRunning;

  /// No description provided for @tunOutdated.
  ///
  /// In en, this message translates to:
  /// **'The tunnel service is outdated. Install it again.'**
  String get tunOutdated;

  /// No description provided for @tunAppOutdated.
  ///
  /// In en, this message translates to:
  /// **'This version of RyVPN is too old for the tunnel service.'**
  String get tunAppOutdated;

  /// No description provided for @tunBusy.
  ///
  /// In en, this message translates to:
  /// **'The tunnel service is busy. Try again.'**
  String get tunBusy;

  /// No description provided for @tunNoDriver.
  ///
  /// In en, this message translates to:
  /// **'Windows has no TUN driver available. Restart the computer and try again.'**
  String get tunNoDriver;

  /// No description provided for @tunLost.
  ///
  /// In en, this message translates to:
  /// **'The tunnel was lost. Connect again.'**
  String get tunLost;

  /// No description provided for @tunFailed.
  ///
  /// In en, this message translates to:
  /// **'The tunnel could not start.'**
  String get tunFailed;

  /// No description provided for @vpnDenied.
  ///
  /// In en, this message translates to:
  /// **'Android did not allow the VPN.'**
  String get vpnDenied;

  /// No description provided for @connectFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not connect. Try again.'**
  String get connectFailed;

  /// No description provided for @coreUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The VPN engine is not answering. Restart the app.'**
  String get coreUnavailable;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong: {error}'**
  String errorGeneric(String error);

  /// No description provided for @connectingHint.
  ///
  /// In en, this message translates to:
  /// **'RyVPN is connecting to Mozilla\'s servers.'**
  String get connectingHint;

  /// No description provided for @connectedHint.
  ///
  /// In en, this message translates to:
  /// **'Your traffic goes through {country}.'**
  String connectedHint(String country);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fa'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fa':
      return AppLocalizationsFa();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
