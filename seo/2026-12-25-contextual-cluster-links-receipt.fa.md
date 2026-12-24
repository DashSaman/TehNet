# 2026-12-25 — تقویت مسیرهای ورودی دو مقالهٔ خدمات‌محور TehNet
**PASS_STORED_AND_FRESH_PUBLIC / BARE_CACHE_PARTIAL**. فقط پنج پست منتشرشده، هر کدام یک بلوک پاراگراف Gutenberg با لینک مرتبط؛ عنوان، excerpt، slug، status، تصویر شاخص و تمام متن قبلی حفظ شد. هیچ کد، پوسته، افزونه، تنظیم سراسری، خرید یا quota bypass انجام نشد. مالک در ادامهٔ مأموریت رشد تقاضای اجرای مرحلهٔ بعدی کرد. پنج مقاله متناسب انتخاب شدند تا کشف محتوا و حرکت خواننده از مسئله عمومی به پروژهٔ تجاری دقیق‌تر ممکن شود. هدف نتیجهٔ قابل سنجش است، نه ضمانت رتبه.

## قبل و بعد
[نسخهٔ دقیق قبل/بعد و patchهای قابل بازگشت](2026-12-25-contextual-cluster-links-before-after.json) commit `58b3b74bd73bcfe15dc63382823babd91d66fa82`؛ read-back شواهد قبل و نسخهٔ مورد انتظار برای هر پنج برابر بود. در WPWriter ابزار «patch_post_content» جایگزینی یک رخداد از پاراگراف دقیق قبل با همان پاراگراف + یک پاراگراف تازه را تأیید کرد؛ بلافاصله get_post_content بازخوانی شد. برای برگشت در صورت نیاز همین replacement معکوس با read-back exact، دوباره فقط همان پست.

