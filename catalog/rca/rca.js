/* Csound RCA: a synthesizer that reads holes in paper. After the RCA Mark II, the machine of Milton Babbitt and Charles Wuorinen. Dr.B & Dr.C, December 30, 2026 */
import{$,$$,clamp,r3,mm,say,es,nm,NM,dl,rnd,system,CSD,canvas,at,OUT}from'./core.js';import{midi}from'./voice.js';import{read}from'./read.js';import*as P from'./punch.js';
const ENV=[[.002,.12,0],[.002,.5,0],[.004,2.6,0],[.01,.1,.8],[.08,.3,.8],[.45,.5,.9],[1.3,1,1],[.002,.06,.28]],WV=['sawtooth','triangle','square','sine','noise'],
TIM=[[0,1400,20,0,0],[0,6000,20,0,0],[1,9000,20,0,0],[2,2600,20,0,0],[4,9000,20,1,0],[0,4000,300,700,1200],[2,7000,200,1000,2600],[0,9000,900,0,0],[3,12000,20,0,0],[1,3000,20,300,0],[0,5000,20,400,1900],[2,12000,1200,0,0],[0,900,20,0,0],[1,12000,500,1500,3300],[4,3000,200,3,7],[2,1200,20,0,0]],
TNAME=['soft','bright','flute-like','hollow','noise with a pitch','a vowel, open','a vowel, narrow','thin','pure','round','reed','glass','dark','bell metal','wind in a pipe','dull wood'];
const fresh=()=>({rc:1,title:'',by:'',room:.12,vol:1.1,ring:0,rfq:170,echo:0,row:'C B♭ E E♭ F♯ A D C♯ G♯ F B G',z:3,len:150,style:'serial',rolls:[P.roll(300)],cur:0,env:ENV.map(x=>[...x]),tim:TIM.map(x=>[...x])});
let X=null,TN=[],LEN=0,pos=0,ch=0,pen={o:3,e:3,t:1,v:12};const R=()=>X.S.rolls[X.S.cur]||X.S.rolls[0],nice=(o)=>nm(24+12*o.o+o.n-1);
function build(){TN=X.S.rolls.map((q,j)=>q.on?[0,1].flatMap(c=>P.tones(q,c,X.S.env).map(t=>({...t,ch:c,j,s:r3(q.at+t.i/q.sp+.05)}))):[]);const u=X.S.rolls.map((q,j)=>{let l=0;q.r.forEach((x,i)=>{if(P.sounds(x[0])||P.sounds(x[1]))l=i+1});return l?q.at+l/q.sp:0});LEN=Math.max(0,...u)}
/* ---- Csound ---- */
const ORC=`instr 48                             ; one channel of the synthesizer
; p4 key, p5 loudness, p6 left and right, p7 growth, p8 decay, p9 what stays, p10 wave, p11 low-pass, p12 high-pass, p13 p14 resonators, p15 key before, p16 glide
ihz    = cpsmidinn(p4)
if p16 > 0 && p15 != p4 then
kcps   expseg cpsmidinn(p15), min(p16, p3), ihz, 1, ihz
else
kcps   = ihz
endif
if p10 == 0 then                     ; the octaver gives a sawtooth ...
asig   vco2 .5, kcps
elseif p10 == 1 then                 ; ... or a triangle
asig   vco2 .8, kcps, 12
elseif p10 == 2 then
asig   vco2 .4, kcps, 10
elseif p10 == 3 then
asig   poscil3 .75, kcps
else                                 ; noise. The resonators give it a pitch
anoi   rand .9
asig   reson anoi, kcps, kcps*.03+4, 2
asig   = asig*.55
endif
asig   butterlp asig, min(p11, 16000)
if p12 > 25 then
asig   butterhp asig, p12
endif
if p10 != 4 && p13 > 25 then         ; two resonators
a1     reson asig, p13, p13*.09, 1
asig   = asig*.4+a1*.55
if p14 > 25 then
a2     reson asig, p14, p14*.09, 1
asig   = asig*.8+a2*.5
endif
endif
if p9 > .001 then
aenv   linsegr 0, p7, 1, p8, p9, 1, p9, .035, 0
else
aenv   expsegr .001, p7, 1, p8, .001, 1, .001, .03, .001
endif
asig   = asig*aenv*p5
${OUT('p6')}
endin`;
const RM=`instr 90                             ; next door, in the tape studio: ring modulation, echo, a room, and out
aL     = gaL
aR     = gaR
amod   poscil 1, gkRfq
aL     = aL*(1-gkRing)+aL*amod*gkRing*1.7
aR     = aR*(1-gkRing)+aR*amod*gkRing*1.7
aeL    init 0
aeR    init 0
aeL    delay aL+aeR*.55, .372        ; the tape goes from one head to the next, and crosses over
aeR    delay aR+aeL*.55, .372
aeL    butterlp aeL, 4200
aeR    butterlp aeR, 4200
aL     = aL+aeL*gkEcho*.8
aR     = aR+aeR*gkEcho*.8
arL, arR reverbsc aL, aR, .8, 6000
aL     = (aL+arL*gkRoom)*gkVol
aR     = (aR+arR*gkRoom)*gkVol
       outs tanh(aL*1.1)*.9, tanh(aR*1.1)*.9
gaL    = 0
gaR    = 0
endin`;
const amp=v=>v?r3(.7*10**((v-15)*1.9/20)):0,rowS=(t,a,k=0)=>{const q=X.S.rolls[t.j],e=X.S.env[t.e],m=X.S.tim[t.t],lo=t.k<48?1.15:t.k>84?.72:1;return`i 48 ${r3(a)} ${r3(Math.max(.03,t.len-k))} ${t.k} ${r3(amp(t.v)*lo)} ${q.pan[t.ch]} ${e.join(' ')} ${m.join(' ')} ${t.from} ${r3(q.gl*.25)}`};
const ev=()=>TN.flatMap(l=>l.map(t=>({id:t.j+'.'+t.ch+'.'+t.i,s:t.s,d:t.len+.05,t,row:(a,c)=>rowS(t,a,c||0)})));
const A={key:'drb-rca',ext:'rc',name:'my-paper-roll',film:'Csound RCA',empty:'There are no holes in the paper yet.',nums:[48],ctl:['room','vol','ring','rfq','echo'],w:2000,h:1400,fresh,events:ev,end:()=>LEN+1.6,live:()=>`gkRing init ${X.S.ring}\ngkRfq  init ${X.S.rfq}\ngkEcho init ${X.S.echo}\n\n${ORC}`,roomCode:RM,
 restore(){build()},csd(){const S=X.S;return CSD(S,{what:'Made with Csound RCA',roomCode:RM,extra:'; Each line of the score is one tone, and each number in it was a group of holes in the paper\n',orc:A.live(),score:S.rolls.map((q,j)=>q.on&&TN[j]?.length?`; ---- roll ${j+1}, ${r3(q.sp)} rows in a second${q.at?`, it begins after ${q.at} seconds`:''}\n${TN[j].map(t=>rowS(t,t.s)+`   ; roll ${j+1}, row ${t.i+1}`).join('\n')}`:'').filter(Boolean).join('\n\n')+`\n\ni 90 0 ${(A.end()+3).toFixed(2)}   ; the tape studio`})},
 stems:()=>({names:X.S.rolls.map((_,j)=>'roll '+(j+1)),tag:l=>{const m=/; roll (\d+)/.exec(l);return m?m[1]-1:-1}})};
