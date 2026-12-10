# Order follow-up CTA label — rollback record

2026-12-10 · https://tehnet.ir/services/network-support-tehran/ · page 31

Public /support/ serves order, inquiry and quote follow-up, not new network diagnostics. Keep its href unchanged. The separate network assessment link must still lead to the public network-support service form. Do not edit the second link: storage and public rendering differ and this patch does not depend on why.

Before, exact single occurrence:

`<a href="/support/">ثبت و پیگیری درخواست پشتیبانی</a>`

Proposed after:

`<a href="/support/">پیگیری سفارش یا پیش‌فاکتور تجهیزات</a>`

Rollback: exact one-match replacement of the proposed after with the before anchor, only if this change took effect and the public mobile or desktop QA fails. Acceptance: 200 and precisely this one new label, same order href, same adjacent service href, no layout or form changes. Evidence of application is separate from this backup record.
