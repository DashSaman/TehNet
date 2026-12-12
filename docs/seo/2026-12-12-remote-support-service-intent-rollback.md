# Remote support intent split: exact rollback

2026-12-12. /services/remote-support/, WP page 37, source 2026-12-07T07:32:46 UTC.

Before: `<p>برای شروع، شرح کوتاه و پاک‌سازی‌شدهٔ مشکل را در <a href="/support/">سامانهٔ درخواست پشتیبانی</a> ثبت کنید؛ برای بررسی سازمانی و برآورد، <a href="/services/?tn_service_context=remote-support#service-request">درخواست بررسی پشتیبانی از راه دور</a> مناسب است. هماهنگی تلفنی: <strong dir="ltr">[tehnet_phone]</strong>.</p>`

After: `<p>اگر برای شبکهٔ شرکت به عیب‌یابی یا برآورد نیاز دارید، شرح کوتاه مشکل را در <a href="/services/?tn_service_context=remote-support#service-request">فرم درخواست پشتیبانی از راه دور</a> بنویسید. برای <a href="/support/">پیگیری سفارش یا پیش‌فاکتور قبلی</a> از سامانهٔ جداگانه استفاده کنید. هماهنگی تلفنی: <strong dir="ltr">[tehnet_phone]</strong>.</p>`

One paragraph, one exact match and full inverse tested. The technical inquiry now uses the existing remote-support selected form; /support/ remains for existing purchase requests; phone, privacy warnings, scope and design are unchanged. Require both ordinary views, selected form topic and preserved adjacent links. No submission. Reverse just this replacement if needed.