/* ---- the paper ---- */
const COL=['#2f74c9','#1f8a5b','#c9711f','#8a3fb0','#b0302a'],C1=canvas($('#cv'),()=>X&&A.draw(X.now()));let geo=null;
const rowAt=(q,t)=>(t-q.at)*q.sp;
function sheetOf(g,q,x0,y0,w,h,p,o){const n=q.r.length,gut=o.gut,cw=(w-gut*2-w*.05)/36,rh=o.rh,mid=w*.05,brush=y0+h*.36,cx=i=>x0+gut+(i>17?mid:0)+(i+.5)*cw,yr=i=>brush+(i-p)*rh;g.save();g.beginPath();g.rect(x0,y0,w,h);g.clip();g.fillStyle='#ece3c8';g.fillRect(x0,y0,w,h);for(let c=0;c<2;c++){let k=0;P.F.forEach(([,b],f)=>{g.fillStyle=COL[f]+'14';g.fillRect(cx(c*18+k)-cw/2,y0,cw*b,h);k+=b})}const a=Math.max(0,Math.floor(p-(brush-y0)/rh)-1),z=Math.min(n,Math.ceil(p+(y0+h-brush)/rh)+1);for(let i=a;i<z;i++){const y=yr(i)+rh/2;if(i%12===0){g.fillStyle='#14162a22';g.fillRect(x0,yr(i),w,1.2);g.fillStyle='#14162a99';g.font=`600 ${Math.max(9,Math.min(13,rh*.85))}px Archivo,Arial`;g.textAlign='right';g.textBaseline='middle';if(gut>18)g.fillText(i+1,x0+gut-5,y)}const on=o.on&&Math.floor(p)===i;for(let c=0;c<2;c++){let v=q.r[i][c],k=0;P.F.forEach(([,b],f)=>{for(let e=0;e<b;e++,k++){const x=cx(c*18+k),hit=v>>(P.OFF[f]+e)&1,r=Math.min(cw*.36,rh*.42);if(hit){g.fillStyle=on?'#ffb300':'#14162a';g.beginPath();g.arc(x,y,on?r*1.25:r,0,7);g.fill()}else if(o.dots){g.fillStyle='#14162a1c';g.beginPath();g.arc(x,y,Math.max(1,r*.28),0,7);g.fill()}}})}}
 /* the brushes */g.fillStyle='#c98a1f';for(let i=0;i<36;i++){g.fillRect(cx(i)-1,brush-9,2,10+rh*.4)}g.fillStyle='#14162a';g.fillRect(x0,brush-13,w,5);if(p<0||p>n){}if(!o.on){g.strokeStyle='#d63b2f';g.lineWidth=2;g.strokeRect(cx(o.ch*18)-cw/2-1,brush,cw*18+2,rh)}
 /* what the columns are worth */if(o.head){const hh=o.head;g.fillStyle='#14162a';g.fillRect(x0,y0,w,hh);for(let c=0;c<2;c++){let k=0;P.F.forEach(([t,b],f)=>{g.fillStyle=['#8ec1ff','#7fe0b0','#ffc083','#dca6ff','#ff9a8d'][f];g.textAlign='left';g.textBaseline='alphabetic';g.font=`700 ${cw<14?9:12.5}px Archivo,Arial`;g.fillText(cw<14?t.slice(0,4):t,cx(c*18+k)-cw/2+1,y0+hh*.42);g.textAlign='center';g.font=`600 ${cw<14?8:11.5}px Archivo,Arial`;for(let e=0;e<b;e++)g.fillText(1<<e,cx(c*18+k+e),y0+hh*.86);k+=b})}}g.restore();return{x0,y0,w,h,cw,rh,gut,mid,brush,p,head:o.head||0}}
