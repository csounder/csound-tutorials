/* The Csound Catalog: browse, listen, compare, change and play */
const $=(q,r=document)=>r.querySelector(q),$$=(q,r=document)=>[...r.querySelectorAll(q)],app=$('#app');
const es=s=>String(s).replace(/[&<>"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'}[c]));
const D=await(await fetch('index.json')).json(),L=D.list,by=Object.fromEntries(L.map(e=>[e.id,e])),KN=Object.fromEntries(D.kind),TN=Object.fromEntries(D.tech);
const COL={drum:'#e5484d',bass:'#8e4ec6',bell:'#d99a00',pluck:'#b5651d',strings:'#2f9e6e',wind:'#12a5b8',voice:'#e93d82',keys:'#6e7bff',synth:'#1f6fd6',drone:'#4c9a2a',texture:'#7d8590',illusion:'#c04bd0',effect:'#ff7a1a'};
const mem={get(k,d){try{return JSON.parse(localStorage.getItem(k))??d}catch{return d}},set(k,v){try{localStorage.setItem(k,JSON.stringify(v))}catch{}}};
let style=mem.get('csound-style','classic');
/* ---- quick listening: recordings, one at a time ---- */
const PLAY='<svg viewBox="0 0 20 20" aria-hidden="true"><path d="M5 2l13 8-13 8z"/></svg>',STOP='<svg viewBox="0 0 20 20" aria-hidden="true"><path d="M4 4h12v12H4z"/></svg>';
const au=new Audio();let cur=null;
function mark(){$$('.pv').forEach(b=>{const on=b.dataset.p===cur;b.classList.toggle('on',on);b.innerHTML=on?STOP:PLAY;b.setAttribute('aria-label',(on?'Stop ':'Listen to ')+(by[b.dataset.p]?.t||''))});$$('[data-o]').forEach(b=>b.textContent=cur==='o:'+b.dataset.o?'Stop the original':'Original recording');$$('#map a').forEach(a=>a.classList.toggle('on',a.dataset.p===cur))}
function hush(){au.pause();cur=null;mark()}
function hear(id,src){if(cur===id)return hush();stop();cur=id;au.src=src;au.play().catch(()=>{if(cur===id)hush()});mark()}
au.onended=hush;
const pv=id=>`<button class="pv" data-p="${id}" aria-label="Listen to ${es(by[id].t)}">${PLAY}</button>`;
document.addEventListener('click',e=>{const p=e.target.closest('.pv');if(p)return hear(p.dataset.p,`audio/${p.dataset.p}.mp3`);const o=e.target.closest('[data-o]');if(o)return hear('o:'+o.dataset.o,`original/${o.dataset.o}.mp3`);
 const s=e.target.closest('header [data-style]');if(s&&s.dataset.style!==style){style=s.dataset.style;mem.set('csound-style',style);seg();page?.restyle()}});
const seg=()=>$$('header [data-style]').forEach(b=>b.setAttribute('aria-pressed',b.dataset.style===style));seg();
const lev=['','Easy to read','Some experience','Advanced'];
/* ---- browse ---- */
const Q=new Proxy({},{get:(_,k)=>new URLSearchParams(location.hash.split('?')[1]||'').get(k)||''});
const words=e=>e._w||=[e.t,e.by,KN[e.k],e.q.map(t=>TN[t]).join(' '),e.o.join(' '),e.s,e.id].join(' ').toLowerCase();
const authors=[...new Map(L.map(e=>[e.a,e.by])).entries()].sort((a,b)=>a[1].replace('after ','').localeCompare(b[1].replace('after ','')));
const opset=(()=>{const c={};L.forEach(e=>e.o.forEach(o=>c[o]=(c[o]||0)+1));return Object.entries(c).sort((a,b)=>a[0].localeCompare(b[0]))})();
const row=e=>`<li>${pv(e.id)}<div><h3><a href="#/i/${e.id}">${es(e.t)}</a></h3><div class="by">${es(e.by)}</div><p>${es(e.s)}</p></div><div class="bd"><span>${KN[e.k]}</span><span>${e.q.map(t=>TN[t]).join(', ')}</span>${e.f?'<i>Dr. B\'s favorite</i>':''}${e.mi?'<span>MIDI</span>':''}</div><div class="mt4" title="Measured on the recording">${[['Bright','bright'],['Attack','attack'],['Noise','noise'],['Motion','move']].map(([n,k])=>`${n}<b style="--v:${Math.round(e.m[k]*100)}%"></b>`).join('')}</div></li>`;
const opt=(l,v,all)=>`<option value="">${all}</option>`+l.map(([k,n])=>`<option value="${es(k)}"${k===v?' selected':''}>${es(n)}</option>`).join('');
function browse(){
 const f=()=>({q:$('#q').value.trim(),kind:$('#fk').value,tech:$('#ft').value,by:$('#fa').value,op:$('#fo').value,level:$('#fl').value,sort:$('#fs').value,fav:$('#ff').checked?1:'',midi:$('#fm').checked?1:''});
 app.innerHTML=`<div class="w"><div class="hero"><h1>The Csound Catalog</h1><p>${L.length} instruments by the people who made Csound sing. Listen to them, read them, change them and play them, all in this window. This is the pilot: the complete catalog has thousands more, and they will follow.</p></div>
 <form class="find" role="search"><input type="search" id="q" aria-label="Search" placeholder="Search: bell, foscil, Mikelson, glissando" value="${es(Q.q)}" autocomplete="off"><div class="fl"><label>Kind of sound<select id="fk">${opt(D.kind,Q.kind,'All sounds')}</select></label><label>Technique<select id="ft">${opt(D.tech,Q.tech,'All techniques')}</select></label><label>Author<select id="fa">${opt(authors,Q.by,'All authors')}</select></label><label>Opcode<select id="fo">${opt(opset.map(([o,n])=>[o,`${o} (${n})`]),Q.op,'Any opcode')}</select></label><label>Level<select id="fl">${opt([[1,lev[1]],[2,lev[2]],[3,lev[3]]].map(x=>[String(x[0]),x[1]]),Q.level,'All levels')}</select></label><label>Order<select id="fs">${opt([['bright','Dark to bright'],['attack','Soft to sharp attack'],['noise','Pitched to noisy'],['move','Still to moving'],['time','Shortest first']],Q.sort,'Author')}</select></label><div class="ck"><label><input type="checkbox" id="ff"${Q.fav?' checked':''}>Dr. B's favorites</label><label><input type="checkbox" id="fm"${Q.midi?' checked':''}>With MIDI instrument</label></div></div></form>
 <div class="cnt"><span id="n" role="status"></span><button type="button" id="clr" hidden>Clear all</button></div><ul class="li" id="res"></ul></div>`;
 const show=()=>{const x=f(),w=x.q.toLowerCase().split(/\s+/).filter(Boolean);
  let r=L.filter(e=>(!x.kind||e.k===x.kind)&&(!x.tech||e.q.includes(x.tech))&&(!x.by||e.a===x.by)&&(!x.op||e.o.includes(x.op))&&(!x.level||e.l==x.level)&&(!x.fav||e.f)&&(!x.midi||e.mi)&&w.every(q=>words(e).includes(q)));
  if(w.length&&!x.sort)r=[...r].sort((a,b)=>w.filter(q=>b.t.toLowerCase().includes(q)).length-w.filter(q=>a.t.toLowerCase().includes(q)).length);
  if(x.sort)r=[...r].sort(x.sort==='time'?(a,b)=>a.d-b.d:(a,b)=>a.m[x.sort]-b.m[x.sort]);
  $('#res').innerHTML=r.map(row).join('');$('#n').textContent=r.length===L.length?`All ${r.length} instruments`:r.length===1?'1 instrument':r.length?`${r.length} instruments`:'Nothing found. Try fewer words, or clear the filters.';
  const p=new URLSearchParams(Object.entries(x).filter(([,v])=>v));$('#clr').hidden=![...p].length;history.replaceState(null,'','#/'+([...p].length?'?'+p:''));mark()};
 $('.find').onsubmit=e=>e.preventDefault();$('.find').oninput=show;$('#clr').onclick=()=>{history.replaceState(null,'','#/');browse()};show();return{}}
/* ---- the map ---- */
function map(){const off=new Set(),W=1600,H=innerWidth<760?2000:1000,X=e=>70+e.x*(W-140),Y=e=>50+(1-e.y)*(H-100);
 app.innerHTML=`<div class="w"><div class="hero"><h1>Sound map</h1><p>Every dot is an instrument. The computer listened to all the recordings and put those that sound alike close together. It knows nothing about the code, so a neighbor can be made in a completely different way.</p></div><div class="leg" role="group" aria-label="Show or hide">${D.kind.map(([k,n])=>`<button data-k="${k}" aria-pressed="true"><s style="--c:${COL[k]}"></s>${n}</button>`).join('')}</div>
 <div id="map"><svg viewBox="0 0 ${W} ${H}">${L.map(e=>`<a href="#/i/${e.id}" data-p="${e.id}" data-k="${e.k}" aria-label="${es(e.t)}, ${es(e.by)}"><circle cx="${X(e).toFixed(0)}" cy="${Y(e).toFixed(0)}" r="${H>W?26:15}" fill="${COL[e.k]}"/></a>`).join('')}</svg></div><div class="tip" aria-live="polite"><p>Point at a dot to read its name. Click to listen, and click again on the name to open it.</p></div></div>`;
 const tip=e=>{$('.tip').innerHTML=`${pv(e.id)}<div><h3 style="margin:0"><a href="#/i/${e.id}">${es(e.t)}</a></h3><p>${es(e.by)}. ${KN[e.k]}: ${e.q.map(t=>TN[t]).join(', ')}.</p></div>`;mark()};
 $('#map').onpointerover=e=>{const a=e.target.closest('a');if(a&&!cur)tip(by[a.dataset.p])};$('#map').addEventListener('focusin',e=>{const a=e.target.closest('a');if(a)tip(by[a.dataset.p])});
 $('#map').onclick=e=>{const a=e.target.closest('a');if(!a)return;e.preventDefault();tip(by[a.dataset.p]);hear(a.dataset.p,`audio/${a.dataset.p}.mp3`)};
 $('.leg').onclick=e=>{const b=e.target.closest('button');if(!b)return;const k=b.dataset.k,only=off.size===D.kind.length-1&&!off.has(k);if(only)off.clear();else if(!off.size)D.kind.forEach(([x])=>x!==k&&off.add(x));else off.has(k)?off.delete(k):off.add(k);$$('.leg button').forEach(x=>x.setAttribute('aria-pressed',!off.has(x.dataset.k)));$$('#map a').forEach(a=>a.style.display=off.has(a.dataset.k)?'none':'')};return{}}
/* ---- same sound, paths, families ---- */
const same=()=>{app.innerHTML=`<div class="w"><div class="hero"><h1>Same sound, different technique</h1><p>There is never only one way to make a sound. Play the versions one after another, then open two of them and compare the code.</p></div>${D.sets.map(s=>`<section class="set" id="s-${s.id}"><h2 style="margin-top:.3em">${s.t}</h2><p>${es(s.s)}</p><ul>${s.l.map(x=>`<li>${pv(x.i)}<div><h3>${es(x.h)}: <a href="#/i/${x.i}">${es(by[x.i].t)}</a></h3><p>${es(x.s)}</p></div></li>`).join('')}</ul></section>`).join('')}</div>`;return{}};
const paths=()=>{app.innerHTML=`<div class="w"><div class="hero"><h1>Listening paths</h1><p>Short tours through the catalog. Start one and follow the buttons from page to page.</p></div>${D.paths.map(s=>`<section class="set"><h2 style="margin-top:.3em">${es(s.t)}</h2><p>${es(s.s)}</p><p><a class="btn" href="#/i/${s.l[0]}?path=${s.id}">Start this path</a></p><ol>${s.l.map((i,n)=>`<li>${pv(i)}<div><h3>${n+1}. <a href="#/i/${i}?path=${s.id}">${es(by[i].t)}</a></h3><p>${es(by[i].by)}</p></div></li>`).join('')}</ol></section>`).join('')}</div>`;return{}};
const fams=()=>{app.innerHTML=`<div class="w"><div class="hero"><h1>Families</h1><p>Instruments that share an idea, a score or an orchestra. Some are versions of one another, years apart.</p></div>${Object.values(D.fam).map(([t,l])=>`<section class="set"><h2 style="margin-top:.3em">${es(t)}</h2><ul>${l.map(i=>`<li>${pv(i)}<div><h3><a href="#/i/${i}">${es(by[i].t)}</a></h3><p>${es(by[i].by)}. ${es(by[i].s)}</p></div></li>`).join('')}</ul></section>`).join('')}</div>`;return{}};
const drc=()=>{app.innerHTML=`<div class="w"><div class="hero"><h1>For Dr.C, and for other programs</h1><p>The whole catalog is also one data file. A program can search it, read the code, and teach from it.</p></div><p><a class="btn" href="catalog.json" download>catalog.json</a> <a class="btn" href="catalog.jsonl" download>catalog.jsonl</a></p>
 <p>The first file has everything in one object: the instruments, the families, the listening paths, and the sets of the same sound in different techniques. The second one has one instrument in each line, which is handy for search indexes and embeddings.</p>
 <h2>What it knows about each instrument</h2><ul><li><b>Who and what:</b> title, author, kind of sound, techniques, level, a description, an experiment to try, and the corrections that were made.</li><li><b>How it sounds:</b> brightness, attack, noisiness, clarity of pitch and movement, each from 0 to 1, measured on the recording, and the six instruments that sound most like it.</li><li><b>How it is made:</b> the opcodes, every p-field with its name and unit, the soundfiles, and the complete CSD in the classic and in the modern style.</li><li><b>Where it is:</b> links to the page, the recording, both CSD files and the MIDI version.</li></ul>
 <h2>Questions it can answer</h2><ul><li>Find a dark drone made without any filter.</li><li>Show me three ways to make a bell, from easy to hard.</li><li>Which instruments use <code>vdelay</code> or <code>flanger</code>, and what for?</li><li>I like this kick. What sounds close to it but is made differently?</li></ul></div>`;return{}};
/* ---- one instrument ---- */
const cache={};
async function inst(id){const e=by[id];if(!e){app.innerHTML='<div class="w hero"><h1>Not here</h1><p>There is no instrument with this name. <a href="#/">Go to the catalog</a>.</p></div>';return{}}
 const j=cache[id]||=await(await fetch(`i/${id}.json`)).json(),P=D.paths.find(p=>p.id===Q.path&&p.l.includes(id)),n=P?.l.indexOf(id);if(route.now!==location.hash)return{};
 const text={},code=()=>text[style]??j[style];
 app.innerHTML=`<div class="w">${P?`<div class="pathnav"><span>${es(P.t)}: ${n+1} of ${P.l.length}</span>${n?`<a class="btn" href="#/i/${P.l[n-1]}?path=${P.id}">Back</a>`:''}${P.l[n+1]?`<a class="btn" href="#/i/${P.l[n+1]}?path=${P.id}">Next: ${es(by[P.l[n+1]].t)}</a>`:'<a class="btn" href="#/paths">All paths</a>'}</div>`:'<p class="cr"><a href="#/">Catalog</a></p>'}
 <div class="hero" style="padding-top:14px"><h1>${es(e.t)}</h1><p class="ui" style="font:600 17px Archivo,Arial;margin:0 0 14px">${es(e.by)}</p><p class="lead">${es(j.about)}</p></div>
 <div class="facts"><a href="#/?kind=${e.k}">${KN[e.k]}</a>${e.q.map(t=>`<a href="#/?tech=${t}">${TN[t]}</a>`).join('')}<span>${lev[e.l]}</span>${e.f?'<a href="#/?fav=1">Dr. B\'s favorite</a>':''}</div>
 <div class="lab" id="lab"><div class="bar"><button class="main" id="go">Play</button><button id="sv">Save CSD</button><button id="wv">Save WAV</button>${j.orig?`<button data-o="${id}">Original recording</button>`:''}<button id="rv" hidden>Undo my changes</button></div><p class="msg" id="msg" role="status">Csound plays the code below. You can change it first.</p><canvas id="sc" aria-hidden="true"></canvas><textarea id="ta" spellcheck="false" autocapitalize="off" autocorrect="off" aria-label="The code"></textarea><details id="cd"><summary>Console</summary><pre class="con" id="con"></pre></details></div>
 <div class="note"><h3 style="margin-top:0">Try this</h3><p>${es(j.tryit)}</p></div>
 ${j.live?`<h2>Play one note at a time</h2><p>${j.live.p.some(p=>['pch','cps','key'].includes(p.k))?'Move the settings and play the keys. Every key starts the instrument with its own pitch.':'Move the settings and start the instrument.'} The settings are the p-fields of instrument ${es(j.live.i)}.</p><div class="lab" id="tl"></div>`:''}
 <div class="two"><div><h2>How it works</h2>${j.dia.map(([t,s])=>(t?`<h3>${es(t)}</h3>`:'')+`<div class="dg">${s}</div>`).join('')}<p style="font-size:.95rem;color:var(--soft)">The diagram is drawn from the code. A box with ×4 stands for four of the same kind.</p>${j.fix?`<h3>What was changed</h3><p>${es(j.fix)}</p>`:''}<p>The code uses the standard header with <code>0dbfs = 1</code>${j.ks==='32'?'':`, and it keeps <code>ksmps = ${j.ks}</code> because the sound depends on it`}. Opcodes: ${e.o.map(o=>`<a href="#/?op=${o}"><code>${o}</code></a>`).join(', ')}.</p>${j.also?`<p>${es(j.also)}</p>`:''}${j.need.length?`<p>Soundfiles: ${j.need.map(s=>`<a href="samples/${s}" download>${s}</a>`).join(', ')}. Put them next to the CSD file.</p>`:''}</div>
 <div><h2>Sounds like this</h2><ul class="nr">${j.near.map(([i])=>`<li>${pv(i)}<a href="#/i/${i}">${es(by[i].t)}<small>${by[i].q.map(t=>TN[t]).join(', ')}</small></a></li>`).join('')}</ul>${j.fam.map(k=>`<h2>${es(D.fam[k][0])}</h2><ul class="nr">${D.fam[k][1].filter(i=>i!==id).map(i=>`<li>${pv(i)}<a href="#/i/${i}">${es(by[i].t)}<small>${es(by[i].by)}</small></a></li>`).join('')}</ul>`).join('')}
 ${D.sets.filter(s=>s.l.some(x=>x.i===id)).map(s=>`<p><a href="#/same">Compare it with other ways to make this sound: ${es(s.t.toLowerCase())}</a></p>`).join('')}${j.midi?`<h2>MIDI instrument</h2><p>${es(j.midi.design)}</p><p><a class="btn" href="midi/#${j.midi.file}">Play ${es(j.midi.title)}</a></p>`:''}</div></div></div>`;
 const ta=$('#ta'),fill=()=>{ta.value=code();$('#rv').hidden=text[style]==null};fill();
 ta.oninput=()=>{text[style]=ta.value===j[style]?undefined:ta.value;$('#rv').hidden=text[style]==null};$('#rv').onclick=()=>{text[style]=undefined;fill()};
 const say=(t,er)=>{const m=$('#msg');if(m){m.textContent=t;m.classList.toggle('er',!!er)}};
 const go=$('#go');go.onclick=()=>run?.who==='main'?stop():start({who:'main',code:ta.value,need:j.need,say,btn:go,log:$('#con')});
 $('#sv').onclick=()=>{file(id+(style==='modern'?'-modern':'')+'.csd',new Blob([ta.value],{type:'text/plain'}));say(j.need.length?`Saved. It needs ${j.need.join(', ')} in the same folder.`:'Saved.')};
 $('#wv').onclick=()=>wav?wav():saveWav(ta.value,j.need,id+(style==='modern'?'-modern':'')+'.wav',$('#wv'),say,$('#con'));
 if(j.live)tryit(j,()=>j[style]);mark();idle($('#sc'));
 return{restyle(){stop();fill();if(j.live)tryit(j,()=>j[style])}}}
/* ---- play one note: the p-fields as sliders ---- */
const pch=n=>{const o=Math.floor(n/12)+3;return+(o+(n%12)/100).toFixed(2)},cps=n=>440*2**((n-69)/12);
function tryit(j,src){const T=$('#tl'),v=j.live,pp=v.p.filter(p=>p.show),pit=v.p.find(p=>['pch','cps','key'].includes(p.k));let row=[...v.rows[0]||[1]],oct=0,uid=1;
 const pit2=m=>pit.k==='pch'?pch(m):pit.k==='cps'?+cps(m).toFixed(3):m,med=Math.max(.1,row[0]);
 T.innerHTML=`<div class="bar"><button class="main" id="tg">Start</button>${pit?'':'<button id="t1" disabled>Play</button>'}${v.rows.length>1?`<label class="ui" style="display:flex;gap:8px;align-items:center;font-size:14px">Settings from the score<select id="ts" style="width:auto">${v.rows.map((_,i)=>`<option value="${i}">Note ${i+1}</option>`).join('')}</select></label>`:''}</div><p class="msg" id="tm" role="status">Press Start.</p><div class="pr">${[{p:3,label:'Duration (s)',lo:.05,hi:Math.max(8,med*2),k:''},...pp].map(p=>`<label data-n="${p.p}"><span>${es(p.label)}<em style="font-weight:400;font-style:normal">p${p.p}</em></span><input type="range" min="${p.lo}" max="${p.hi}" step="${p.int?1:p.k==='pch'?.01:'any'}" aria-label="${es(p.label)}"><input type="number" step="any" aria-label="${es(p.label)}, exact value"></label>`).join('')}</div>${pit?'<div class="bar"><button id="to1">Octave −</button><button id="to2">Octave +</button><span class="ui" style="font-size:14px;color:var(--soft)">Keys A to L on your computer keyboard play too.</span></div><div class="kbd" role="application" aria-label="Piano keyboard"></div>':''}`;
 const set=()=>$$('.pr label',T).forEach(l=>{const x=row[+l.dataset.n-3];const[a,b]=$$('input',l);if(x<+a.min)a.min=x;if(x>+a.max)a.max=x;a.value=x;b.value=+(+x).toPrecision(5)});set();
 $$('.pr label',T).forEach(l=>{const[a,b]=$$('input',l),k=+l.dataset.n-3;a.oninput=()=>{row[k]=+a.value;b.value=+(+a.value).toPrecision(5)};b.onchange=()=>{if(b.value===''||isNaN(b.value))return;row[k]=+b.value;if(row[k]>+a.max)a.max=row[k];if(row[k]<+a.min)a.min=row[k];a.value=row[k]}});
 const ts=$('#ts',T);if(ts)ts.onchange=()=>{row=[...v.rows[ts.value]];set();if(!pit)note()};
 const say=(t,e)=>{const m=$('#tm');if(m){m.textContent=t;m.classList.toggle('er',!!e)}};
 const code=()=>src().replace(/<CsScore>[\s\S]*<\/CsScore>/,()=>'<CsScore>\n'+v.f.join('\n')+'\n'+v.on.join('\n')+'\nf 0 36000\n</CsScore>');
 function note(m){if(run?.who!=='try'||!run.on)return;const r=[...row];if(m!=null&&pit)r[pit.p-3]=pit2(m);run.cs.inputMessage(`i ${v.i}.${String(uid=uid%89+10).padStart(2,'0')} 0 ${r.join(' ')}`)}
 const tg=$('#tg',T);tg.onclick=()=>run?.who==='try'?stop():start({who:'try',code:code(),need:j.need,btn:tg,say,log:$('#con'),live:1,ready(){const b=$('#t1',T);if(b){b.disabled=false;note()}},done(){const b=$('#t1',T);if(b)b.disabled=true}});
 const t1=$('#t1',T);if(t1)t1.onclick=()=>note();
 T.note=note;if(!pit)return;
 const kb=$('.kbd',T),sm=innerWidth<760,mid=(()=>{const x=row[pit.p-3];return pit.k==='pch'?Math.round((Math.floor(x)-3)*12+(x%1)*100):pit.k==='cps'?Math.round(69+12*Math.log2(Math.max(x,20)/440)):x})(),C0=Math.min(84,Math.max(24,Math.round(mid/12)*12-(sm?0:12)));
 const draw=()=>{const lo=Math.max(0,Math.min(108,C0+oct*12)),N=sm?12:29,wh=[];for(let i=lo;i<=lo+N;i++)if(![1,3,6,8,10].includes(i%12))wh.push(i);const w=100/wh.length,K='awsedftgyhujkol';let h='';for(let i=lo;i<=lo+N;i++){const b=[1,3,6,8,10].includes(i%12),x=wh.filter(q=>q<i).length;h+=`<i class="${b?'bk':'wh'}" data-m="${i}" style="left:${b?x*w-w*.31:x*w}%;width:${b?w*.62:w}%">${sm?'':(K[i-lo]||'').toUpperCase()}</i>`}kb.innerHTML=h;kb.lo=lo};draw();
 $('#to1').onclick=()=>{oct--;draw()};$('#to2').onclick=()=>{oct++;draw()};
 const hit=m=>{const k=$(`.kbd i[data-m="${m}"]`,T);k?.classList.add('dn');setTimeout(()=>k?.classList.remove('dn'),180);if(run?.who!=='try'){tg.click();return}note(m)};T.hit=hit;T.kb=kb;
 let last;kb.onpointerdown=e=>{e.preventDefault();kb.setPointerCapture(e.pointerId);const k=e.target.closest('i');if(k){last=k.dataset.m;hit(+last)}};kb.onpointermove=e=>{if(!e.buttons)return;const k=document.elementFromPoint(e.clientX,e.clientY)?.closest?.('.kbd i');if(k&&k.dataset.m!==last){last=k.dataset.m;hit(+last)}}}
addEventListener('keydown',e=>{const T=$('#tl');if(!T?.hit||run?.who!=='try'||e.repeat||e.metaKey||e.ctrlKey||e.altKey||/^(TEXTAREA|SELECT)$/.test(e.target.tagName)||e.target.type==='number')return;const n='awsedftgyhujkol'.indexOf(e.key.toLowerCase());if(n>=0){e.preventDefault();T.hit(T.kb.lo+n)}});
/* ---- Csound ---- */
const ENG=['https://cdn.jsdelivr.net/npm/@csound/browser@7.0.0/dist/csound.js','https://unpkg.com/@csound/browser@7.0.0/dist/csound.js'];
const engine=()=>import(ENG[0]).catch(()=>import(ENG[1])),smp={};
const sample=n=>smp[n]||=fetch('samples/'+n).then(r=>{if(!r.ok)throw Error(`The soundfile ${n} could not be loaded.`);return r.arrayBuffer()}).then(b=>new Uint8Array(b)).catch(e=>{delete smp[n];throw e});
const files=async(cs,need,code)=>{for(const n of new Set([...need,...[...code.matchAll(/"([\w.]+\.aiff?)"/g)].map(m=>m[1])]))try{await cs.fs.writeFile(n,(await sample(n)).slice())}catch(e){if(need.includes(n))throw e}};
let run=null,wav=null;
const logger=el=>{let q=[],t=0;if(el)el.textContent='';return m=>{q.push(m);t||=setTimeout(()=>{t=0;if(el)el.textContent=(el.textContent+q.join('\n')+'\n').slice(-20000);q=[];if(el)el.scrollTop=1e9},120)}};
async function start(o){hush();if(run)await stop();const me=run=o;o.btn.textContent='Loading';o.say('Csound is loading.');
 try{me.ac=new AudioContext({sampleRate:44100,latencyHint:o.live?'interactive':'playback'});const up=me.ac.resume();const{Csound}=await engine();
  const cs=me.cs=await Csound({audioContext:me.ac,useWorker:false,autoConnect:false,inputChannelCount:0,outputChannelCount:2});await up;if(run!==me)return end(me);
  const log=logger(o.log);cs.on('message',log);await files(cs,o.need,o.code);if(run!==me)return end(me);
  const bad='Csound could not run this code. The console below has the reason.';if(await cs.compileCSD(o.code,1)!==0||await cs.start()!==0){$('#cd')&&($('#cd').open=true);throw Error(bad)}
  const n=await cs.getNode();me.out=me.ac.createGain();me.an=me.ac.createAnalyser();me.an.fftSize=4096;const lim=me.ac.createDynamicsCompressor();lim.threshold.value=-1;lim.ratio.value=20;lim.attack.value=.001;lim.release.value=.1;lim.knee.value=0;
  n.connect(me.out);me.out.connect(me.an);if(o.live){me.out.connect(lim);lim.connect(me.ac.destination)}else me.out.connect(me.ac.destination);
  if(run!==me)return end(me);me.on=1;o.btn.textContent='Stop';o.say(o.live?($('.kbd')?'Play the keys.':'Press Play for each note.'):'Playing.');o.ready?.();
  const fin=()=>run===me&&!o.live&&stop();cs.on('renderEnded',fin);cs.on('realtimePerformanceEnded',fin);scope(me)
 }catch(x){if(run===me){await stop();o.say(x.message||String(x),1)}else end(me)}}
async function end(me){try{me.cs?.removeAllListeners?.();await Promise.race([me.cs?.terminateInstance(),new Promise(r=>setTimeout(r,1500))])}catch{}try{if(me.ac?.state!=='closed')await me.ac?.close()}catch{}}
async function stop(){const me=run;if(!me)return;run=null;me.btn.textContent=me.live?'Start':'Play';me.done?.();me.say(me.live?'Press Start.':'Stopped.');if(me.out)me.out.gain.setTargetAtTime(0,me.ac.currentTime,.02);await new Promise(r=>setTimeout(r,70));await end(me)}
function idle(c){if(!c)return;const g=c.getContext('2d');c.width=c.clientWidth*devicePixelRatio;c.height=c.clientHeight*devicePixelRatio;g.strokeStyle='#ffd21f';g.beginPath();g.moveTo(0,c.height/2);g.lineTo(c.width,c.height/2);g.stroke()}
function scope(me){const a=new Float32Array(2048),f=new Float32Array(2048);const step=()=>{const c=$('#sc');if(run!==me||!c)return idle(c);const q=devicePixelRatio,W=c.width=c.clientWidth*q,H=c.height=c.clientHeight*q,g=c.getContext('2d'),h=W/2-8*q;
 me.an.getFloatTimeDomainData(a);const z=Math.min(6,.9/Math.max(1e-3,a.reduce((m,x)=>Math.max(m,Math.abs(x)),0)));let s=0;while(s<1000&&!(a[s]<=0&&a[s+1]>0))s++;if(s===1000)s=0;g.strokeStyle=g.fillStyle='#ffd21f';g.lineWidth=2*q;g.beginPath();for(let i=0;i<1000;i++)g.lineTo(i/999*h,H/2-a[s+i]*z*H*.46);g.stroke();
 me.an.getFloatFrequencyData(f);const N=2048,T=22050,F=u=>40*400**u;for(let x=0;x<h;x+=4*q){const p=Math.floor(F(x/h)/T*N),e=Math.max(p+1,Math.ceil(F((x+4*q)/h)/T*N));let m=-200;for(let k=p;k<e&&k<N;k++)m=Math.max(m,f[k]);const y=Math.max(0,(m+100)/85)*H;g.fillRect(W-h+x,H-y,3*q,y)}requestAnimationFrame(step)};step()}
/* ---- Save WAV: a 24-bit file, faster than realtime ---- */
const file=(name,b)=>{const a=document.createElement('a');a.href=URL.createObjectURL(b);a.download=name;a.click();setTimeout(()=>URL.revokeObjectURL(a.href),20000)};
async function saveWav(src,need,name,b,say,con){hush();if(run)await stop();let off=0,ac,cs;const ws=[],Wk=self.Worker,t0=Date.now();let no;const gone=new Promise((_,r)=>no=r);gone.catch(()=>{});wav=()=>{off=1;no(Error('Stopped. No WAV file was saved.'))};
 const tick=()=>b.textContent=`Cancel (${Math.round((Date.now()-t0)/1000)} s)`;tick();const clk=setInterval(tick,1000);say('Writing '+name);
 try{ac=new AudioContext({sampleRate:44100});const{Csound}=await Promise.race([engine(),gone]);self.Worker=class extends Wk{constructor(...a){super(...a);ws.push(this)}};
  try{cs=await Promise.race([Csound({audioContext:ac,useWorker:true,useSAB:false,autoConnect:false}),gone])}finally{self.Worker=Wk}
  cs.on('message',logger(con));await cs.setOption('--sample-rate=0');await files(cs,need,src);
  const code=src.replace(/(<CsOptions>)([\s\S]*?)(<\/CsOptions>)/,(_,a,o,z)=>a+'\n'+o.replace(/-odac\S*/g,'')+' -o out.wav -W -3 -m0\n'+z);
  if(await Promise.race([cs.compileCSD(code,1),gone])!==0)throw Error('Csound could not run this code. The console below has the reason.');
  const done=new Promise(ok=>{cs.on('renderEnded',ok);cs.on('realtimePerformanceEnded',ok)});if(await Promise.race([cs.start(),gone])!==0)throw Error('Csound could not start this code. The console below has the reason.');
  await Promise.race([done,gone]);await cs.reset();const w=await cs.fs.readFile('out.wav');if(!w||w.length<100)throw Error('Csound made no sound, so there is no WAV file.');file(name,new Blob([w],{type:'audio/wav'}));say(`Saved ${name}, ${(w.length/1e6).toFixed(1)} MB.`)
 }catch(e){say(e.message||String(e),!off)}
 clearInterval(clk);if(off)ws.forEach(w=>w.terminate());else try{await cs?.terminateInstance()}catch{}try{await ac?.close()}catch{}wav=null;b.textContent='Save WAV'}
/* ---- pages ---- */
let page=null;
async function route(){const h=route.now=location.hash,[,v='',id='']=h.split('?')[0].split('/');wav?.();if(run)stop();hush();
 $$('nav [data-v]').forEach(a=>a.dataset.v===(v==='i'?'':v)?a.setAttribute('aria-current','page'):a.removeAttribute('aria-current'));
 const V={'':browse,map,same,paths,families:fams,drc};
 try{page=v==='i'?await inst(decodeURIComponent(id)):(V[v]||browse)()}catch(e){app.innerHTML='<div class="w hero"><h1>This page did not load</h1><p>Check the connection and try again.</p></div>'}
 const t=$('h1',app)?.textContent;document.title=(t&&t!=='The Csound Catalog'?t+' | ':'')+'The Csound Catalog';mark()}
let first=1;addEventListener('hashchange',()=>{scrollTo(0,0);route().then(()=>app.focus({preventScroll:true}))});route();
self.catalog={get run(){return run},D};
