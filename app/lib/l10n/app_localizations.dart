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

  /// No description provided for @madeBy.
  ///
  /// In en, this message translates to:
  /// **'Made by ReutMC · github.com/ReutMC'**
  String get madeBy;

  /// No description provided for @signInIntro.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your Firefox Account to connect.'**
  String get signInIntro;

  /// No description provided for @signInBrowser.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Firefox Account'**
  String get signInBrowser;

  /// No description provided for @signInHowHint.
  ///
  /// In en, this message translates to:
  /// **'The page opens inside RyVPN. Google and Apple sign-in work too.'**
  String get signInHowHint;

  /// No description provided for @browserSignInBroken.
  ///
  /// In en, this message translates to:
  /// **'The sign-in page could not open'**
  String get browserSignInBroken;

  /// No description provided for @signInFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign-in failed'**
  String get signInFailed;

  /// No description provided for @signInTimedOut.
  ///
  /// In en, this message translates to:
  /// **'The sign-in took too long. Try again.'**
  String get signInTimedOut;

  /// No description provided for @signInCancelled.
  ///
  /// In en, this message translates to:
  /// **'Sign-in cancelled'**
  String get signInCancelled;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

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

  /// No description provided for @latencyMeasuring.
  ///
  /// In en, this message translates to:
  /// **'Measuring…'**
  String get latencyMeasuring;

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

  /// No description provided for @connectButton.
  ///
  /// In en, this message translates to:
  /// **'Connect button'**
  String get connectButton;

  /// No description provided for @connectButtonStyle.
  ///
  /// In en, this message translates to:
  /// **'Connect Button Style'**
  String get connectButtonStyle;

  /// No description provided for @connectButtonStyleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{style}'**
  String connectButtonStyleSubtitle(String style);

  /// No description provided for @chooseConnectButtonStyle.
  ///
  /// In en, this message translates to:
  /// **'Choose Connect Button Style'**
  String get chooseConnectButtonStyle;

  /// No description provided for @connectButtonPreviewOff.
  ///
  /// In en, this message translates to:
  /// **'Disconnected'**
  String get connectButtonPreviewOff;

  /// No description provided for @connectButtonPreviewConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting…'**
  String get connectButtonPreviewConnecting;

  /// No description provided for @connectButtonPreviewOn.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get connectButtonPreviewOn;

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

  /// No description provided for @startingCore.
  ///
  /// In en, this message translates to:
  /// **'The VPN engine is starting…'**
  String get startingCore;

  /// No description provided for @errNotAnswering.
  ///
  /// In en, this message translates to:
  /// **'The VPN engine is not answering. Restart the app.'**
  String get errNotAnswering;

  /// No description provided for @errRefused.
  ///
  /// In en, this message translates to:
  /// **'Another program is answering at the VPN engine\'s address.'**
  String get errRefused;

  /// No description provided for @errPortInUse.
  ///
  /// In en, this message translates to:
  /// **'The port {port} is taken by another program.'**
  String errPortInUse(String port);

  /// No description provided for @errNoCore.
  ///
  /// In en, this message translates to:
  /// **'The VPN engine is missing: {path}'**
  String errNoCore(String path);

  /// No description provided for @errCoreExited.
  ///
  /// In en, this message translates to:
  /// **'The VPN engine stopped: {detail}'**
  String errCoreExited(String detail);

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
