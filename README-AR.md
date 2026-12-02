# NOVA OS — Cyber Edition (Live USB)

هذه حزمة بناء أولية لنظام NOVA OS مبني على Debian Live مع سطح مكتب XFCE.

## الحالة
- المشروع يحتوي على ملفات إعداد البناء، وليس ملف ISO جاهزاً.
- لا يتم تفعيل التخزين الدائم (Persistence): تغييرات جلسة Live تُفقد بعد إيقاف التشغيل.
- التطبيقات الاجتماعية مضافة كاختصارات ويب.
- Tor Browser Launcher موجود؛ تنزيل المتصفح الفعلي يتم عند أول تشغيل مع اتصال إنترنت.
- Proton VPN موفّر كرابط إلى التعليمات الرسمية، ولا يتضمن التطبيق أو مفاتيح VPN.

## البناء عبر GitHub Actions
1. افتح تبويب **Actions** في المستودع.
2. اختر **Build NOVA OS ISO**.
3. اضغط **Run workflow**.
4. بعد نجاح العملية، افتح تفاصيل التشغيل ونزّل Artifact باسم `NOVA-OS-Live-ISO`.

قد يفشل البناء إذا تغيرت حزم Debian أو المرايا؛ عندها راجع سجل Actions. نجاح البناء لا يغني عن اختبار الإقلاع داخل آلة افتراضية أو جهاز احتياطي.

## البناء محلياً
على Debian أو Ubuntu بنظام 64-bit، مع اتصال إنترنت ومساحة حرة لا تقل عن 20 GB:

```bash
sudo apt update
sudo apt install -y live-build debootstrap xorriso squashfs-tools
sudo lb clean --purge
sudo lb config --distribution bookworm --architectures amd64 --binary-images iso-hybrid --archive-areas "main contrib non-free non-free-firmware"
sudo lb build
```

## الإقلاع من USB
استخدم Rufus على Windows لكتابة ملف ISO على الفلاشة. **عملية الكتابة تمسح محتويات الفلاشة بالكامل.** اختر نمط Live فقط ولا تنشئ Persistence.

## التطبيقات
Google وGemini وTelegram Web وWhatsApp Web وTikTok وFacebook اختصارات تفتح المواقع في Firefox ESR. قد تتطلب الخدمات حساباً واتصالاً بالإنترنت، وقد تختلف خصائصها عن تطبيقات الهاتف.
Proton VPN: اتبع التعليمات الرسمية: https://protonvpn.com/support/linux-vpn-tool/
Tor Browser: شغّل Tor Browser Launcher لتنزيل المتصفح من مصدره الرسمي.

## أدوات الأمن السيبراني الدفاعية
Nmap وWireshark وOWASP ZAP (قد يضاف لاحقاً عند ضبط الحزمة) وGParted وLynis وClamAV وأدوات الشبكات. استخدم أدوات الفحص على أجهزتك أو الشبكات التي تملك تصريحاً باختبارها فقط.

## التوافق
الإعداد المستهدف x86_64/AMD64. التوافق الفعلي يعتمد على طراز المعالج وكرت الشبكة والرسوميات وUEFI/Legacy BIOS. حاسوب RAM 4 GB قد يعمل ببطء؛ وفلاشة 8 GB قد تكون ضيقة بعد إضافة التطبيقات.
