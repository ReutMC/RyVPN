<div align="center">

<img src="app/assets/logo.svg" alt="لوگوی RyVPN" width="112">

# RyVPN

**کلاینت ساده Firefox VPN برای اندروید و ویندوز**

[دانلود آخرین نسخه](https://github.com/ReutMC/RyVPN/releases/latest) · [گزارش مشکل](https://github.com/ReutMC/RyVPN/issues)

[![آخرین انتشار](https://img.shields.io/github/v/release/ReutMC/RyVPN?display_name=tag)](https://github.com/ReutMC/RyVPN/releases/latest)
[![مجوز](https://img.shields.io/github/license/ReutMC/RyVPN)](LICENSE)

**فارسی** · [English](README.md)

</div>

RyVPN راهی ساده برای استفاده از Firefox VPN در **اندروید** و **ویندوز** فراهم می‌کند. با حساب Firefox خود وارد شوید، یک کشور انتخاب کنید و VPN را برای دستگاهتان فعال کنید.

RyVPN یک **کلاینت غیررسمی** است. موزیلا آن را نساخته، اداره نمی‌کند، از آن حمایت نمی‌کند و این پروژه ارتباط رسمی‌ای با موزیلا ندارد.

## امکانات

- **ورود از طریق مرورگر:** ورود با صفحه حساب Firefox در مرورگر داخلی RyVPN انجام می‌شود. این تنها روش ورود است و برنامه فرم جداگانه‌ای برای واردکردن ایمیل و رمز عبور ندارد.
- **تونل سراسری دستگاه:** ترافیک IPv4 و IPv6 دستگاه از تونل VPN عبور می‌کند.
- **انتخاب کشور:** حالت خودکار (بهترین) یا انتخاب یکی از کشورهای در دسترس، همراه با جستجو، پرچم و نمایش تأخیر.
- **انگلیسی و فارسی:** رابط فارسی کاملاً راست‌چین است.
- **پوسته روشن و تیره:** ظاهر برنامه را از تنظیمات تغییر دهید.
- **کنترل ساده:** وضعیت اتصال، انتخاب کشور، اتصال و قطع اتصال در یک صفحه.
- **بررسی به‌روزرسانی:** نسخه‌های جدید را از داخل برنامه بررسی و از GitHub Releases دریافت کنید.

## تصاویر برنامه

<p align="center">
  <img src="app/docs/screenshots/login.png" width="190" alt="صفحه ورود حساب Firefox">
  &nbsp;&nbsp;
  <img src="app/docs/screenshots/home-dark.png" width="190" alt="صفحه اصلی RyVPN">
  &nbsp;&nbsp;
  <img src="app/docs/screenshots/countries.png" width="190" alt="صفحه انتخاب کشور">
  &nbsp;&nbsp;
  <img src="app/docs/screenshots/settings.png" width="190" alt="تنظیمات RyVPN">
</p>

## دانلود

آخرین نسخه را از [صفحه انتشارهای GitHub](https://github.com/ReutMC/RyVPN/releases/latest) دریافت کنید.

| پلتفرم | دانلود |
| --- | --- |
| اندروید — همه دستگاه‌ها | [نسخه Universal](https://github.com/ReutMC/RyVPN/releases/latest/download/RyVPN-Android-universal.apk) |
| اندروید — بیشتر گوشی‌های جدید | [نسخه ARM64](https://github.com/ReutMC/RyVPN/releases/latest/download/RyVPN-Android-arm64-v8a.apk) |
| اندروید — گوشی‌های قدیمی ARM | [نسخه ARMv7](https://github.com/ReutMC/RyVPN/releases/latest/download/RyVPN-Android-armeabi-v7a.apk) |
| اندروید — x86_64 | [نسخه x86_64](https://github.com/ReutMC/RyVPN/releases/latest/download/RyVPN-Android-x86_64.apk) |
| ویندوز — نصب‌کننده | [Setup x64](https://github.com/ReutMC/RyVPN/releases/latest/download/RyVPN-Windows-Setup-x64.exe) |
| ویندوز — قابل‌حمل | [Portable x64](https://github.com/ReutMC/RyVPN/releases/latest/download/RyVPN-Windows-Portable-x64.exe) |

**کدام نسخه اندروید را انتخاب کنم؟** نسخه Universal روی همه دستگاه‌های پشتیبانی‌شده نصب می‌شود. نسخه ARM64 برای بیشتر گوشی‌های جدید پیشنهاد می‌شود، ARMv7 برای دستگاه‌های قدیمی ۳۲ بیتی و x86_64 بیشتر برای شبیه‌سازها و تبلت‌های سازگار است.

**کدام نسخه ویندوز را انتخاب کنم؟** نسخه Setup مثل برنامه‌های معمولی نصب می‌شود. نسخه Portable بدون نصب معمول اجرا می‌شود و اطلاعات برنامه را در مسیر %LOCALAPPDATA%\RyVPN نگه می‌دارد.

فایل SHA256SUMS.txt در کنار فایل‌های هر انتشار، هش بررسی صحت دانلودها را دارد.

## شروع سریع

1. RyVPN را نصب و اجرا کنید.
2. گزینه **Sign in with browser** را انتخاب کنید تا صفحه حساب Firefox داخل برنامه باز شود.
3. ورود را در صفحه موزیلا کامل کنید و مراحل تأیید احتمالی را انجام دهید.
4. حالت **Automatic** را انتخاب کنید یا یک کشور را مشخص کنید.
5. دکمه **Connect** را بزنید. اندروید در اولین اتصال اجازه VPN می‌خواهد؛ ویندوز ممکن است برای نصب سرویس تونل اجازه مدیر سیستم بخواهد.
6. برای پایان اتصال، **Disconnect** را بزنید.

RyVPN ورود مستقیم با فرم نام کاربری و رمز عبور ندارد. تمام مراحل احراز هویت در صفحه حساب Firefox که داخل مرورگر برنامه نمایش داده می‌شود انجام می‌گیرد.

## محدودیت‌های شبکه

عبور ترافیک به سرویس VPN وابسته است. این سرویس در حال حاضر فقط از تعدادی پورت پشتیبانی می‌کند:

- **TCP:** پورت‌های 80، 443، 8080 و 8443
- **UDP:** پورت‌های 80، 443، 3478، 8080، 8443 و بازه 49152 تا 65534

اتصال‌هایی که از پورت‌های دیگر استفاده می‌کنند ممکن است از تونل عبور نکنند. حساب Firefox شما نیز باید دسترسی Firefox VPN داشته باشد و محدودیت‌های حساب و دسترس‌پذیری سرویس اعمال می‌شود.

## ساخت از سورس

به Flutter (نسخه stable)، نسخه Go مشخص‌شده در core/go.mod، Android SDK و NDK موردنیاز، JDK 17 و gomobile نیاز دارید.

ساخت کتابخانه هسته اندروید:

    cd core
    gomobile bind -target=android -androidapi 24 -trimpath -o ../app/android/app/libs/core.aar ./mobile

ساخت برنامه اندروید:

    cd app
    flutter pub get
    flutter build apk --release

برای ویندوز، برنامه Flutter و اجزای تونل Go را روی سیستم ویندوزی بسازید. فرایند کامل ساخت نسخه انتشار، بسته‌بندی، امضا و انتشار در گردش‌کار .github/workflows/release.yml تعریف شده است.

## مجوز

RyVPN تحت **GNU General Public License نسخه ۳** منتشر می‌شود. فایل LICENSE را ببینید.

## سلب مسئولیت

Firefox و Mozilla علائم تجاری مالک مربوطه هستند. RyVPN یک کلاینت غیررسمی است و وابستگی یا تأیید رسمی از سوی موزیلا ندارد. دسترسی به Firefox VPN، دسترس‌پذیری سرویس، شرایط استفاده و محدودیت‌های حساب توسط ارائه‌دهنده سرویس تعیین می‌شوند.