| source | destination | stored | fresh HTTP | bare cache |
|---|---|---|---|---|
| [396 — بازدید پیش از قرارداد](https://tehnet.ir/network-site-survey-deliverables/) | [897 — وای‌فای انبار](https://tehnet.ir/warehouse-wifi-barcode-scanner-site-survey/) | exact | HTTP200 لینک ۱ | لینک ۱ |
| [344 — RSSI و SNR](https://tehnet.ir/wifi-rssi-snr-channel-congestion/) | 897 | exact | HTTP200 لینک ۱ | لینک هنوز ۰ |
| [365 — خطاهای پورت](https://tehnet.ir/switch-crc-discard-link-flap/) | [900 — تعویض سوئیچ](https://tehnet.ir/network-switch-replacement-cutover-checklist/) | exact | HTTP200 لینک ۱ | لینک ۱ |
| [316 — VLAN مدیریت](https://tehnet.ir/switch-management-vlan-cutover/) | 900 | exact | HTTP200 لینک ۱ | لینک ۱ |
| [362 — برچسب‌گذاری پورت‌ها](https://tehnet.ir/patch-panel-switch-port-labeling/) | 900 | exact | HTTP200 لینک ۱ | لینک هنوز ۰ |

تمام ۷ URL اولیه و نهایی HTTP200، canonical خود، بدون noindex/nofollow/X-Robots-Tag. ۵ صفحهٔ مبدا با یک H1 در DOM؛ تعداد لینک مقصد در body fresh REST و HTML دقیقاً یک و بدون rel=nofollow. WPWriter readback برای ۵/۵ برابر است؛ ۳/۵ نسخهٔ bare عمومی و REST عادی لینک را نشان می‌دهد، ۲/۵ (344/362) هنوز بدون لینک تازه، درحالی‌که URL تازهٔ query هم REST و هم HTML لینک درست را نشان می‌دهد. کش عادی باید در چرخهٔ بعدی دوباره کنترل شود؛ purge سراسری انجام نشد. نقشهٔ صحیح `https://tehnet.ir/wp-sitemap-posts-post-1.xml` در نسخهٔ عادی و تازه HTTP200، 113 URL و تمام هفت مسیر هرکدام دقیقاً یک مرتبه؛ probe قدیمی /post-sitemap.xml در TehNet 404 بود و URL صحیح از رسید قبلی مشخص شد. تصویر شاخص هر پنج مطابق baseline. مرورگر بصری/موبایل و actual Google indexing/ranking/traffic در این مرحله تأیید نشده. قدم بعد: recheck کش دو URL قدیمی، بررسی GSC و نمونهٔ تبدیل بعد از رسیدن داده؛ بدون تکرار همین patch.

## WPWriter QA (without unrelated tool notices)
```json
[
  {
    "id": 396,
    "exactBody": true,
    "sameTitle": true,
    "sameExcerpt": true,
    "publish": true,
    "write": "Content patched successfully.\n- **Post**: از بازدید شبکه پیش از قرارداد چه گزارشی بخواهیم؟ (ID: 396)\n- **Replacements**: 1 occurrence(s) replaced\n- **Word count (saved)**: 200 → 236"
  },
  {
    "id": 344,
    "exactBody": true,
    "sameTitle": true,
    "sameExcerpt": true,
    "publish": true,
    "write": "Content patched successfully.\n- **Post**: پوشش Wi-Fi خوب است اما سرعت پایین است. فرق RSSI، SNR و ازدحام کانال (ID: 344)\n- **Replacements**: 1 occurrence(s) replaced\n- **Word count (saved)**: 150 → 189"
  },
  {
    "id": 365,
    "exactBody": true,
    "sameTitle": true,
    "sameExcerpt": true,
    "publish": true,
    "write": "Content patched successfully.\n- **Post**: چطور از خطاهای پورت سوئیچ به دلیل قطع و کندی برسیم؟ (ID: 365)\n- **Replacements**: 1 occurrence(s) replaced\n- **Word count (saved)**: 193 → 235"
  },
  {
    "id": 316,
    "exactBody": true,
    "sameTitle": true,
    "sameExcerpt": true,
    "publish": true,
    "write": "Content patched successfully.\n- **Post**: چطور دسترسی مدیریت سوئیچ را به VLAN دیگری ببریم؟ (ID: 316)\n- **Replacements**: 1 occurrence(s) replaced\n- **Word count (saved)**: 166 → 212"
  },
  {
    "id": 362,
    "exactBody": true,
    "sameTitle": true,
    "sameExcerpt": true,
    "publish": true,
    "write": "Content patched successfully.\n- **Post**: برچسب‌گذاری پچ‌پنل و پورت‌های سوئیچ با نمونهٔ جدول تحویل (ID: 362)\n- **Replacements**: 1 occurrence(s) replaced\n- **Word count (saved)**: 139 → 177"
  }
]
```
## Public QA
```text
[Reading 6 new lines (total: 6 lines)]

{"id": 396, "url": "https://tehnet.ir/network-site-survey-deliverables/", "featured": 546, "rest_status": "publish", "rest_target_links": [""], "title": "از بازدید شبکه پیش از قرارداد چه گزارشی بخواهیم؟", "checks": [{"mode": "bare", "http": 200, "canonical": "https://tehnet.ir/network-site-survey-deliverables/", "robots": "max-image-preview:large", "xrobots": null, "h1_count": 1, "target_links": [""], "cached": null, "age": null, "cf_cache": null}, {"mode": "fresh", "http": 200, "canonical": "https://tehnet.ir/network-site-survey-deliverables/", "robots": "max-image-preview:large", "xrobots": null, "h1_count": 1, "target_links": [""], "cached": null, "age": null, "cf_cache": null}]}
{"id": 344, "url": "https://tehnet.ir/wifi-rssi-snr-channel-congestion/", "featured": 565, "rest_status": "publish", "rest_target_links": [], "title": "پوشش Wi-Fi خوب است اما سرعت پایین است. فرق RSSI، SNR و ازدحام کانال", "checks": [{"mode": "bare", "http": 200, "canonical": "https://tehnet.ir/wifi-rssi-snr-channel-congestion/", "robots": "max-image-preview:large", "xrobots": null, "h1_count": 1, "target_links": [], "cached": null, "age": null, "cf_cache": null}, {"mode": "fresh", "http": 200, "canonical": "https://tehnet.ir/wifi-rssi-snr-channel-congestion/", "robots": "max-image-preview:large", "xrobots": null, "h1_count": 1, "target_links": [""], "cached": null, "age": null, "cf_cache": null}]}
{"id": 365, "url": "https://tehnet.ir/switch-crc-discard-link-flap/", "featured": 539, "rest_status": "publish", "rest_target_links": [""], "title": "چطور از خطاهای پورت سوئیچ به دلیل قطع و کندی برسیم؟", "checks": [{"mode": "bare", "http": 200, "canonical": "https://tehnet.ir/switch-crc-discard-link-flap/", "robots": "max-image-preview:large", "xrobots": null, "h1_count": 1, "target_links": [""], "cached": null, "age": null, "cf_cache": null}, {"mode": "fresh", "http": 200, "canonical": "https://tehnet.ir/switch-crc-discard-link-flap/", "robots": "max-image-preview:large", "xrobots": null, "h1_count": 1, "target_links": [""], "cached": null, "age": null, "cf_cache": null}]}
{"id": 316, "url": "https://tehnet.ir/switch-management-vlan-cutover/", "featured": 589, "rest_status": "publish", "rest_target_links": [""], "title": "چطور دسترسی مدیریت سوئیچ را به VLAN دیگری ببریم؟", "checks": [{"mode": "bare", "http": 200, "canonical": "https://tehnet.ir/switch-management-vlan-cutover/", "robots": "max-image-preview:large", "xrobots": null, "h1_count": 1, "target_links": [""], "cached": null, "age": null, "cf_cache": null}, {"mode": "fresh", "http": 200, "canonical": "https://tehnet.ir/switch-management-vlan-cutover/", "robots": "max-image-preview:large", "xrobots": null, "h1_count": 1, "target_links": [""], "cached": null, "age": null, "cf_cache": null}]}
{"id": 362, "url": "https://tehnet.ir/patch-panel-switch-port-labeling/", "featured": 536, "rest_status": "publish", "rest_target_links": [], "title": "برچسب‌گذاری پچ‌پنل و پورت‌های سوئیچ با نمونهٔ جدول تحویل", "checks": [{"mode": "bare", "http": 200, "canonical": "https://tehnet.ir/patch-panel-switch-port-labeling/", "robots": "max-image-preview:large", "xrobots": null, "h1_count": 1, "target_links": [], "cached": null, "age": null, "cf_cache": null}, {"mode": "fresh", "http": 200, "canonical": "https://tehnet.ir/patch-panel-switch-port-labeling/", "robots": "max-image-preview:large", "xrobots": null, "h1_count": 1, "target_links": [""], "cached": null, "age": null, "cf_cache": null}]}
SITEMAP ERROR <HTTPError 404: 'Not Found'>
✅ Process completed with exit code 0 (runtime: 5.88s)
[Reading 7 new lines (total: 7 lines)]

[396, {"bare_rest": [200, "publish", 1], "bare_page": [200, 1], "fresh_rest": [200, "publish", 1], "fresh_page": [200, 1]}]
[344, {"bare_rest": [200, "publish", 0], "bare_page": [200, 0], "fresh_rest": [200, "publish", 1], "fresh_page": [200, 1]}]
[365, {"bare_rest": [200, "publish", 1], "bare_page": [200, 1], "fresh_rest": [200, "publish", 1], "fresh_page": [200, 1]}]
[316, {"bare_rest": [200, "publish", 1], "bare_page": [200, 1], "fresh_rest": [200, "publish", 1], "fresh_page": [200, 1]}]
[362, {"bare_rest": [200, "publish", 0], "bare_page": [200, 0], "fresh_rest": [200, "publish", 1], "fresh_page": [200, 1]}]
SITEMAP 200 113 [('warehouse-wifi-barcode-scanner-site-survey', 1), ('network-switch-replacement-cutover-checklist', 1), ('network-site-survey-deliverables', 1), ('wifi-rssi-snr-channel-congestion', 1), ('switch-crc-discard-link-flap', 1), ('switch-management-vlan-cutover', 1), ('patch-panel-switch-port-labeling', 1)]
SITEMAP 200 113 [('warehouse-wifi-barcode-scanner-site-survey', 1), ('network-switch-replacement-cutover-checklist', 1), ('network-site-survey-deliverables', 1), ('wifi-rssi-snr-channel-congestion', 1), ('switch-crc-discard-link-flap', 1), ('switch-management-vlan-cutover', 1), ('patch-panel-switch-port-labeling', 1)]
✅ Process completed with exit code 0 (runtime: 11.03s)
```
