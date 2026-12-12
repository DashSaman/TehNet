# Separate network faults from order follow-up

Target: https://tehnet.ir/services/network-support-tehran/ (page 31). Source revision: 2026-12-07T04:33:05. Public page and both destinations returned 200. Technical form preselects network support; order form expressly directs active technical faults elsewhere. The raw editor link for the first technical button carried monitoring-scoping, while the public page already resolved it as network-support. The exact stored originals below are the rollback source; unrelated blocks and design remain unchanged. No form submission.

## 1

Before: `<a href="/support/">ثبت و پیگیری درخواست پشتیبانی</a>`

After: `<a href="/support/">پیگیری سفارش یا پیش‌فاکتور قبلی</a>`

## 2

Before: `<a href="/services/?tn_service_context=monitoring-scoping#service-request">درخواست بررسی سازمانی و پیش‌فاکتور</a>`

After: `<a href="/services/?tn_service_context=network-support#service-request">ثبت درخواست عیب‌یابی یا پشتیبانی شبکه</a>`

## 3

Before: `<a href="/support/">سامانهٔ درخواست پشتیبانی</a>`

After: `<a href="/services/?tn_service_context=network-support#service-request">فرم عیب‌یابی و پشتیبانی شبکه</a>`

Rollback: reverse these three literal substitutions on the matching saved version; the inverse reproduced the full pre-change source exactly. Record desktop/mobile and both destinations after any deployment. No ranking or conversion claim.
