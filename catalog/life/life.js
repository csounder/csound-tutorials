/* Csound Life: John Conway's cells are born, live and die, and one hears it. Dr.B & Dr.C, December 30, 2026 */
import{$,$$,clamp,r3,mm,say,es,nm,NM,dl,rnd,system,CSD,canvas,at,OUT}from'./core.js';import*as K from'./keys.js';import{follow}from'./follow.js';import{midi}from'./voice.js';
/* figures, in the run length code of the Life community: b dead, o alive, $ next row */
export const FIG={glider:['Glider','It walks','bob$2bo$3o!'],lwss:['Spaceship, light','It flies','bo2bo$o4b$o3bo$4o!'],blinker:['Blinker','It repeats every 2','3o!'],toad:['Toad','It repeats every 2','b3o$3o!'],pulsar:['Pulsar','It repeats every 3','2b3o3b3o2b2$o4bobo4bo$o4bobo4bo$o4bobo4bo$2b3o3b3o2b2$2b3o3b3o2b$o4bobo4bo$o4bobo4bo$o4bobo4bo2$2b3o3b3o!'],penta:['Pentadecathlon','It repeats every 15','2bo4bo2b$2ob4ob2o$2bo4bo!'],rpent:['R-pentomino','Five cells, and more than a thousand generations','b2o$2o$bo!'],acorn:['Acorn','Seven cells. Have patience','bo5b$3bo3b$2o2b3o!'],diehard:['Diehard','It disappears completely after 130','6bob$2o6b$bo3b3o!'],gun:['Glider gun','It sends out a glider every 30','24bo11b$22bobo11b$12b2o6b2o12b2o$11bo3bo4b2o12b2o$2o8bo5bo3b2o14b$2o8bo3bob2o4bobo11b$10bo5bo7bo11b$11bo3bo20b$12b2o!'],block:['Block','It never changes','2o$2o!'],hive:['Beehive','It never changes','b2ob$o2bo$b2o!']};
const rle=s=>{const o=[];let x=0,y=0,n='';for(const c of s){if(/\d/.test(c))n+=c;else{const k=+n||1;n='';if(c==='o'){for(let i=0;i<k;i++)o.push([x+i,y]);x+=k}else if(c==='b')x+=k;else if(c==='$'){y+=k;x=0}}}return o};
const RULES={life:['Life, by Conway','3','23'],high:['HighLife','36','23'],day:['Day and Night','3678','34678'],seeds:['Seeds: nobody survives','2',''],maze:['A maze grows','3','12345'],coral:['Coral','3','45678'],two:['Little boxes','36','125'],rep:['Everything copies itself','1357','1357']};
const SC={penta:['Pentatonic',[0,2,4,7,9]],minorp:['Minor pentatonic',[0,3,5,7,10]],major:['Major',[0,2,4,5,7,9,11]],minor:['Minor',[0,2,3,5,7,8,10]],dorian:['Dorian',[0,2,3,5,7,9,10]],lydian:['Lydian',[0,2,4,6,7,9,11]],whole:['Whole tones',[0,2,4,6,8,10]],hira:['Hirajoshi',[0,2,3,7,8]],octa:['Whole and half',[0,2,3,5,6,8,9,11]],chrom:['All twelve',[0,1,2,3,4,5,6,7,8,9,10,11]],over:['Overtones 8 to 15',[0,2.04,3.86,5.51,7.02,8.41,9.69,10.88]]};
const SZ={s:[48,27],m:[64,36],l:[96,54],xl:[160,90]};
const fresh=()=>({li:1,title:'',by:'',room:.35,vol:1,sz:'m',wrap:1,B:'3',S:'23',c:'',ed:[],sp:4,gens:240,stop:1,sc:'penta',base:36,oct:5,swp:.85,max:8,z:1,L:{b:{on:1,q:{k:'marimba'},v:.7},l:{on:1,q:{k:'vibes'},v:.45},d:{on:0,q:{k:'model'},v:.35},c:{on:0,q:{k:'celesta'},v:.45},w:{on:1,v:.5}}});
let X=null,G=[],POP=[],EV=[],REP=null,W=64,H=36,tool='pen',turn=0,hov=null,down=null;const S_=()=>X.S;
/* cells as text: each row 4 cells to a letter */
const enc=a=>{let o='';for(let i=0;i<a.length;i+=4)o+=((a[i]?8:0)|(a[i+1]?4:0)|(a[i+2]?2:0)|(a[i+3]?1:0)).toString(16);return o.replace(/0+$/,'')},decd=(s,n)=>{const a=new Uint8Array(n);for(let i=0;i<s.length;i++){const v=parseInt(s[i],16)||0;for(let b=0;b<4;b++)if(v>>(3-b)&1&&i*4+b<n)a[i*4+b]=1}return a};
/* one generation */
export function step(a,W,H,wrap,Bm,Sm){const o=new Uint8Array(a.length);for(let y=0;y<H;y++){let u=y-1,d=y+1;if(wrap){u=(u+H)%H;d%=H}for(let x=0;x<W;x++){let l=x-1,r=x+1;if(wrap){l=(l+W)%W;r%=W}const g=(i,j)=>i<0||j<0||i>=W||j>=H?0:a[j*W+i],n=g(l,u)+g(x,u)+g(r,u)+g(l,y)+g(r,y)+g(l,d)+g(x,d)+g(r,d);o[y*W+x]=(a[y*W+x]?Sm:Bm)>>n&1}}return o}
const mask=s=>[...s].reduce((m,c)=>m|1<<+c,0);
function evolve(){const S=S_();[W,H]=SZ[S.sz];const Bm=mask(S.B),Sm=mask(S.S),seen=new Map;let a=decd(S.c,W*H);G=[a];REP=null;const ed={};for(const[g,i]of S.ed)(ed[g]||=[]).push(i);const last=Math.max(0,...S.ed.map(e=>e[0]));for(let g=0;g<S.gens;g++){if(ed[g]){a=Uint8Array.from(a);for(const i of ed[g])a[i]^=1;G[g]=a}if(!REP&&g>=last){const k=enc(a);if(seen.has(k))REP=[seen.get(k),g-seen.get(k),!k];else seen.set(k,g)}if(REP&&S.stop&&g>=REP[0]+Math.max(REP[1]*2,8)+REP[1]){break}a=step(a,W,H,S.wrap,Bm,Sm);G.push(a)}POP=G.map(a=>a.reduce((p,q)=>p+q,0))}
/* from cells to tones */
const T=()=>1/S_().sp,pitch=y=>{const S=S_(),s=SC[S.sc][1],n=Math.round(s.length*S.oct),i=Math.min(n-1,Math.floor((H-1-y)/H*n));return S.base+12*Math.floor(i/s.length)+s[i%s.length]},panx=x=>r3(.08+.84*x/(W-1));
const some=(l,n,r)=>{if(l.length<=n)return l;const o=[];for(let i=0;i<n;i++)o.push(l[Math.floor((i+r())*l.length/n)]);return o};
function tones(){const S=S_(),r=rnd(S.z),dt=T(),L=S.L;EV=[];const add=(k,g,x,y,s,d,key,z)=>EV.push({id:`${k}.${g}.${x}.${y}.${Math.round(key*10)}`,k,g,x,y,s:r3(s),d:r3(d),key,z:r3(z*.56),pan:panx(x)}),off=x=>x/W*dt*S.swp,born=new Int32Array(W*H).fill(-1),run=[];
 for(let g=0;g<G.length;g++){const a=G[g],p=G[g-1],t=g*dt,nb=[],nd=[];for(let i=0;i<a.length;i++){if(a[i]&&!p?.[i]){nb.push(i);born[i]=g}else if(!a[i]&&p?.[i]){nd.push(i);if(g-born[i]>=3)run.push([i,born[i],g])}}
  const uniq=l=>{const m=new Map;for(const i of l){const k=pitch(Math.floor(i/W));if(!m.has(k))m.set(k,i)}return[...m.values()]};
  if(L.b.on&&(g||nb.length)){const l=some(uniq(nb).sort((p,q)=>p%W-q%W),S.max,r),z=L.b.v/Math.sqrt(Math.max(1,l.length/2.5));for(const i of l)add('b',g,i%W,Math.floor(i/W),t+off(i%W),Math.max(.12,dt*1.2),pitch(Math.floor(i/W)),z*(1-.25*r()))}
  if(L.d.on){const l=some(uniq(nd).sort((p,q)=>p%W-q%W),Math.ceil(S.max/2),r),z=L.d.v/Math.sqrt(Math.max(1,l.length/2));for(const i of l)add('d',g,i%W,Math.floor(i/W),t+off(i%W),Math.max(.1,dt*.6),Math.max(24,pitch(Math.floor(i/W))-12),z)}
  /* after Eduardo Miranda: the place of a cell on the board is a chord */
  if(L.c.on&&POP[g]&&g%Math.max(1,Math.round(S.sp/2))===0){let n=Math.floor(r()*POP[g]),i=0;for(;i<a.length;i++)if(a[i]&&!n--)break;const x=i%W,y=Math.floor(i/W),b=S.base+12*Math.floor(S.oct/2)+SC[S.sc][1][g%SC[S.sc][1].length],iv=1+x%12,iw=1+y%12,q=[b,b+iv,b+iv+iw];q.forEach((k,j)=>add('c',g,x,y,t+j*dt*.25*(S.swp?1:0),Math.max(.5,dt*2),k,L.c.v*.7))}}
 for(let i=0;i<W*H;i++)if(G.at(-1)?.[i]&&G.length-born[i]>=3)run.push([i,born[i],G.length]);
 /* a cell that lives longer is a long tone. Not more than `max` at the same time, and no key twice */
 if(L.l.on){run.sort((a,b)=>a[1]-b[1]||(b[2]-b[1])-(a[2]-a[1]));const act=[];for(const[i,g0,g1]of run){for(let j=act.length-1;j>=0;j--)if(act[j][1]<=g0+2)act.splice(j,1);const k=pitch(Math.floor(i/W));if(act.length>=S.max||act.some(q=>q[0]===k))continue;const e=Math.min(g1,g0+2+Math.ceil(6*S.sp));act.push([k,e]);add('l',g0+2,i%W,Math.floor(i/W),(g0+2)*dt+off(i%W),Math.max(.2,(e-g0-2)*dt),k,L.l.v*.75/Math.sqrt(1+act.length*.35))}}
 /* the crowd: one low tone that knows only how many there are */
 if(L.w.on){let g0=0,k0=null;const s=SC[S.sc][1];for(let g=0;g<=G.length;g++){const n=POP[g],k=g<G.length&&n?S.base-12+s[n%s.length]:null;if(g===G.length||(g%Math.max(2,Math.round(S.sp*1.5))===0&&k!==k0)){if(k0!=null)add('w',g0,W>>1,H-1,g0*dt,(g-g0)*dt+.4,Math.max(20,k0),L.w.v*.5);g0=g;k0=k}}}EV.sort((a,b)=>a.s-b.s)}
