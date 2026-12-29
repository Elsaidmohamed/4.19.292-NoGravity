# 4.19.292-NoGravity

كيرنل Xiaomi Mi 10T (Apollo) على Android 12 / MIUI 14.

## الحالة

- **الإصدار:** `4.19.292-NoGravityKernel-v1.5.0`
- **الجهاز:** Xiaomi Mi 10T / Apollo / M2007J3SY
- **النتيجة:** أقلع على الجهاز ومافيهوش مشاكل.
- **الروت:** SukiSU Nova Built-in فقط.
- **Compiler:** Clang 14.
- **IKCONFIG:** مبني من `build-input/apollo_stock_boot.config` من مستودع المستخدم، مع إبقاء `CONFIG_IKCONFIG` و`CONFIG_IKCONFIG_PROC` مفعّلين.

مصدر SukiSU Nova مضمّن داخل `drivers/kernelsu`، وليس symlink أو اعتمادًا على مستودع خارجي.

## ما لم يتم تضمينه

- لا يوجد `Image.kpm`.
- لا توجد أوامر أو runtime hooks لـKPM؛ KPM غير تشغيلي على Linux 4.19.
- لا توجد SUSFS hooks.
- لم يتم تغيير governor أو CPU/GPU أو thermal أو battery.
- إعدادات NoGravity الأصلية للأداء والطاقة محفوظة.

## البناء التزايدي

شغّل:

```sh
./scripts/build-nogravity-incremental.sh
```

السكربت يستخدم حالة البناء الموجودة في `out/` إذا تم فك Release asset الخاص بها، ويستخدم Clang 14 الموجود في `toolchain/clang-14` عند توفره. يتم تمرير `CROSS_COMPILE` و`CROSS_COMPILE_COMPAT` لبناء ARM64 وVDSO 32-bit.

ملفات البناء والـZIP الناجح موجودة في Releases الخاصة بالمشروع، حتى تظل الملفات الكبيرة مرتبطة بالمشروع بدون الحاجة إلى مصدر خارجي.

## التحقق

تم التحقق من:

- `unzip -t` و`gzip -t`.
- التطابق الحرفي بين IKCONFIG داخل Image و`build-input/apollo_stock_boot.config`.
- وجود SukiSU Nova داخل الكيرنل.
- عدم وجود `Image.kpm` أو SUSFS.
