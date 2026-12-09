// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get appTitle => 'RyVPN';

  @override
  String get tagline => 'یک VPN کوچک برای حساب فایرفاکس شما';

  @override
  String get madeBy => 'ساختهٔ ReutMC · github.com/ReutMC';

  @override
  String get signInIntro => 'برای اتصال، با حساب فایرفاکس خود وارد شوید.';

  @override
  String get signInBrowser => 'ورود با حساب فایرفاکس';

  @override
  String get signInHowHint =>
      'صفحه داخل خود RyVPN باز می‌شود؛ ورود با گوگل و اپل هم کار می‌کند.';

  @override
  String get browserSignInBroken => 'صفحهٔ ورود باز نشد';

  @override
  String get signInFailed => 'ورود ناموفق بود';

  @override
  String get signInTimedOut => 'ورود بیش از حد طول کشید. دوباره امتحان کنید.';

  @override
  String get signInCancelled => 'ورود لغو شد';

  @override
  String get tryAgain => 'تلاش دوباره';

  @override
  String get cancel => 'لغو';

  @override
  String get statusConnected => 'متصل';

  @override
  String get statusConnecting => 'در حال اتصال…';

  @override
  String get statusDisconnected => 'متصل نیست';

  @override
  String get statusOffline => 'شبکه‌ای نیست';

  @override
  String get connect => 'اتصال';

  @override
  String get disconnect => 'قطع اتصال';

  @override
  String get countryLabel => 'کشور';

  @override
  String get automaticCountry => 'خودکار (بهترین)';

  @override
  String get chooseCountry => 'یک کشور انتخاب کنید';

  @override
  String get searchCountry => 'جستجوی کشورها';

  @override
  String get noCountries => 'کشوری پیدا نشد';

  @override
  String latencyMs(int ms) {
    return '$ms میلی‌ثانیه';
  }

  @override
  String get latencyUnknown => '—';

  @override
  String get latencyMeasuring => 'در حال اندازه‌گیری…';

  @override
  String get signOut => 'خروج از حساب';

  @override
  String get signOutConfirmTitle => 'از حساب خارج شوید؟';

  @override
  String get signOutConfirmBody => 'برای اتصال دوباره باید وارد شوید.';

  @override
  String get settingsTitle => 'تنظیمات';

  @override
  String get theme => 'پوسته';

  @override
  String get themeSystem => 'سیستم';

  @override
  String get themeLight => 'روشن';

  @override
  String get themeDark => 'تیره';

  @override
  String get connectButton => 'دکمه اتصال';

  @override
  String get connectButtonStyle => 'سبک دکمه اتصال';

  @override
  String connectButtonStyleSubtitle(String style) {
    return '$style';
  }

  @override
  String get chooseConnectButtonStyle => 'انتخاب سبک دکمه اتصال';

  @override
  String get connectButtonPreviewOff => 'قطع';

  @override
  String get connectButtonPreviewConnecting => 'در حال اتصال…';

  @override
  String get connectButtonPreviewOn => 'متصل';

  @override
  String get language => 'زبان';

  @override
  String get languagePersian => 'فارسی';

  @override
  String get languageEnglish => 'English';

  @override
  String get about => 'درباره';

  @override
  String get aboutTitle => 'درباره RyVPN';

  @override
  String version(String version) {
    return 'نسخه $version';
  }

  @override
  String get license => 'مجوز';

  @override
  String get licenseDetail => 'GPL-3.0';

  @override
  String get disclaimerTitle => 'غیررسمی';

  @override
  String get disclaimerBody =>
      'RyVPN یک کلاینت غیررسمی است. موزیلا آن را نساخته، مالک آن نیست، از آن پشتیبانی نمی‌کند و با آن همراه نیست. شما با حساب فایرفاکس خود وارد می‌شوید؛ شرایط و محدودیت داده‌ای موزیلا اعمال می‌شود.';

  @override
  String get portLimitTitle => 'محدودیت پورت‌ها';

  @override
  String get portLimitBody =>
      'سرورهای موزیلا فقط TCP روی پورت‌های 80، 443، 8080 و 8443 و شماری محدود از پورت‌های UDP را عبور می‌دهند. سایر پورت‌ها، مثل ایمیل و SSH، عبور نمی‌کنند.';

  @override
  String updateAvailable(String version) {
    return 'نسخه $version موجود است';
  }

  @override
  String get updateOpen => 'باز کردن صفحه انتشار';

  @override
  String get updateCheck => 'بررسی به‌روزرسانی';

  @override
  String get updateNone => 'شما تازه‌ترین نسخه را دارید';

  @override
  String get updateChecking => 'در حال بررسی…';

  @override
  String get updateFailed => 'بررسی به‌روزرسانی ناموفق بود';

  @override
  String get coreStarting => 'در حال شروع…';

  @override
  String get startingCore => 'موتور VPN شروع می‌شود…';

  @override
  String get errNotAnswering =>
      'موتور VPN پاسخ نمی‌دهد. برنامه را دوباره اجرا کنید.';

  @override
  String get errRefused => 'برنامهٔ دیگری در نشانی موتور VPN پاسخ می‌دهد.';

  @override
  String errPortInUse(String port) {
    return 'پورت $port را برنامهٔ دیگری گرفته است.';
  }

  @override
  String errNoCore(String path) {
    return 'موتور VPN پیدا نشد: $path';
  }

  @override
  String errCoreExited(String detail) {
    return 'موتور VPN متوقف شد: $detail';
  }

  @override
  String get tunInstallPrompt =>
      'RyVPN باید سرویس تونل خود را نصب کند. ویندوز اجازه مدیر می‌خواهد.';

  @override
  String get tunInstallCancelled =>
      'سرویس تونل نصب نشد، پس VPN نمی‌تواند متصل شود.';

  @override
  String tunInstallFailed(String error) {
    return 'سرویس تونل نصب نشد: $error';
  }

  @override
  String get tunInstallWaiting => 'در انتظار اجازه ویندوز…';

  @override
  String get tunMissing => 'سرویس تونل نصب نشده است.';

  @override
  String get tunNotRunning => 'سرویس تونل اجرا نمی‌شود. دوباره نصبش کنید.';

  @override
  String get tunOutdated => 'سرویس تونل قدیمی است. دوباره نصبش کنید.';

  @override
  String get tunAppOutdated => 'این نسخه RyVPN برای سرویس تونل قدیمی است.';

  @override
  String get tunBusy => 'سرویس تونل مشغول است. دوباره امتحان کنید.';

  @override
  String get tunNoDriver =>
      'در ویندوز درایور TUN در دسترس نیست. رایانه را دوباره راه‌اندازی کنید.';

  @override
  String get tunLost => 'تونل از دست رفت. دوباره متصل شوید.';

  @override
  String get tunFailed => 'تونل شروع نشد.';

  @override
  String get vpnDenied => 'اندروید اجازه VPN نداد.';

  @override
  String get connectFailed => 'اتصال ممکن نشد. دوباره امتحان کنید.';

  @override
  String get coreUnavailable =>
      'موتور VPN پاسخ نمی‌دهد. برنامه را دوباره اجرا کنید.';

  @override
  String errorGeneric(String error) {
    return 'مشکلی پیش آمد: $error';
  }

  @override
  String get connectingHint => 'RyVPN در حال اتصال به سرورهای موزیلا است.';

  @override
  String connectedHint(String country) {
    return 'ترافیک شما از $country عبور می‌کند.';
  }
}