const DR=`instr 25                             ; the crowd: a low tone for the number of all cells
ihz    = cpsmidinn(p4)
aenv   linsegr 0, .5, 1, max(.05, p3-1.1), 1, .6, 0, .5, 0
a1     vco2 .3, ihz*.997, 12
a2     vco2 .3, ihz*1.004, 12
asig   butterlp a1+a2+poscil:a(.5, ihz), 700
asig   = asig*aenv*p5*.5
${OUT('p6')}
endin`;
const QL=()=>['b','l','d','c'].map(k=>S_().L[k].q),rowE=(e,a,c=0)=>e.k==='w'?`i 25 ${r3(a)} ${r3(Math.max(.1,e.d-c))} ${e.key} ${e.z} .5`:K.row(S_().L[e.k].q,a,Math.max(.05,e.d-c),e.key,e.z,e.pan),ringD=e=>e.k==='w'?.6:K.ringing(S_().L[e.k].q)?.9:.15;
const evs=()=>EV.map(e=>({id:e.id,s:e.s,d:e.d+ringD(e),e,row:(a,c)=>rowE(e,a,c||0)}));
const NMX={b:'the newborn',l:'those who live',d:'those who die',c:'the chord of a cell',w:'the crowd'};
const A={key:'drb-life',ext:'li',name:'my-life',film:'Csound Life',empty:'Nobody lives here yet. Draw some cells.',nums:[...K.nums,25],room:[.82,8000],w:1800,h:1000,fresh,events:evs,end:()=>G.length*T()+1.2,live:()=>K.orc(QL(),1)+'\n\n'+DR,files:async()=>K.files(QL()),
 async restore(){for(const q of QL())await K.restore(q)},csd(){const S=S_(),on=['b','l','d','c'].filter(k=>S.L[k].on);return CSD(S,{what:'Made with Csound Life',room:A.room,extra:`; Rule: born with ${[...S.B].join(', ')||'none'}, survives with ${[...S.S].join(', ')||'none'} neighbors. ${G.length} generations, ${S.sp} in a second\n`,orc:K.orc(on.length?on.map(k=>S.L[k].q):[{k:'marimba'}])+'\n\n'+DR,score:Object.keys(NMX).map(k=>{const l=EV.filter(e=>e.k===k);return l.length?`; ---- ${NMX[k]}\n${l.map(e=>rowE(e,e.s)+`   ; ${k}, generation ${e.g}`).join('\n')}`:''}).filter(Boolean).join('\n\n')+`\n\ni 90 0 ${(A.end()+3).toFixed(2)}   ; the room`})},
 stems:()=>({names:Object.values(NMX),tag:l=>{const m=/; (\w), gen/.exec(l);return m?Object.keys(NMX).indexOf(m[1]):-1}})};
