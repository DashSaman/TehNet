# Route buyers from the support card to the contract guide (draft)
 
2026-12-12. /services/ is HTTP 200 and currently links from «پشتیبانی شبکهٔ موجود» to the service page and to an intake form, but not to the existing contract guide. The guide is HTTP 200, self canonical and has an estimate request. Add a route for visitors not ready to open a troubleshooting request. No standalone URL, CSS, price, or contract promise.
 
In the existing card's link paragraph, preserve both links exactly as stored. Append a middle dot and one same-origin link after the current «ثبت درخواست» link, before that paragraph closes:
 
` · <a href="/network-support-contract-guide/">راهنمای هزینه و قرارداد پشتیبانی</a>`
 
Before applying, confirm exact native block and version; save it. The inspected rendered paragraph, in order, displays «دامنه و روش کارِ پشتیبانی شبکه ←» and «ثبت درخواست». After editing, ensure there is still just one link of each kind in that paragraph and that existing troubleshooting intake remains selected when opened. Confirm the new guide link, guide canonical and all three links on ordinary mobile and desktop. No test form submission. Rollback by reversing only the appended fragment in the backed-up block. Pending editorial access after free usage limit; no publication or ranking improvement claimed.
