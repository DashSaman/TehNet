"""Read-only markup contract checks; uses Python standard library only."""
from html.parser import HTMLParser
from pathlib import Path
import re
root=Path(__file__).resolve().parent.parent/'site/mu-plugins/tehnet-buyer-cost-calculator'
class Markup(HTMLParser):
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.stack=[]; self.fields=[]; self.total=0; self.links=[]; self.void={'meta','link','input','br','hr','img','area','base','col','embed','param','source','track','wbr'}
    def handle_starttag(self,tag,attrs):
        attrs=dict(attrs)
        assert not any(key.startswith('on') for key in attrs), 'Inline event'
        assert tag not in {'form','script','iframe'}, 'Unexpected form or script'
        assert 'name' not in attrs and 'action' not in attrs, 'Potential form submission'
        if tag in {'input','select'}: assert any(p[0]=='label' for p in self.stack), 'Unlabelled input'
        if 'data-field' in attrs:
            group=next(v['data-option'] for _,v in reversed(self.stack) if 'data-option' in v)
            self.fields.append((group,attrs['data-field']))
            assert attrs.get('autocomplete')=='off' and not attrs.get('value'),'No prefilled amount'
        if 'data-total' in attrs: self.total+=1
        if tag=='a':self.links.append(attrs['href'])
        if tag not in self.void:self.stack.append((tag,attrs))
    def handle_endtag(self,tag):
        if tag not in self.void:
            assert self.stack.pop()[0]==tag, 'Tag nesting mismatch'
m=Markup()
m.feed((root/'comparison.html').read_text())
assert not m.stack
assert m.total==5
assert len(m.fields)==17 and len(set(m.fields))==17
assert {g for g,f in m.fields}=={'A','B','inhouse','outsourced','hybrid'}
assert all(u.startswith('/') and not u.startswith('//') for u in m.links)
js=(root/'comparison.js').read_text()
assert not re.search(r'\b(?:fetch|XMLHttpRequest|sendBeacon|localStorage|sessionStorage|WebSocket|eval)\s*\(|\b(?:localStorage|sessionStorage)\s*\.|\.innerHTML\s*=',js)
css=(root/'comparison.css').read_text()
assert 'max-width:520px' in css and 'minmax(0,1fr)' in css and ':focus-visible' in css
print('PASS static markup: 17 labeled cost fields, 5 totals, balanced tags, local-only links, no form/network/storage APIs, scoped responsive CSS')
