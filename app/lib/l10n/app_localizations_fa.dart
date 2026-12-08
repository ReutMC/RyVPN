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
  String get signInIntro => 'برای اتصال، با حساب فایرفاکس خود وارد شوید.';

  @override
  String get email => 'ایمیل';

  @override
  String get password => 'گذرواژه';

  @override
  String get showPassword => 'نمایش گذرواژه';

  @override
  String get hidePassword => 'پنهان کردن گذرواژه';

  @override
  String get emailInvalid => 'یک نشانی ایمیل معتبر وارد کنید';

  @override
  String get passwordEmpty => 'گذرواژه خود را وارد کنید';

  @override
  String get signIn => 'ورود';

  @override
  String get signingIn => 'در حال ورود…';

  @override
  String get cancel => 'لغو';

  @override
  String get close => 'بستن';

  @override
  String get tryAgain => 'تلاش دوباره';

  @override
  String get done => 'انجام شد';

  @override
  String get continueLabel => 'ادامه';

  @override
  String get codeLabel => 'کد';

  @override
  String get captchaLabel => 'متن داخل تصویر';

  @override
  String stepEmailCode(String email) {
    return 'یک کد به $email ایمیل شد. آن را وارد کنید.';
  }

  @override
  String get stepTotp => 'کد برنامه احراز هویت خود را وارد کنید.';

  @override
  String stepUnblockCode(String email) {
    return 'موزیلا به یک کد رفع انسداد برای $email نیاز دارد. ایمیل خود را بررسی کنید.';
  }

  @override
  String get stepCaptcha =>
      'برای اینکه ثابت کنید ربات نیستید، متن داخل تصویر را وارد کنید.';

  @override
  String stepEmailLink(String email) {
    return 'پیوندی را که موزیلا به $email ایمیل کرده در همین مرورگر باز کنید.';
  }

  @override
  String get signInFailed => 'ورود ناموفق بود';

  @override
  String get signInCancelled => 'ورود لغو شد';

  @override
  String get accountReady => 'حساب آماده است';

  @override
  String get accountReadyHint => 'اکنون می‌توانید متصل شوید.';

  @override
  String get signInNoAccount => 'هیچ حساب فایرفاکسی با این ایمیل وجود ندارد.';

  @override
  String get signInNoAccountHint => 'یک حساب بسازید و سپس اینجا وارد شوید.';

  @override
  String get signInWrongPassword => 'گذرواژه نادرست است.';

  @override
  String get signInNoPassword =>
      'این حساب گذرواژه ندارد. در سایت موزیلا یکی تنظیم کنید.';

  @override
  String get signInTooManyAttempts =>
      'تلاش‌های زیادی انجام شد. بعداً دوباره امتحان کنید.';

  @override
  String get signInUnblockRejected => 'آن کد رفع انسداد پذیرفته نشد.';

  @override
  String get signInWrongCode => 'آن کد نادرست است.';

  @override
  String get signInWrongTotp => 'آن کد احراز هویت نادرست است.';

  @override
  String get signInTooManyCodes => 'کدهای زیاد. بعداً دوباره امتحان کنید.';

  @override
  String get signInTimedOut => 'ورود بیش از حد طول کشید. دوباره امتحان کنید.';

  @override
  String get signInNetwork => 'اتصالی به موزیلا نیست. شبکه خود را بررسی کنید.';

  @override
  String get signInDns => 'نشانی موزیلا پیدا نشد.';

  @override
  String get createAccountButton => 'ساخت حساب';

  @override
  String get setPasswordButton => 'تنظیم گذرواژه';

  @override
  String get captchaBroken => 'تصویر نمایش داده نشد.';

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
  String signedInAs(String email) {
    return 'واردشده به‌عنوان $email';
  }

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
  String get coreMissing => 'موتور VPN پیدا نشد. برنامه را دوباره نصب کنید.';

  @override
  String get coreLost => 'موتور VPN متوقف شد. برنامه را دوباره اجرا کنید.';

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