/* ---- the board ---- */
const C1=canvas($('#cv'),()=>X&&A.draw(X.now())),gAt=t=>clamp(Math.floor(t/T()+1e-6),0,G.length-1);
A.paint=(g,w,h,t,plain)=>{const gi=gAt(t??X?.head??0),a=G[gi];if(!a)return;const c=Math.min(w/W,h/H),ox=(w-c*W)/2,oy=(h-c*H)/2,p=G[gi-1],o=G[gi-3],f=t==null?1:(t/T())%1;g.fillStyle='#10131f';g.fillRect(0,0,w,h);g.fillStyle='#171b2c';g.fillRect(ox,oy,c*W,c*H);if(c>7){g.strokeStyle='#222840';g.lineWidth=1;g.beginPath();for(let x=0;x<=W;x++){g.moveTo(ox+x*c,oy);g.lineTo(ox+x*c,oy+H*c)}for(let y=0;y<=H;y++){g.moveTo(ox,oy+y*c);g.lineTo(ox+W*c,oy+y*c)}g.stroke()}const r=c*.24,live=t!=null&&(X.play||plain);
 for(let k=6;k>0;k--){const q=G[gi-k];if(!q)continue;g.fillStyle=`rgba(120,140,220,${.05*(7-k)*.6})`;for(let i=0;i<q.length;i++)if(q[i]&&!a[i])g.fillRect(ox+i%W*c+1,oy+Math.floor(i/W)*c+1,c-2,c-2)}
 for(let i=0;i<a.length;i++)if(a[i]){const nw=gi&&!p[i],old=o&&o[i]&&p[i];g.fillStyle=nw?'#ffd21f':old?'#5f8dff':'#5fe0a0';g.beginPath();g.roundRect(ox+i%W*c+.6,oy+Math.floor(i/W)*c+.6,c-1.2,c-1.2,r);g.fill()}
 if(live)for(const e of EV){if(e.s>t+.02)break;if(t<e.s+Math.min(e.d,.22)&&e.k!=='w'){const u=1-(t-e.s)/.22,x=ox+(e.x+.5)*c,y=oy+(e.y+.5)*c;g.strokeStyle={b:'#fff',l:'#9db8ff',d:'#ff7a6b',c:'#d9a5ff'}[e.k];g.globalAlpha=Math.max(0,u);g.lineWidth=Math.max(1.5,c*.16);g.beginPath();g.arc(x,y,c*(.7+1.4*(1-u)),0,7);g.stroke();g.globalAlpha=1}}
 if(!plain&&hov&&!live){g.fillStyle='#ffffff66';for(const[x,y]of ghost(hov))g.fillRect(ox+x*c+1,oy+y*c+1,c-2,c-2)}g.fillStyle='#fffdf6cc';g.font=`600 ${Math.round(clamp(h/38,12,26))}px Archivo,Arial`;g.textAlign='left';g.textBaseline='alphabetic';g.fillText(`Generation ${gi}, ${POP[gi]} ${POP[gi]===1?'cell':'cells'}`,ox+10,oy+c*H-10);return{c,ox,oy}};
