<div align="center">

**فارسی** &nbsp;·&nbsp; [English](README.md)

</div>

<h1 align="center">RyVPN</h1>

<p align="center"><b>غیررسمی.</b> RyVPN یک پروژه مستقل است. موزیلا آن را نساخته، مالک آن نیست، از آن پشتیبانی نمی‌کند و با آن هیچ ارتباطی ندارد. <a href="#هشدار">هشدار</a> را بخوانید.</p>

RyVPN یک کلاینت بسیار کوچک برای Firefox VPN موزیلا است، برای **اندروید** و **ویندوز**. با حساب فایرفاکس خود وارد می‌شوید، یک کشور انتخاب می‌کنید و «اتصال» را می‌زنید؛ پس از آن تمام ترافیک دستگاه از تونل VPN عبور می‌کند.

این برنامه را [ReutMC](https://github.com/ReutMC) ساخته است و بر پایه کلاینت متن‌باز [Arman VPN](https://github.com/armanlife/arman-vpn-client) است، با هسته Go و رابط Flutter آن، و فقط چیزهایی را نگه می‌دارد که این برنامه لازم دارد: ورود، انتخاب کشور، تونل کامل، پوسته، زبان و بررسی به‌روزرسانی در انتشارهای همین مخزن.

## هشدار

- RyVPN **غیررسمی** است. موزیلا آن را نساخته، مالک آن نیست، از آن پشتیبانی نمی‌کند و در توسعه یا پشتیبانی آن نقشی ندارد. پرسش‌ها و مشکلات را در [همین مخزن](https://github.com/ReutMC/RyVPN/issues) مطرح کنید، نه نزد موزیلا.
- شما با **حساب فایرفاکس خودتان** وارد می‌شوید. شرایط، محدودیت داده و دسترس‌پذیری موزیلا برای آن حساب اعمال می‌شود. گذرواژه و توکن‌های ورود روی دستگاه شما می‌مانند.
- RyVPN **هیچ گزارش تحلیلی و تله‌متری ندارد**. فقط با نشانی‌های خود موزیلا و برای بررسی نسخه جدید با GitHub صحبت می‌کند.

## امکانات

- **یک صفحه.** وضعیت، کشور، دکمه اتصال و یک زمان‌سنج. هیچ چیز دیگر.
- **ورود با حساب فایرفاکس.** صفحهٔ ورود داخل خود برنامه باز می‌شود، همان‌طور که موزیلا آن را ساخته است: گذرواژهٔ حساب فایرفاکس، ورود با گوگل یا اپل، تأیید ایمیل و کپچا همه در همان صفحه انجام می‌شوند و RyVPN فقط نشست ورود را می‌خواند — گذرواژه هرگز به دست برنامه نمی‌رسد. تا وقتی وارد نشده‌اید، اتصال در دسترس نیست.
- **تونل کامل.** در اندروید، VPN همه ترافیک IPv4 و IPv6 را می‌برد. در ویندوز یک آداپتور Wintun با مسیرهای خودکار همه‌چیز را حمل می‌کند. DNS داخل تونل و با DNS-over-HTTPS پاسخ داده می‌شود.
- **انتخاب کشور.** «خودکار (بهترین)» یا کشوری از فهرست سرورهای موزیلا، با پرچم و تأخیر آن، و یک فیلد جستجو.
- **دو زبان، دو پوسته.** انگلیسی و فارسی (کاملاً راست‌به‌چپ)، با پوسته روشن و تیره.
- **بدون تونل جدا.** همه برنامه‌ها از VPN عبور می‌کنند؛ هیچ قاعده‌ای برای هر برنامه وجود ندارد که اشتباه شود.

## تصاویر

<p align="center">
<img src="docs/screenshots/login.png" width="260" alt="ورود با حساب فایرفاکس">
&nbsp;
<img src="docs/screenshots/home-dark.png" width="260" alt="صفحه اصلی">
&nbsp;
<img src="docs/screenshots/countries.png" width="260" alt="انتخاب کشور">
&nbsp;
<img src="docs/screenshots/settings.png" width="260" alt="تنظیمات">
</p>

## دانلود

| سیستم | فایل |
| --- | --- |
| اندروید، همه گوشی‌ها | [RyVPN-Android-universal.apk](https://github.com/ReutMC/RyVPN/releases/latest/download/RyVPN-Android-universal.apk) |
| اندروید، بیشتر گوشی‌ها (ARM64) | [RyVPN-Android-arm64-v8a.apk](https://github.com/ReutMC/RyVPN/releases/latest/download/RyVPN-Android-arm64-v8a.apk) |
| اندروید، گوشی‌های قدیمی‌تر (ARMv7) | [RyVPN-Android-armeabi-v7a.apk](https://github.com/ReutMC/RyVPN/releases/latest/download/RyVPN-Android-armeabi-v7a.apk) |
| اندروید، x86_64 | [RyVPN-Android-x86_64.apk](https://github.com/ReutMC/RyVPN/releases/latest/download/RyVPN-Android-x86_64.apk) |
| نصب‌کننده ویندوز (x64) | [RyVPN-Windows-Setup-x64.exe](https://github.com/ReutMC/RyVPN/releases/latest/download/RyVPN-Windows-Setup-x64.exe) |
| ویندوز بدون نصب (x64) | [RyVPN-Windows-Portable-x64.exe](https://github.com/ReutMC/RyVPN/releases/latest/download/RyVPN-Windows-Portable-x64.exe) |

تازه‌ترین نسخه در [صفحه انتشارها](https://github.com/ReutMC/RyVPN/releases/latest) است؛ فایل `SHA256SUMS.txt` همان نسخه کد تأیید هر فایل را دارد.

**کدام فایل را دانلود کنم؟**

- **اندروید:** اگر مطمئن نیستید، **Universal** را بگیرید؛ روی هر گوشی نصب می‌شود. **ARM64** برای بیشتر گوشی‌های امروزی است و کوچک‌تر است. **ARMv7** برای گوشی‌های قدیمی‌تر است. **x86_64** برای شبیه‌سازها و چند تعدادی تبلت.
- **ویندوز:** **Setup** یک نصب‌کننده معمولی است. **Portable** یک فایل اجرایی تنهاست که نصب نمی‌خواهد: خودش را در `%LOCALAPPDATA%\RyVPN` باز می‌کند و از آنجا اجرا می‌شود؛ حساب و تنظیمات شما با عوض شدن نسخه هم سر جایشان می‌مانند.

## روش استفاده

1. RyVPN را باز کنید و با حساب فایرفاکس خود وارد شوید.
2. روی نشان کشور بزنید و «خودکار» را نگه دارید یا یک کشور انتخاب کنید.
3. **اتصال** را بزنید. اندروید بار اول اجازه راه‌اندازی VPN را می‌خواهد؛ ویندوز یک بار اجازه مدیر می‌خواهد تا سرویس تونل خود را نصب کند.
4. برای قطع اتصال دوباره روی دکمه بزنید. شبکه و تنظیمات DNS معمولی شما برمی‌گردند.

برای اطمینان از کارکرد، هنگام اتصال یک سایت نمایش IP را باز کنید: باید کشور انتخابی شما را نشان دهد. آزمون نشت DNS باید فقط حل‌کننده‌های موزیلا را نشان دهد.

## محدودیت‌های شناخته‌شده

سرورهای موزیلا فقط شماری محدود از پورت‌ها را عبور می‌دهند:

- **TCP:** پورت‌های 80، 443، 8080 و 8443. سایر پورت‌ها، مثل ایمیل (25، 465، 587، 993) و SSH (22)، رد می‌شوند. Git روی SSH به GitHub استثناست و خودش از پورت 443 می‌رود.
- **UDP:** پورت‌های 80، 443، 3478، 8080، 8443 و 49152 تا 65534. تماس‌ها و بازی‌های روی سایر پورت‌ها عبور نمی‌کنند.

همچنین:

- RyVPN به یک حساب فایرفاکس با دسترسی VPN نیاز دارد؛ محدودیت داده موزیلا برای آن حساب اعمال می‌شود.
- تونل فقط به‌اندازه سرویس موزیلا قابل اعتماد است؛ RyVPN سرور خودش ندارد.

## ساخت از منبع

به Flutter (نسخه stable)، Go (نسخه‌ای که در [`core/go.mod`](core/go.mod) آمده)، SDK اندروید با NDK نام‌برده در [`app/android/app/build.gradle.kts`](app/android/app/build.gradle.kts)، JDK 17 و `gomobile` نیاز دارید.

```sh
# هسته Go، به‌صورت کتابخانه اندروید.
cd core
gomobile bind -target=android -androidapi 24 -trimpath \
  -o ../app/android/app/libs/core.aar ./mobile

# برنامه اندروید.
cd ../app
flutter pub get
flutter build apk --release

# برنامه ویندوز (روی ویندوز)، هسته آن و نصب‌کننده.
flutter build windows --release
cd ../core
go generate ./cmd/ryvpn-core ./cmd/ryvpn-tun
mkdir -p ../app/build/windows/x64/runner/Release/core
go build -trimpath -o ../app/build/windows/x64/runner/Release/core/ryvpn-core.exe ./cmd/ryvpn-core
go build -trimpath -o ../app/build/windows/x64/runner/Release/core/ryvpn-tun.exe ./cmd/ryvpn-tun

# فایل اجرایی تنها و بدون نصب، از همان پوشهٔ برنامه.
cd ..
powershell Compress-Archive -Path app/build/windows/x64/runner/Release/* -DestinationPath app.zip
cp app.zip core/cmd/ryvpn-portable/app.zip
cd core
go generate ./cmd/ryvpn-portable
go build -trimpath -ldflags "-X main.version=1.0.0" -o ../RyVPN-Portable.exe ./cmd/ryvpn-portable
```

گردش‌کار انتشار در [`.github/workflows/release.yml`](.github/workflows/release.yml) همه این کارها را انجام می‌دهد، APKها را امضا می‌کند و آن‌ها را منتشر می‌کند.

## مجوز

RyVPN نرم‌افزار آزاد تحت **GNU General Public License، نسخه ۳** است. [LICENSE](LICENSE) را ببینید.

## سپاس

RyVPN را [ReutMC](https://github.com/ReutMC) ساخته است. RyVPN انشعابی از [Arman VPN](https://github.com/armanlife/arman-vpn-client) ساخته توسعه‌دهنده خودش است؛ برای هسته، تونل و فرایند ورود سپاسگزاریم. این برنامه بر کار این پروژه‌های متن‌باز بنا شده است:

- [Flutter](https://flutter.dev)
- [Go](https://go.dev)
- [quic-go](https://github.com/quic-go/quic-go)
- [uTLS](https://github.com/refraction-networking/utls)
- [sing-tun](https://github.com/SagerNet/sing-tun)
- [gVisor](https://gvisor.dev)
- [Wintun](https://www.wintun.net)
- [hev-socks5-tunnel](https://github.com/heiher/hev-socks5-tunnel)
- [flag-icons](https://github.com/lipis/flag-icons)
- [Vazirmatn](https://github.com/rastikerdar/vazirmatn) و [Inter](https://github.com/rsms/inter)، تحت مجوز SIL Open Font License

موزیلا و Fastly سرویسی را فراهم می‌کنند که RyVPN به آن متصل می‌شود؛ هیچ‌کدام در این پروژه نقشی ندارند.

RyVPN نام‌های «Firefox» و «Mozilla» را فقط برای توصیف چیزی که به آن متصل می‌شود به کار می‌برد. هیچ لوگو یا اثر هنری موزیلا یا فایرفاکس را همراه ندارد.
