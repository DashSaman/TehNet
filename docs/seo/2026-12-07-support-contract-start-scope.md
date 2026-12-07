# Separate existing repair from recurring support

- Page: https://tehnet.ir/network-support-contract-guide/
- Cycle: 2026-12-07 03:31 Asia/Tehran.
- Before: The one-off vs recurring paragraph described both models but did not say how to scope an existing outage before recurring coverage starts.
- After: Added «اگر خرابی از قبل وجود دارد، مثلاً فایل‌سرور هر روز قطع می‌شود، از پیمانکار بخواهید رفع مشکل فعلی را جدا از نگهداری ماهانه برآورد کند و مشخص کند قرارداد دوره‌ای از چه زمانی شروع می‌شود.» No prices or coverage promises were added.
- QA: At a 464 CSS px mobile preview the edited text occupied x=15.09 to 459 after a paragraph-only mobile rule. Text, local rule, and original quote link were independently read back on the public page. Quote form opened with network troubleshooting/support selected; no form was submitted. Ranking and conversions are not yet measured.
- Rollback: Restore the original paragraph below, remove its `tn-contract-start-scope` class from both block metadata and markup, and delete the adjacent HTML block with style id `tn-contract-start-scope-mobile`. The existing quote link is unchanged.

> اگر یک مشکل مشخص دارید، در پیشنهاد موردی نتیجهٔ مورد انتظار، شرط پایان کار و هزینهٔ مراجعه را روشن کنید. اگر قطعی برای کسب‌وکار هزینه دارد یا چند سرویس به هم وابسته‌اند، در پیشنهاد دوره‌ای فهرست سرویس‌های حیاتی، زمان پوشش، گزارش دوره‌ای و مسیر ارجاع رخداد را هم بخواهید.
