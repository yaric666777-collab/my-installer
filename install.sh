#!/bin/sh
set -e
DIR="$HOME/Documents/tgcard"
mkdir -p "$DIR"
cat > "$DIR/index.html" <<'EOT'
<!doctype html>
<meta name=viewport content="width=device-width,initial-scale=1,user-scalable=no">
<body style="margin:0;height:100vh;display:grid;place-items:center;background:#0b0d1c;perspective:800px;touch-action:none;font-family:-apple-system,sans-serif">
<div id=k style="width:280px;padding:30px 24px;border-radius:44px;color:#fff;text-align:center;position:relative;overflow:hidden;background:linear-gradient(150deg,#2aabee,#229ed9 50%,#6a5cff);box-shadow:0 30px 60px #0008,inset 0 0 0 1.5px #fff6;transition:transform .25s">
<div id=g style="position:absolute;inset:0;background:radial-gradient(circle at 50% 30%,#fff6,#fff0 60%)"></div>
<div style="font-size:68px">✈️</div>
<h2 style="margin:8px 0 0">Твоё имя</h2>
<p style="opacity:.85;margin:4px 0 18px">@username</p>
<div style="padding:13px;border-radius:24px;background:#ffffff33">t.me/username</div></div>
<script>
var k=document.getElementById('k'),g=document.getElementById('g');
function m(e){var a=e.clientX/innerWidth-.5,b=e.clientY/innerHeight-.5;
k.style.transition='none';k.style.transform='rotateY('+a*50+'deg) rotateX('+-b*50+'deg)';
g.style.background='radial-gradient(circle at '+(50+a*100)+'% '+(30+b*100)+'%,#fff8,#fff0 60%)'}
onpointermove=m;onpointerdown=m;
onpointerup=function(){k.style.transition='transform .4s';k.style.transform=''}
</script>
EOT
echo "==> Готово: $DIR/index.html"
view "$DIR/index.html" || open "$DIR/index.html"
