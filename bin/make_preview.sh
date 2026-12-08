#!/bin/bash
# Build a preview-safe copy of _site for the Perplexity preview host (relative links, no localStorage).
set -e
SRC=/home/user/workspace/chihangtse-site/_site; DST=/home/user/workspace/chihangtse-site-preview
rm -rf "$DST"; cp -r "$SRC" "$DST"; cd "$DST"
rm -rf test assets/plotly/demo.html assets/al_newsletter assets/js/distillpub requirements.txt assets/img assets/video assets/audio assets/rendercv assets/pdf assets/html assets/jupyter assets/bibliography assets/json
sed -i 's/localStorage\./__mem./g; s/window\.localStorage/__mem/g; s/sessionStorage/__mem/g' assets/js/theme.js
sed -i '1i var __mem=(function(){var s={};return{getItem:function(k){return k in s?s[k]:null},setItem:function(k,v){s[k]=String(v)},removeItem:function(k){delete s[k]}}})();' assets/js/theme.js
python3 - <<'PY'
import os,re
for root,_,fs in os.walk('.'):
    for f in fs:
        if not f.endswith('.html'): continue
        p=os.path.join(root,f); d=p.count('/')-1; pre='../'*d or './'
        s=open(p,encoding='utf-8').read()
        s=re.sub(r'((?:href|src|content|data-src)=["\'])/(?!/)',lambda m:m.group(1)+pre,s)
        s=re.sub(r'(url\(["\']?)/(?!/)',lambda m:m.group(1)+pre,s)
        s=re.sub(r'(href=["\'](?:\.\./|\./)+)(["\'])',r'\1index.html\2',s)
        s=re.sub(r'(href=["\'](?:\.\./|\./)*[\w\-/]+/)(["#])',r'\1index.html\2',s)
        open(p,'w',encoding='utf-8').write(s)
PY
