# Fix the two entry routes to network support

2026-12-12 03:01 Tehran. The mobile public page https://tehnet.ir/services/network-support-tehran/ is HTTP 200. Its first CTA links «ثبت و پیگیری درخواست پشتیبانی» to /support/, which advertises orders, existing quotes and products, not new technical service. The second CTA goes to /services/?tn_service_context=network-support#service-request. That destination returned HTTP 200 and has «عیب‌یابی و پشتیبانی شبکه» selected. No form was submitted.

## One coordinated, preview-only patch (not deployed)
- In the first CTA pair, keep the correct service destination and give it the label «ثبت درخواست عیب‌یابی یا پشتیبانی شبکه». Give the unchanged /support/ destination the label «پیگیری سفارش یا پیش‌فاکتور قبلی». Use the current links and order; do not alter layout, buttons, phone, title or styles.
- Apply the separate in-body correction already specified in [TEH-CRO-31](https://github.com/DashSaman/TehNet/commit/abba30dfcd0eddbf6d765a6032eabf5de6a65d28) in the same page review, not as a second published change.
- With authenticated editor access, find both actual stored elements by label and href; check one occurrence of each and record before/after. The public HTML is evidence of current render, not a byte-exact substitute for editor data. Do not overwrite any custom block based on rendered HTML.

## Acceptance and rollback
In preview and after publishing, compare phone and desktop: the new request opens the selected technical form, the order link opens the order/quote form, the paragraph link goes to technical intake, and unaffected links and appearance remain. Do not submit a ticket. Save the original two element labels and the previous paragraph before editing; restore those exact values if checks fail. No site or server change was made during preparation.
