# Office UPS/NAS: contextual server assessment link

Status: documented candidate only; the WordPress post was not changed. Source: https://tehnet.ir/office-ups-router-switch-nas-runtime/ (public). Under «چه چیزی را ثبت کنیم؟», change the tail of the existing paragraph, leaving all block comments, other text, and layout unchanged.

Before (exact raw fragment):
```html
طرح تغذیهٔ مودم یا تجهیزات بیرون رک را هم بنویسید.</p>
```

After (in-memory proposal):
```html
طرح تغذیهٔ مودم یا تجهیزات بیرون رک را هم بنویسید. اگر نمی‌دانید NAS باید تا بازگشت برق روشن بماند یا پیش از اتمام باتری با روش مدیریت‌شده خاموش شود، در <a href="/services/?tn_service_context=server-scoping#service-request">درخواست بررسی سرور و ذخیره‌سازی</a> مدت وقفهٔ قابل‌قبول و سرویس‌های وابسته به NAS را بنویسید؛ برای ثبت درخواست نیازی به قطع برق یا آزمون روی سامانهٔ فعال نیست.</p>
```

Destination: https://tehnet.ir/services/?tn_service_context=server-scoping#service-request. Existing anchored destination, selected «سرور و مجازی‌سازی», and submit control were checked by the primary agent; no form was submitted.

Read-only QA against the exact authenticated WordPress raw content: original matched once; replacement matched zero times before and once after; original matched zero times after; new link matched once. Reversing the replacement restored the exact original string. No credentials, full post, or internal identifiers are included.

Release gate: reread the current raw content and require one exact match; retain a verified rollback copy and check mobile preview before publication. After authorized publication, verify the public text and destination without submitting the form. For rollback, require one match of the After fragment and replace it with Before; stop if another edit made that unsafe. Do not count this document as a live SEO change.
