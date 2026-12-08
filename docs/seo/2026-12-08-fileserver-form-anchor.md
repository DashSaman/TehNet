# File-server troubleshooting: route directly to the server form

- Date: 2026-12-08, 13:31 Tehran reporting cycle.
- Page: https://tehnet.ir/fileserver-network-vs-storage-performance/
- Link: درخواست بررسی سرور و مجازی‌سازی
- Before: `/services/?tn_service_context=server-scoping`. After: same URL with `#service-request`.
- Only this href changed; reversing the exact unique replacement reproduced the original block source. The separate network support link is untouched.
- The server and virtualization option was selected in both routes. In the 936px desktop browser, the initial form anchor was 4837px below the viewport top without the fragment, and 110px from the top with it. The changed link’s preview text boxes fit the 464px mobile canvas. A fresh public page showed the exact new href and the destination submit button was visible. Nothing was submitted.
- Rollback: remove only `#service-request` from that link; verify the live href. No traffic or lead impact has been measured.
