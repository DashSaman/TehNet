(function () {
  'use strict';
  const MAX_AMOUNT = 999999999999999n;
  const quoteFields = ['materials', 'labor', 'testing', 'other'];
  const tcoFields = ['setup', 'monthly', 'extra'];
  const labels = { A: 'پیشنهاد A', B: 'پیشنهاد B', inhouse: 'تیم داخلی', outsourced: 'برون‌سپاری', hybrid: 'مدل ترکیبی' };

  function parseAmount(raw) {
    const value = String(raw ?? '').trim().replace(/[۰-۹]/g, c => String(c.charCodeAt(0) - 1776))
      .replace(/[٠-٩]/g, c => String(c.charCodeAt(0) - 1632));
    if (value === '') return { status: 'missing' };
    // Only whole nonnegative amounts, optionally in correctly grouped thousands.
    if (!/^(?:[0-9]{1,15}|[0-9]{1,3}(?:[,٬][0-9]{3}){1,4})$/.test(value)) return { status: 'invalid' };
    const number = BigInt(value.replace(/[,٬]/g, ''));
    return number <= MAX_AMOUNT ? { status: 'valid', value: number } : { status: 'invalid' };
  }

  function parseMonths(raw) {
    const n = parseAmount(raw);
    if (n.status !== 'valid') return n;
    return n.value >= 1n && n.value <= 120n ? n : { status: 'invalid' };
  }

  function total(mode, values, months) {
    if (mode !== 'quote' && mode !== 'tco') return { status: 'invalid' };
    const fields = mode === 'quote' ? quoteFields : tcoFields;
    const numbers = fields.map(key => parseAmount(values[key]));
    if (mode === 'tco') numbers.push(parseMonths(months));
    if (numbers.some(n => n.status === 'invalid')) return { status: 'invalid' };
    if (numbers.some(n => n.status !== 'valid')) return { status: 'missing' };
    const [a,b,c,d] = numbers.map(n => n.value);
    return { status: 'valid', value: mode === 'quote' ? a+b+c+d : a+b*d+c };
  }

  function compare(totals, equivalent) {
    if (!totals.length || totals.some(x => x.status !== 'valid')) return { status: 'incomplete' };
    if (!equivalent) return { status: 'not-equivalent' };
    const min = totals.reduce((a,b) => a < b.value ? a : b.value, totals[0].value);
    const max = totals.reduce((a,b) => a > b.value ? a : b.value, totals[0].value);
    const winners = totals.filter(x => x.value === min).map(x => x.id);
    return { status: 'complete', winners, min, difference: max-min };
  }

  if (typeof module !== 'undefined' && module.exports) module.exports = { parseAmount, parseMonths, total, compare };
  if (typeof document === 'undefined') return;

  const money = n => new Intl.NumberFormat('fa-IR', { maximumFractionDigits: 0 }).format(n);
  function mount(root) {
    if (root.dataset.initialized) return;
    const controls = root.querySelector('[data-controls]');
    const mode = root.querySelector('[data-mode]');
    const unit = root.querySelector('[data-unit]');
    const month = root.querySelector('[data-months]');
    const error = root.querySelector('[data-input-error]');
    const panels = Array.from(root.querySelectorAll('[data-panel]'));
    const reset = root.querySelector('[data-reset]');
    if (!controls || !mode || !unit || !month || !error || !reset || panels.length !== 2) return;
    root.dataset.initialized = '1';
    controls.hidden = false;
    function setInvalid(node, result) {
      if (result.status === 'invalid') node.setAttribute('aria-invalid','true');
      else node.removeAttribute('aria-invalid');
    }

    function update() {
      const current = mode.value === 'tco' ? 'tco' : 'quote';
      const currency = unit.value === 'rial' ? 'ریال' : 'تومان';
      panels.forEach(p => { p.hidden = p.dataset.panel !== current; });
      const panel = panels.find(p => p.dataset.panel === current);
      const months = parseMonths(month.value);
      let invalid = false;
      setInvalid(month, months);
      if (current === 'tco' && months.status === 'invalid') invalid = true;
      const totals = Array.from(panel.querySelectorAll('[data-option]')).map(group => {
        const values = {};
        group.querySelectorAll('[data-field]').forEach(input => {
          values[input.dataset.field] = input.value;
          const parsed = parseAmount(input.value);
          setInvalid(input, parsed);
          if (parsed.status === 'invalid') invalid = true;
        });
        const result = total(current, values, month.value);
        group.querySelector('[data-total]').textContent = result.status === 'valid'
          ? money(result.value) + ' ' + currency
          : result.status === 'invalid' ? 'مقدار نامعتبر' : 'نامشخص';
        return { id: group.dataset.option, ...result };
      });
      error.textContent = invalid ? 'ورودی نامعتبر است؛ مبلغ صحیح غیرمنفی تا ۱۵ رقم و مدت ۱ تا ۱۲۰ ماه وارد کنید.' : '';
      const result = compare(totals, panel.querySelector('[data-equivalent]').checked);
      let verdict;
      if (result.status === 'incomplete') verdict = 'مقایسه نهایی ممکن نیست؛ یک یا چند مبلغ یا مدت هنوز نامشخص یا نامعتبر است.';
      else if (result.status === 'not-equivalent') verdict = 'جمع‌ها کامل‌اند؛ تا هم‌سطح بودن دامنه خدمت را تأیید نکنید، گزینه ارزان‌تر اعلام نمی‌شود.';
      else if (result.difference === 0n) verdict = 'جمع هزینه همه گزینه‌ها برابر است؛ معیارهای کیفیت و دامنه خدمت را بررسی کنید.';
      else verdict = 'کمترین جمع واردشده: ' + result.winners.map(id => labels[id]).join('، ') + '؛ ' + money(result.min) + ' ' + currency + '. اختلاف کمترین و بیشترین: ' + money(result.difference) + ' ' + currency + '.';
      panel.querySelector('[data-verdict]').textContent = verdict;
    }

    root.addEventListener('input', update);
    root.addEventListener('change', update);
    reset.addEventListener('click', () => {
      root.querySelectorAll('input').forEach(input => {
        if (input.type === 'checkbox') input.checked = false;
        else input.value = '';
      });
      update();
    });
    let previousUnit = unit.value;
    unit.addEventListener('change', () => {
      // Do not silently relabel entered amounts as a different currency.
      if (unit.value !== previousUnit) {
        root.querySelectorAll('[data-field]').forEach(input => { input.value = ''; });
        root.querySelectorAll('[data-equivalent]').forEach(input => { input.checked = false; });
        previousUnit = unit.value;
      }
    });
    update();
  }

  const boot = () => document.querySelectorAll('[data-tn-cost]').forEach(mount);
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', boot);
  else boot();
}());