A.paint=(g,w,h,t,plain)=>{const L=X.S.rolls.filter(q=>q.on&&q.r.some(x=>x[0]||x[1]));g.fillStyle='#14162a';g.fillRect(0,0,w,h);const k=Math.max(1,L.length),cols=k>2&&w>900?k:k,ww=(w-12*(k+1))/cols;L.forEach((q,j)=>sheetOf(g,q,12+j*(ww+12),12,ww,h-24,t==null?14:rowAt(q,t),{gut:8,rh:Math.max(6,h/60),on:t!=null,dots:ww>500,ch:0,head:ww>420?34:0}))};
A.draw=t=>{if(!C1.w||!X.S.rolls)return;const q=R(),live=X.play;if(live)pos=rowAt(q,t);geo=sheetOf(C1.g,q,0,0,C1.w,C1.h,live?pos:Math.floor(pos),{gut:C1.w<560?4:40,rh:C1.w<560?12:15,on:!!live,dots:1,ch,head:40});const n=TN.reduce((a,l)=>a+l.length,0);$('#n').textContent=live?mm(t):`${n} tones, ${mm(LEN)}`;read1()};
let last='';function read1(){const i=Math.floor(pos),x=R().r[i],o=[0,1].map(c=>{const q=P.dec(x?x[c]:0);return q.n>12?`<b>?</b> a note with the number ${q.n} does not exist`:!q.n||!q.v?'<b>–</b> silence':`<b>${nice(q)}</b> note ${q.n}, octave ${q.o}, envelope ${q.e}, timbre ${q.t}: ${TNAME[q.t]}, volume ${q.v}`}),h=`<div><span>Channel 1</span>${o[0]}</div><div><span>Channel 2</span>${o[1]}</div>`,k=i+h;if(k!==last){last=k;$('#rd').innerHTML=h;$('#rowno').textContent=i+1}}
/* ---- the hand on the paper ---- */
const change=()=>{build();X.done()},go=p=>{pos=clamp(Math.floor(p),0,R().r.length-1);X.head=Math.max(0,R().at+pos/R().sp);A.draw(X.head)};
let dn=null;const cv=$('#cv');cv.onpointerdown=e=>{dn={y:e.clientY,p:pos,m:0,xy:at(cv,e)};cv.setPointerCapture(e.pointerId)};cv.onpointermove=e=>{if(!dn||X.play)return;const d=e.clientY-dn.y;if(Math.abs(d)>7)dn.m=1;if(dn.m)go(dn.p-d/geo.rh)};cv.onpointerup=e=>{const d=dn;dn=null;if(!d||d.m||X.play)return;const[x,y]=d.xy,g=geo;if(y<g.head)return;const i=Math.floor((y-g.brush)/g.rh+g.p),u=x-g.gut,sd=u>g.cw*18+g.mid/2?1:0,k=Math.floor((u-(sd?g.mid:0))/g.cw)-sd*18;if(i<0||i>=R().r.length||k<0||k>17)return go(i);X.keep();ch=sd;R().r[i][sd]^=1<<k;go(i);change();side();hearRow()};cv.onpointercancel=()=>dn=null;cv.addEventListener('wheel',e=>{if(X.play)return;e.preventDefault();cv._w=(cv._w||0)+e.deltaY/22;const s=Math.trunc(cv._w);if(s){cv._w-=s;go(pos+s)}},{passive:false});
cv.onkeydown=e=>{const m={ArrowDown:1,ArrowUp:-1,PageDown:12,PageUp:-12}[e.key];if(m){e.preventDefault();go(pos+m)}else if(e.key==='ArrowLeft'||e.key==='ArrowRight'){e.preventDefault();ch=e.key==='ArrowRight'?1:0;side();A.draw(X.head)}else if(/^[1-9]$/.test(e.key))strike(+e.key-1);else if('0-='.includes(e.key))strike({0:9,'-':10,'=':11}[e.key]);else if(e.key===' '){e.preventDefault();$('#pk-s').click()}else if(e.key==='h')$('#pk-h').click()};
const hearRow=()=>{const x=R().r[Math.floor(pos)]?.[ch];if(!x||!P.sounds(x)||X.play)return;const q=P.dec(x),t={...q,k:P.key(q),from:P.key(q),len:Math.max(.35,Math.min(1.2,X.S.env[q.e][0]+X.S.env[q.e][1])),j:X.S.cur,ch};X.hear(()=>rowS(t,0),'')};
const strike=n=>{X.keep();if(X.play)X.halt();const i=Math.floor(pos),q=R();while(q.r.length<=i+2)q.r.push([0,0]);q.r[i][ch]=n+1|pen.o<<4|pen.e<<7|pen.t<<10|pen.v<<14;hearRow();change();go(i+1)};
$('#pk').innerHTML=NM.map((n,i)=>`<button type="button" data-n="${i}"${n.length>1?' class="bk"':''}>${n}</button>`).join('');$('#pk').onclick=e=>{const b=e.target.closest('[data-n]');if(b)strike(+b.dataset.n)};
$('#pk-s').onclick=()=>{X.keep();const i=Math.floor(pos);R().r[i][ch]=0;change();go(i+1)};$('#pk-h').onclick=()=>{const i=Math.floor(pos);if(!i)return say('Before the first row there is nothing.',1);X.keep();R().r[i][ch]=R().r[i-1][ch];change();go(i+1)};$('#pk-b').onclick=()=>go(pos-1);$('#pk-f').onclick=()=>go(pos+1);$('#pk-c').onclick=()=>{ch=ch?0:1;side();A.draw(X.head)};
for(const k of['o','e','t','v'])$('#p-'+k).onchange=()=>{pen[k]=+$('#p-'+k).value;if(k!=='o'){if(k==='e')panel();if(k==='t')panel()}};
/* ---- the desk ---- */
const side=()=>{$('#pk-c').textContent=`Channel ${ch+1}`};
const panel=()=>{const e=X.S.env[pen.e],m=X.S.tim[pen.t];$('#e-n').textContent=pen.e;$('#t-n').textContent=`${pen.t}, ${TNAME[pen.t]}`;$('#e-a').value=Math.log10(e[0]);$('#e-d').value=Math.log10(e[1]);$('#e-s').value=e[2];$('#t-w').value=m[0];$('#t-l').value=Math.log2(m[1]);$('#t-h').value=Math.log2(Math.max(20,m[2]));$('#t-1').value=m[3]>25?Math.log2(m[3]):6;$('#t-2').value=m[4]>25?Math.log2(m[4]):6;$('#e-t').textContent=`It grows in ${e[0]<.1?Math.round(e[0]*1000)+' ms':e[0].toFixed(2)+' s'}, and falls in ${e[1]<.1?Math.round(e[1]*1000)+' ms':e[1].toFixed(2)+' s'}.`;$('#t-t').textContent=`${WV[m[0]]}, low-pass ${Math.round(m[1])} Hz, high-pass ${Math.round(m[2])} Hz${m[3]>25&&m[0]!==4?`, resonators ${Math.round(m[3])}${m[4]>25?' and '+Math.round(m[4]):''} Hz`:''}`};let tm=0;
const pan=f=>{f();panel();clearTimeout(tm);tm=setTimeout(()=>{change();if(!X.play){const q={n:1,o:4,e:pen.e,t:pen.t,v:13};X.hear(()=>rowS({...q,k:60,from:60,len:Math.max(.5,Math.min(2,X.S.env[pen.e][0]+X.S.env[pen.e][1])),j:X.S.cur,ch},0),'')}},200)};
$('#e-a').oninput=()=>pan(()=>X.S.env[pen.e][0]=r3(10**+$('#e-a').value));$('#e-d').oninput=()=>pan(()=>X.S.env[pen.e][1]=r3(10**+$('#e-d').value));$('#e-s').oninput=()=>pan(()=>X.S.env[pen.e][2]=+$('#e-s').value);$('#t-w').onchange=()=>pan(()=>X.S.tim[pen.t][0]=+$('#t-w').value);for(const[i,j]of[['t-l',1],['t-h',2]])$('#'+i).oninput=()=>pan(()=>X.S.tim[pen.t][j]=Math.round(2**+$('#'+i).value));for(const[i,j]of[['t-1',3],['t-2',4]])$('#'+i).oninput=()=>pan(()=>{const v=+$('#'+i).value;X.S.tim[pen.t][j]=v<6.1?0:Math.round(2**v)});$('#p-0').onclick=()=>{X.keep();X.S.env=ENV.map(x=>[...x]);X.S.tim=TIM.map(x=>[...x]);panel();change()};
const rolls=()=>{const S=X.S;$('#rolls').innerHTML=S.rolls.map((q,j)=>`<div class="ro${j===S.cur?' on':''}"><button type="button" data-g="${j}" aria-pressed="${j===S.cur}">Roll ${j+1}</button><label>Rows in a second <span>${r3(q.sp)}</span><input type="range" data-k="sp" data-j="${j}" min="2" max="40" step=".1" value="${q.sp}"></label><label>It begins after <span>${q.at} s</span><input type="range" data-k="at" data-j="${j}" min="0" max="60" step=".25" value="${q.at}"></label><label>Glide<input type="range" data-k="gl" data-j="${j}" min="0" max="1" step=".01" value="${q.gl}"></label><label class="ck"><input type="checkbox" data-k="on" data-j="${j}"${q.on?' checked':''}> It sounds</label><button type="button" data-x="${j}">Throw it away</button></div>`).join('');$('#ro-n').disabled=S.rolls.length>7};
$('#rolls').onclick=e=>{const b=e.target.closest('button');if(!b)return;if(b.dataset.g!=null){X.S.cur=+b.dataset.g;pos=clamp(rowAt(R(),X.now()),0,R().r.length-1);rolls();A.draw(X.now());return}X.keep();X.S.rolls.splice(+b.dataset.x,1);if(!X.S.rolls.length)X.S.rolls.push(P.roll(240));X.S.cur=Math.min(X.S.cur,X.S.rolls.length-1);pos=0;rolls();redo()};$('#rolls').oninput=e=>{const i=e.target,k=i.dataset.k;if(!k)return;const q=X.S.rolls[i.dataset.j];q[k]=k==='on'?(i.checked?1:0):+i.value;const s=i.parentElement.querySelector('span');if(s)s.textContent=k==='at'?q.at+' s':r3(q.sp);clearTimeout(tm);tm=setTimeout(redo,200)};
const redo=()=>{const p=X.play?X.now():null;change();if(p!=null)X.start(Math.min(p,Math.max(0,LEN-1)))};
$('#ro-n').onclick=()=>{X.keep();X.S.rolls.push(P.roll(240,{sp:R().sp,pan:[[.2,.8],[.65,.35],[.1,.9],[.45,.55]][X.S.rolls.length%4]}));X.S.cur=X.S.rolls.length-1;pos=0;rolls();redo();say('A clean roll. It will sound together with the others.')};$('#ro-l').onclick=()=>{X.keep();for(let i=0;i<96;i++)R().r.push([0,0]);X.done();say(`The roll has ${R().r.length} rows now.`)};
const ED={rv:q=>q.r.reverse(),up:q=>q.r.forEach(x=>{for(const c of[0,1]){const d=P.dec(x[c]);if(d.n>0&&d.n<13){const k=clamp(P.key(d)+1,24,119);x[c]=P.code(k,d.e,d.t,d.v)}}}),inv:q=>{const f=[0,1].map(c=>{const x=q.r.find(x=>P.sounds(x[c]));return x?P.key(P.dec(x[c])):60});q.r.forEach(x=>{for(const c of[0,1]){const d=P.dec(x[c]);if(d.n>0&&d.n<13){let k=2*f[c]-P.key(d);while(k<24)k+=12;while(k>119)k-=12;x[c]=P.code(k,d.e,d.t,d.v)}}})},sw:q=>q.r.forEach(x=>x.reverse()),flip:q=>q.r.forEach(x=>{for(const c of[0,1]){let o=0;for(let b=0;b<18;b++)if(x[c]>>b&1)o|=1<<17-b;x[c]=o}})};$('#ed').onclick=e=>{const b=e.target.closest('[data-e]');if(!b)return;X.keep();ED[b.dataset.e](R());redo();say(b.dataset.e==='flip'?'The paper lies in the machine with the wrong side up. The machine does not mind.':'')};
A.show=()=>{const S=X.S;for(const[k,n,f]of[['o',8,i=>`${i}: from ${nm(24+12*i)}`],['e',8,i=>i],['t',16,i=>`${i}: ${TNAME[i]}`],['v',16,i=>i]])$('#p-'+k).innerHTML=Array.from({length:n},(_,i)=>`<option value="${i}"${i===pen[k]?' selected':''}>${f(i)}</option>`).join('');$('#row').value=S.row;$('#len').value=S.len;$('#len-t').textContent=S.len*2+' rows';$('#style').value=S.style;for(const k of['ring','rfq','echo'])$('#'+k).value=S[k];S.cur=clamp(S.cur,0,S.rolls.length-1);pos=clamp(Math.floor(rowAt(R(),X.head)),0,R().r.length-1);build();side();panel();rolls();quiz()};
/* machines that punch */
const STY={serial:s=>P.serial(P.rowOf(s.row,rnd(s.z*3+1)),s.z,s.len),nested:s=>P.nested(P.rowOf(s.row,rnd(s.z*3+1)),s.z,s.len),slow:s=>P.slow(P.rowOf(s.row,rnd(s.z*3+1)),s.z),bach:()=>P.bach()};
const punch=()=>{X.S.rolls=STY[X.S.style](X.S);X.S.cur=0;pos=0;X.head=0};$('#mk').onclick=()=>{X.keep();if(X.play)X.halt(1);X.S.row=$('#row').value.slice(0,80);X.S.style=$('#style').value;X.S.z=1+Math.floor(Math.random()*9999);punch();X.all();X.start(0)};$('#len').oninput=()=>{X.S.len=+$('#len').value;$('#len-t').textContent=X.S.len*2+' rows'};
$('#file').onchange=async e=>{const f=e.target.files[0];e.target.value='';if(!f)return;try{const q=P.fromFile(await read(f));if(!q.n)throw Error('There are no notes in this file.');X.keep();if(X.play)X.halt(1);X.S.rolls=q.R;X.S.cur=0;pos=0;X.head=0;X.S.title||=f.name.replace(/\.[^.]+$/,'').slice(0,60);X.all();say(`${q.n} notes are holes now, on ${q.R.length} ${q.R.length===1?'roll':'rolls'}.${q.lost?` ${q.lost} notes did not fit: the machine has only two channels on each roll.`:''}`)}catch(x){say(x.message,1)}};
$('#mid').onclick=()=>{if(!X.some())return;dl(X.fn('.mid'),new Blob([midi(TN.flatMap(l=>l.map(t=>({s:t.s,d:Math.max(.05,t.m/X.S.rolls[t.j].sp),key:t.k,loud:.2+.8*t.v/15,ch:t.j*2+t.ch}))),60)],{type:'audio/midi'}));say(`Saved: ${X.fn('.mid')}. Every channel of the machine is a MIDI channel of its own.`)};
$('#rol').onclick=()=>{const q=R(),n=q.r.length,rh=10,cw=16,W=36*cw+90,s=`<svg xmlns="http://www.w3.org/2000/svg" width="${W}" height="${n*rh+60}" viewBox="0 0 ${W} ${n*rh+60}"><rect width="100%" height="100%" fill="#fffdf6"/><g font-family="Arial" font-size="9">`+Array.from({length:Math.ceil(n/12)},(_,i)=>`<text x="4" y="${i*12*rh+39}">${i*12+1}</text><path d="M30 ${i*12*rh+30}H${W-10}" stroke="#ccc"/>`).join('')+'</g>'+q.r.map((x,i)=>[0,1].map(c=>Array.from({length:18},(_,b)=>x[c]>>b&1?`<circle cx="${40+(c*18+b+.5)*cw+(c?20:0)}" cy="${i*rh+35}" r="3.6"/>`:'').join('')).join('')).join('')+'</svg>';dl(X.fn('-roll.svg'),s,'image/svg+xml');say(`Saved: ${X.fn('-roll.svg')}. One can print it, and punch the holes with a needle.`)};
/* can you read holes? */
let Z=null,score=[0,0];const quiz=()=>{const n=1+Math.floor(Math.random()*12),o=2+Math.floor(Math.random()*4);Z={n,o};const b=(v,k)=>Array.from({length:k},(_,i)=>`<i class="${v>>i&1?'h':''}"><small>${1<<i}</small></i>`).join('');$('#qz').innerHTML=`<div class="hs"><span>note</span>${b(n,4)}</div><div class="hs"><span>octave</span>${b(o,3)}</div>`;$('#qk').innerHTML=NM.map((t,i)=>`<button type="button" data-n="${i+1}">${t}</button>`).join('');$('#qa').textContent=score[1]?`${score[0]} of ${score[1]}`:''};$('#qk').onclick=e=>{const b=e.target.closest('[data-n]');if(!b||!Z)return;const ok=+b.dataset.n===Z.n;score[1]++;if(ok)score[0]++;const t={n:Z.n,o:Z.o,e:2,t:9,v:14,k:24+12*Z.o+Z.n-1,len:1.5,j:X.S.cur,ch:0};t.from=t.k;X.hear(()=>rowS(t,0),'');$('#qa').textContent=`${ok?'Yes':'No'}: ${(l=>l.length>1?l.join(' + ')+' = '+Z.n:Z.n)([1,2,4,8].filter(q=>Z.n&q))}, and note number ${Z.n} is ${NM[Z.n-1]}. ${score[0]} of ${score[1]}`;const z=Z;Z=null;setTimeout(()=>{if(!Z){const a=$('#qa').textContent;quiz();$('#qa').textContent=a}},1900)};
const PRE={serial:{title:'Twelve Numbers for Everything',style:'serial',z:8,len:170,room:.1},nested:{title:'Seven Kinds of a Minute',style:'nested',z:5,len:330,row:'A♭ G E♭ B D C F♯ B♭ A E F C♯',room:.22,echo:.12},slow:{title:'What No Hand Can Do',style:'slow',z:4,row:'E F B♭ C♯ G A♭ D B C F♯ E♭ A',room:.3,echo:.3,ring:.12,rfq:93},bach:{title:'An Invention for a Machine',style:'bach',by:'J. S. Bach',room:.1}};
const pre=k=>{X.keep();if(X.play)X.halt(1);const by=X.S.by===PRE.bach.by?'':X.S.by;X.S={...fresh(),by,...structuredClone(PRE[k])};punch();X.all()};$('#pre').onclick=e=>{const b=e.target.closest('[data-p]');if(b){pre(b.dataset.p);X.start(0)}};
A.changed=()=>{};X=system(A);self.RC={X,A,P,pre,PRE,strike,go,get TN(){return TN},get pos(){return pos},get geo(){return geo}};(async()=>{X.S={...fresh(),...structuredClone(PRE.serial)};punch();await X.init();self.RC.ok=1})();