let geo={};A.draw=t=>{if(!C1.w||!G.length)return;geo=A.paint(C1.g,C1.w,C1.h,X.play||t>0?t:null);$('#n').textContent=X.play?mm(t):`${EV.length} tones, ${mm(A.end())}`;curve(t)};
const C2=canvas($('#pop'),()=>X&&curve(X.now()));function curve(t){const{g,w,h}=C2;if(!w||!POP.length)return;const m=Math.max(1,...POP);g.clearRect(0,0,w,h);g.fillStyle='#5f8dff44';g.strokeStyle='#5f8dff';g.lineWidth=2;g.beginPath();g.moveTo(0,h);POP.forEach((p,i)=>g.lineTo(i/Math.max(1,POP.length-1)*w,h-3-p/m*(h-8)));g.lineTo(w,h);g.fill();g.stroke();for(const[q]of S_().ed){g.fillStyle='#d63b2f';g.fillRect(q/Math.max(1,POP.length-1)*w-1,h-7,3,7)}g.fillStyle='#d63b2f';g.fillRect(gAt(t)/Math.max(1,POP.length-1)*w-1,0,2.5,h)}$('#pop').onpointerdown=e=>{const[x]=at($('#pop'),e),t=clamp(x/C2.w,0,1)*(G.length-1)*T();if(X.play)X.start(t);else{X.head=t+1e-4;A.draw(X.head)}};
/* ---- drawing, also while it plays ---- */
const spin=(l,k)=>{for(let i=0;i<k%4;i++)l=l.map(([x,y])=>[-y,x]);if(k>3)l=l.map(([x,y])=>[-x,y]);return l},ghost=([x,y])=>{if(tool==='pen')return[[x,y]];const l=spin(rle(FIG[tool][2]),turn),x0=Math.min(...l.map(q=>q[0])),x1=Math.max(...l.map(q=>q[0])),y0=Math.min(...l.map(q=>q[1])),y1=Math.max(...l.map(q=>q[1]));return l.map(([a,b])=>[x+a-Math.round((x0+x1)/2),y+b-Math.round((y0+y1)/2)]).map(([a,b])=>S_().wrap?[(a+W*4)%W,(b+H*4)%H]:[a,b]).filter(([a,b])=>a>=0&&b>=0&&a<W&&b<H)};
const flip=(cells,on)=>{const S=S_(),g=gAt(X.now())+(X.play?1:0),a=G[Math.min(g,G.length-1)],ix=cells.map(([x,y])=>y*W+x).filter(i=>on==null||!!a[i]!==on);if(!ix.length)return;if(!g){const c=decd(S.c,W*H);for(const i of ix)c[i]^=1;S.c=enc(c)}else{for(const i of ix)S.ed.push([g,i]);if(S.ed.length>6000)S.ed.splice(0,S.ed.length-6000);if(S.stop&&g+40>S.gens)S.gens=Math.min(2000,S.gens+80)}later()};
const cell=e=>{const[x,y]=at($('#cv'),e),c=geo.c;return[Math.floor((x-geo.ox)/c),Math.floor((y-geo.oy)/c)]},inn=([x,y])=>x>=0&&y>=0&&x<W&&y<H,cv=$('#cv');
cv.onpointerdown=e=>{const p=cell(e);if(!inn(p))return;cv.setPointerCapture(e.pointerId);X.keep();if(tool==='pen'){const g=gAt(X.now())+(X.play?1:0),on=!G[Math.min(g,G.length-1)][p[1]*W+p[0]];down={on,p};flip([p],on)}else flip(ghost(p),true)};cv.onpointermove=e=>{const p=cell(e);if(down){const[a,b]=down.p,n=Math.max(Math.abs(p[0]-a),Math.abs(p[1]-b));if(!n)return;const l=[];for(let i=1;i<=n;i++){const q=[Math.round(a+(p[0]-a)*i/n),Math.round(b+(p[1]-b)*i/n)];if(inn(q))l.push(q)}down.p=p;flip(l,down.on);return}hov=inn(p)&&e.pointerType==='mouse'?p:null;if(!X.play)A.draw(X.head)};cv.onpointerup=cv.onpointercancel=()=>down=null;cv.onpointerleave=()=>{hov=null;if(!X.play)A.draw(X.head)};
let cur=[10,10];cv.onkeydown=e=>{const m={ArrowLeft:[-1,0],ArrowRight:[1,0],ArrowUp:[0,-1],ArrowDown:[0,1]}[e.key];if(m){e.preventDefault();cur=[(cur[0]+m[0]+W)%W,(cur[1]+m[1]+H)%H];hov=cur;A.draw(X.head)}else if(e.key==='Enter'||e.key===' '){e.preventDefault();X.keep();tool==='pen'?flip([cur]):flip(ghost(cur),true)}else if(e.key==='t'){turn=(turn+1)%8;A.draw(X.head)}};
let pend=0;function later(){if(pend)return;pend=requestAnimationFrame(()=>{pend=0;redo()})}
/* everything again from here. While it plays, the future changes, and the past stays */
function redo(){evolve();tones();if(X.play){const t=X.now();X.play.l=evs().filter(q=>q.s>t-.02||X.play.done.has(q.id)).sort((a,b)=>a.s-b.s)}X.done();info()}
const info=()=>{const S=S_();$('#info').innerHTML=!POP[0]&&!S.ed.length?'':REP?(REP[2]?`In generation ${REP[0]} the last cell has died.`:REP[1]===1?`From generation ${REP[0]} on, nothing moves any more.`:`From generation ${REP[0]} on, everything comes again after ${REP[1]} generations.`):`After ${G.length-1} generations it has not yet come to rest.`};
const ch=(f)=>{X.keep();f();redo()};
A.show=()=>{const S=S_();$('#sz').value=S.sz;$('#wrap2').checked=!!S.wrap;for(const k of['sp','gens','base','oct','swp','max'])$('#'+k).value=S[k];$('#stop2').checked=!!S.stop;$('#sc').innerHTML=Object.entries(SC).map(([k,q])=>`<option value="${k}"${k===S.sc?' selected':''}>${q[0]}</option>`).join('');for(const k in S.L){$('#o-'+k).checked=!!S.L[k].on;$('#v-'+k).value=S.L[k].v}for(const f of FI)f();lab();evolve();tones();rule();info()};
const lab=()=>{const S=S_();$('#sp-t').textContent=`${S.sp} in a second`;$('#gens-t').textContent=S.gens;$('#base-t').textContent=nm(S.base);$('#oct-t').textContent=`${S.oct} octaves`;$('#max-t').textContent=S.max},rule=()=>{const S=S_();for(const[i,k]of[['rb','B'],['rs','S']])$('#'+i).innerHTML=Array.from({length:9},(_,n)=>`<button type="button" data-n="${n}" aria-pressed="${S[k].includes(n)}">${n}</button>`).join('');const f=Object.entries(RULES).find(([,q])=>q[1]===S.B&&q[2]===S.S);$('#rn').textContent=f?f[1][0]:'Your own rule';$$('#rules [data-r]').forEach(b=>b.setAttribute('aria-pressed',f?.[0]===b.dataset.r))};
for(const[i,k]of[['rb','B'],['rs','S']])$('#'+i).onclick=e=>{const b=e.target.closest('[data-n]');if(!b)return;const n=b.dataset.n;if(k==='B'&&n==='0')return say('If cells were born out of nothing, the whole board would be full at once. So 0 is not possible here.',1);ch(()=>{const s=new Set(S_()[k]);s.has(n)?s.delete(n):s.add(n);S_()[k]=[...s].sort().join('')});rule()};$('#rules').innerHTML=Object.entries(RULES).map(([k,q])=>`<button type="button" data-r="${k}">${q[0]}</button>`).join('');$('#rules').onclick=e=>{const b=e.target.closest('[data-r]');if(b){ch(()=>{[,S_().B,S_().S]=RULES[b.dataset.r]});rule()}};
$('#figs').innerHTML=`<button type="button" data-f="pen" aria-pressed="true"><b>Pencil</b><small>Cell by cell</small></button>`+Object.entries(FIG).map(([k,q])=>{const l=rle(q[2]),w=Math.max(...l.map(p=>p[0]))+1,h=Math.max(...l.map(p=>p[1]))+1,m=Math.max(w,h);return`<button type="button" data-f="${k}" aria-pressed="false"><svg viewBox="${-(m-w)/2-.5} ${-(m-h)/2-.5} ${m+1} ${m+1}" aria-hidden="true">${l.map(([x,y])=>`<rect x="${x+.06}" y="${y+.06}" width=".88" height=".88" rx=".2"/>`).join('')}</svg><b>${q[0]}</b><small>${q[1]}</small></button>`}).join('');$('#figs').onclick=e=>{const b=e.target.closest('[data-f]');if(!b)return;tool=b.dataset.f;$$('#figs button').forEach(q=>q.setAttribute('aria-pressed',q===b));say(tool==='pen'?'':'Press on the board, and it lies there. Turn it first, if you like.')};$('#turn').onclick=()=>{turn=(turn+1)%8;say(['As it was.','Turned once.','Turned twice.','Turned three times.','In the mirror.','In the mirror, turned once.','In the mirror, turned twice.','In the mirror, turned three times.'][turn])};
const fillWith=(f)=>ch(()=>{const S=S_(),a=new Uint8Array(W*H);f(a);S.c=enc(a);S.ed=[];X.head=0;S.z=1+Math.floor(Math.random()*9999)});$('#rnd').onclick=()=>fillWith(a=>{const d=+$('#den').value,m=$('#sym').value;for(let y=0;y<H;y++)for(let x=0;x<W;x++){const u=m!=='0'?Math.min(x,W-1-x):x,v=m==='4'?Math.min(y,H-1-y):y;if(u!==x||v!==y)a[y*W+x]=a[v*W+u];else a[y*W+x]=Math.random()<d?1:0}if(m!=='0')for(let y=0;y<H;y++)for(let x=0;x<W;x++){const u=Math.min(x,W-1-x),v=m==='4'?Math.min(y,H-1-y):y;a[y*W+x]=a[v*W+u]}});$('#clr').onclick=()=>{ch(()=>{const S=S_();S.c='';S.ed=[];X.head=0});if(X.play)X.halt(1)};
const pic=(im,dark)=>{const c=document.createElement('canvas');c.width=W;c.height=H;const g=c.getContext('2d',{willReadFrequently:true});g.fillStyle='#fff';g.fillRect(0,0,W,H);const s=Math.min(W/im.width,H/im.height)*.96;g.imageSmoothingQuality='high';g.drawImage(im,(W-im.width*s)/2,(H-im.height*s)/2,im.width*s,im.height*s);const d=g.getImageData(0,0,W,H).data,l=[];for(let i=0;i<W*H;i++)l.push(d[i*4]*.3+d[i*4+1]*.59+d[i*4+2]*.11);const th=dark??[...l].sort((a,b)=>a-b)[Math.floor(W*H*.3)];fillWith(a=>l.forEach((v,i)=>a[i]=v<Math.min(th,235)?1:0))};
$('#name').onclick=()=>{const t=$('#word').value.trim().slice(0,16);if(!t)return say('Write a name first.',1);const c=document.createElement('canvas');let fs=60;const g=c.getContext('2d');g.font=`700 ${fs}px Arial`;c.width=Math.ceil(g.measureText(t).width)+4;c.height=52;const q=c.getContext('2d');q.fillStyle='#fff';q.fillRect(0,0,c.width,c.height);q.fillStyle='#000';q.font=`700 ${fs}px Arial`;q.fillText(t,2,48);pic(c,128);say(`${t} is alive.`)};$('#img').onchange=async e=>{const f=e.target.files[0];e.target.value='';if(!f)return;try{pic(await createImageBitmap(f));say('The dark parts of your picture are alive now.')}catch{say('This picture could not be opened.',1)}};
$('#rlef').onchange=async e=>{const f=e.target.files[0];e.target.value='';if(!f)return;try{const t=(await f.text()).split('\n').filter(l=>!/^#|^x\s*=/.test(l.trim())).join('').replace(/\s/g,'');if(!/!/.test(t))throw 0;const l=rle(t.slice(0,t.indexOf('!'))),w=Math.max(...l.map(p=>p[0]))+1,h=Math.max(...l.map(p=>p[1]))+1;if(w>160||h>90)return say(`This figure is ${w} times ${h} cells large. The largest board has 160 times 90.`,1);X.keep();if(w>W||h>H){S_().sz=w<=96&&h<=54?'l':'xl';[W,H]=SZ[S_().sz]}const a=new Uint8Array(W*H);for(const[x,y]of l)a[(y+((H-h)>>1))*W+x+((W-w)>>1)]=1;S_().c=enc(a);S_().ed=[];X.head=0;A.show();X.done();say('The figure lies on the board.')}catch{say('This is not a file in the RLE format.',1)}};
for(const k of['sp','gens','base','oct','swp','max'])$('#'+k).oninput=()=>{const g=X.now()/T();S_()[k]=+$('#'+k).value;lab();clearTimeout(later.t);later.t=setTimeout(()=>{X.keep();if(k==='sp'&&X.play){redo();X.start(g*T())}else{if(k==='sp')X.head=g*T();redo()}},160)};$('#sc').onchange=()=>ch(()=>S_().sc=$('#sc').value);$('#wrap2').onchange=()=>ch(()=>S_().wrap=$('#wrap2').checked?1:0);$('#stop2').onchange=()=>ch(()=>S_().stop=$('#stop2').checked?1:0);
$('#sz').onchange=()=>ch(()=>{const S=S_(),[w,h]=[W,H],a=decd(S.c,w*h);S.sz=$('#sz').value;[W,H]=SZ[S.sz];const b=new Uint8Array(W*H),dx=(W-w)>>1,dy=(H-h)>>1;for(let y=0;y<h;y++)for(let x=0;x<w;x++)if(a[y*w+x]&&x+dx>=0&&y+dy>=0&&x+dx<W&&y+dy<H)b[(y+dy)*W+x+dx]=1;S.c=enc(b);S.ed=[]});
for(const k of['b','l','d','c','w']){$('#o-'+k).onchange=()=>ch(()=>S_().L[k].on=$('#o-'+k).checked?1:0);$('#v-'+k).oninput=()=>{S_().L[k].v=+$('#v-'+k).value;clearTimeout(later.t);later.t=setTimeout(redo,150)}}
$('#one').onclick=()=>{if(X.play)X.halt();const g=gAt(X.head)+1;if(g>=G.length)return say('Here it ends.');X.head=g*T()+1e-4;A.draw(X.head);X.hear(()=>EV.filter(e=>e.g===g&&e.k!=='w'&&e.k!=='l').map(e=>rowE(e,Math.max(0,e.s-g*T()))).join('\n'),'')};
$('#rle').onclick=()=>{const a=G[gAt(X.now())];let o='';for(let y=0;y<H;y++){let r='',i=0;while(i<W){let j=i;while(j<W&&!!a[y*W+j]===!!a[y*W+i])j++;if(j<W||a[y*W+i])r+=(j-i>1?j-i:'')+(a[y*W+i]?'o':'b');i=j}o+=r+'$'}o=o.replace(/\$+$/,'')+'!';dl(X.fn('.rle'),`#N ${S_().title||'From Csound Life'}\nx = ${W}, y = ${H}, rule = B${S_().B}/S${S_().S}\n${o.replace(/\$\$+/g,m=>m.length+'$').match(/.{1,70}/g).join('\n')}\n`,'text/plain');say(`Saved: ${X.fn('.rle')}. Other programs for Life read this, too.`)};
$('#mid').onclick=()=>{if(!X.some())return;dl(X.fn('.mid'),new Blob([midi(EV.map(e=>({s:e.s,d:e.d,key:Math.round(e.key),loud:clamp(e.z*1.2,.1,1),ch:'bldcw'.indexOf(e.k)})),60)],{type:'audio/midi'}));say(`Saved: ${X.fn('.mid')}. Each of the five players has a channel of its own.`)};
/* Life that Csound itself computes */
const self1=()=>{const S=S_(),a=G[0],l=[];for(let i=0;i<a.length;i++)if(a[i])l.push(i);const s=SC[S.sc][1];return`<CsoundSynthesizer>
; ${S.title||'Life'}${S.by?', by '+S.by:''}. Here Csound itself plays the Game of Life: no generation is written down in this file
; From Csound Life, Dr.B's Csound Instrument Library
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 64
nchnls = 2
0dbfs  = 1

seed 0
giW    = ${W}                          ; cells from left to right
giH    = ${H}                          ; and from top to bottom
giNow  ftgen 0, 0, -giW*giH, -2, 0     ; who lives
giNext ftgen 0, 0, -giW*giH, -2, 0     ; who will live
giSeed ftgen 0, 0, -${Math.max(1,l.length)}, -2, ${(l.length?l:[0]).join(', ')}
giBorn ftgen 0, 0, -9, -2, ${Array.from({length:9},(_,n)=>S.B.includes(n)?1:0).join(', ')}   ; born with 0, 1, 2 ... 8 neighbors?
giStay ftgen 0, 0, -9, -2, ${Array.from({length:9},(_,n)=>S.S.includes(n)?1:0).join(', ')}   ; survives with 0, 1, 2 ... 8 neighbors?
giScale ftgen 0, 0, -${s.length}, -2, ${s.join(', ')}
gaRoom init 0

instr 1                              ; the board
indx   = 0
while indx < ftlen(giSeed) do
       tableiw 1, table(indx, giSeed), giNow
indx   = indx+1
od
kgen   init 0
if metro(${S.sp}) == 1 then
 kborn = 0
 kall  = 0
 ky    = 0
 while ky < giH do
  kx   = 0
  while kx < giW do
   kn  = 0                           ; count the eight neighbors
   kj  = -1
   while kj < 2 do
    ki = -1
    while ki < 2 do
     if ki != 0 || kj != 0 then
      kn += table:k(((ky+kj+giH) % giH)*giW+(kx+ki+giW) % giW, giNow)
     endif
     ki += 1
    od
    kj += 1
   od
   kme  table ky*giW+kx, giNow
   knew = (kme == 1 ? table:k(kn, giStay) : table:k(kn, giBorn))
        tablew knew, ky*giW+kx, giNext
   kall += knew
   if knew == 1 && kme == 0 && kborn < ${S.max} then      ; somebody is born: a tone
    kborn += 1
    kdeg = int((giH-1-ky)/giH*${Math.round(s.length*S.oct)})
    kkey = ${S.base}+12*int(kdeg/${s.length})+table:k(kdeg % ${s.length}, giScale)
        event "i", 2, kx/giW*${r3(T()*S.swp)}, 1.2, kkey, .09, .1+.8*kx/giW
   endif
   kx  += 1
  od
  ky   += 1
 od
        tablecopy giNow, giNext
 kgen  += 1
        printks "generation %d: %d cells\\n", 0, kgen, kall
endif
endin

instr 2                              ; a small wooden tone
ihz    = cpsmidinn(p4)
aenv   expseg .001, .004, 1, p3-.004, .001
asig   = poscil:a(.7, ihz)+poscil:a(.3*expon:a(1, .15, .001), ihz*3.93)
asig   = asig*aenv*p5
aL, aR pan2 asig, p6
       outs aL, aR
gaRoom = gaRoom+asig*.3
endin

instr 99
aL, aR reverbsc gaRoom, gaRoom, .84, 8000
       outs aL, aR
gaRoom = 0
endin
</CsInstruments>
<CsScore>
i 1  0 ${Math.ceil(G.length*T())}
i 99 0 ${Math.ceil(G.length*T())+4}
</CsScore>
</CsoundSynthesizer>
`};$('#selfc').onclick=()=>{if(!X.some())return;dl(X.fn('-computes-itself.csd'),self1(),'text/plain');say('Saved. In this file, Csound counts the neighbors itself.')};$('#selfl').onclick=()=>{const p=$('#selfp');p.hidden=!p.hidden;p.textContent=self1();$('#selfl').textContent=p.hidden?'Read it':'Close it'};
const place=(sz,l)=>{const[w,h]=SZ[sz],a=new Uint8Array(w*h);for(const[f,x,y,k]of l)for(const[i,j]of spin(rle(FIG[f][2]),k||0)){const u=(x+i+w)%w,v=(y+j+h)%h;a[v*w+u]=1}return enc(a)};
const PRE={five:{title:'Five Cells',c:()=>place('m',[['rpent',31,16]]),sp:8,gens:1200,sc:'penta',L:{b:{on:1,q:{k:'marimba'},v:.7},l:{on:1,q:{k:'vibes'},v:.4},d:{on:0,q:{k:'model'},v:.35},c:{on:0,q:{k:'celesta'},v:.45},w:{on:1,v:.45}}},gun:{title:'The Glider Gun',c:()=>place('m',[['gun',2,3]]),wrap:0,sp:6,gens:420,sc:'dorian',base:38,swp:.95,stop:0,L:{b:{on:1,q:{k:'model'},v:.75},l:{on:0,q:{k:'vibes'},v:.4},d:{on:0,q:{k:'marimba'},v:.35},c:{on:0,q:{k:'celesta'},v:.45},w:{on:1,v:.5}}},clock:{title:'Clockwork',c:()=>place('m',[['pulsar',6,3],['penta',36,6],['blinker',58,8],['toad',55,24],['pulsar',26,20],['blinker',8,26],['glider',46,18]]),sp:3,gens:260,sc:'hira',base:41,oct:4,swp:.6,L:{b:{on:1,q:{k:'musicbox'},v:.7},l:{on:1,q:{k:'harp'},v:.4},d:{on:1,q:{k:'marimba'},v:.4},c:{on:0,q:{k:'celesta'},v:.45},w:{on:1,v:.4}}},chord:{title:'Every Cell Is a Chord',c:()=>place('m',[['acorn',28,18]]),sp:4,gens:420,sc:'minor',base:40,oct:4,swp:.5,L:{b:{on:0,q:{k:'marimba'},v:.6},l:{on:1,q:{k:'organ'},v:.4},d:{on:0,q:{k:'model'},v:.35},c:{on:1,q:{k:'celesta'},v:.75},w:{on:1,v:.5}}}};
const pre=k=>{const q=PRE[k];X.keep();if(X.play)X.halt(1);X.head=0;X.S={...fresh(),by:X.S.by,...structuredClone({...q,c:0}),c:q.c()};X.all()};$('#pre').onclick=e=>{const b=e.target.closest('[data-p]');if(b){pre(b.dataset.p);X.start(0)}};
X=system(A);follow(X,A,{drums:[4]});const FI=['b','l','d','c'].map(k=>K.menu($('#q-'+k),X,()=>X.S.L[k].q,q=>{X.S.L[k].q=q;redo()}));self.LI={X,A,pre,step,self1,G:()=>G,EV:()=>EV,REP:()=>REP,POP:()=>POP,FIG,rle};
(async()=>{X.S={...fresh(),...structuredClone({...PRE.five,c:0}),c:PRE.five.c()};await X.init();self.LI.ok=1})();
