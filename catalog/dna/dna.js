/* Csound DNA: four letters, read three at a time. Dr.B & Dr.C, December 30, 2026 */
import{$,$$,clamp,r3,mm,say,es,nm,dl,rnd,system,CSD,canvas,at,OUT}from'./core.js';import*as K from'./keys.js';import{follow}from'./follow.js';import{midi}from'./voice.js';import{D}from'./data.js';
const B4='TCAG',AS='FFLLSSSSYY**CC*WLLLLPPPPHHQQRRRRIIIMTTTTNNKKSSRRVVVVAAAADDEEGGGG',STD={},MIT={};[...B4].forEach((a,i)=>[...B4].forEach((b,j)=>[...B4].forEach((c,k)=>STD[a+b+c]=AS[16*i+4*j+k])));Object.assign(MIT,STD,{AGA:'*',AGG:'*',ATA:'M',TGA:'W'});
/* name, how much it likes water (Kyte and Doolittle, 1982), its weight, its family */
const AA={I:['Isoleucine',4.5,113,'o'],V:['Valine',4.2,99,'o'],L:['Leucine',3.8,113,'o'],F:['Phenylalanine',2.8,147,'o'],C:['Cysteine',2.5,103,'s'],M:['Methionine',1.9,131,'o'],A:['Alanine',1.8,71,'o'],G:['Glycine',-.4,57,'s'],T:['Threonine',-.7,101,'p'],S:['Serine',-.8,87,'p'],W:['Tryptophan',-.9,186,'o'],Y:['Tyrosine',-1.3,163,'p'],P:['Proline',-1.6,97,'s'],H:['Histidine',-3.2,137,'b'],E:['Glutamic acid',-3.5,129,'a'],Q:['Glutamine',-3.5,128,'p'],D:['Aspartic acid',-3.5,115,'a'],N:['Asparagine',-3.5,114,'p'],K:['Lysine',-3.9,128,'b'],R:['Arginine',-4.5,156,'b']},ORD=Object.keys(AA),FC={o:'#ffb347',p:'#5fe0a0',a:'#ff7a6b',b:'#7cc0ff',s:'#d9a5ff'},FN={o:'oily, afraid of water',p:'at home in water',a:'acid',b:'alkaline',s:'something special'},LC={A:'#5fe0a0',T:'#ff7a6b',G:'#ffd21f',C:'#7cc0ff'},CP={A:'T',T:'A',G:'C',C:'G',N:'N'};
const SC={penta:['Pentatonic',[0,2,4,7,9]],minorp:['Minor pentatonic',[0,3,5,7,10]],major:['Major',[0,2,4,5,7,9,11]],minor:['Minor',[0,2,3,5,7,8,10]],dorian:['Dorian',[0,2,3,5,7,9,10]],lydian:['Lydian',[0,2,4,6,7,9,11]],hira:['Hirajoshi',[0,2,3,7,8]],whole:['Whole tones',[0,2,4,6,8,10]],chrom:['All twelve',[0,1,2,3,4,5,6,7,8,9,10,11]]};
const RU={bond:['By strength: A and T hold hands twice, G and C three times',{A:[0],T:[1],C:[3],G:[4]}],ohno:['Two tones for each letter, and always the nearer one',{C:[0,1],A:[2,3],G:[4,5],T:[6,7]}]};
const fresh=()=>({dn:1,title:'',by:'',room:.3,vol:1,a:'mt',b:'',at:5903,len:96,mut:[],got:{},sp:2.5,sc:'dorian',base:45,rule:'bond',L:{l:{on:1,q:{k:'marimba'},v:.4},a:{on:1,q:{k:'vibes'},v:.7},b:{on:1,q:{k:'celesta'},v:.65},s:{on:0,q:{k:'harp'},v:.5},g:{on:1,v:.45}}});
let X=null,W=null,EV=[],SEL=null;const S_=()=>X.S,src=k=>D[k]||S_().got[k]||null,rc=s=>[...s].reverse().map(c=>CP[c]||'N').join('');
/* the strand with all that you have changed in it */
function strand(){const S=S_(),q=src(S.a);let s=q.s;for(const[p,t,b]of S.mut)s=t==='sub'?s.slice(0,p)+b+s.slice(p+1):t==='del'?s.slice(0,p)+s.slice(p+1):s.slice(0,p)+b+s.slice(p);return s}
/* where in the second strand is the same place? Small words that both have vote for a distance */
export function align(a,B){const k=11,ix=new Map;for(let i=0;i+k<=a.length;i+=1){const w=a.slice(i,i+k);if(!ix.has(w))ix.set(w,i)}const v=new Map;for(let j=0;j+k<=B.length;j++){const i=ix.get(B.slice(j,j+k));if(i!=null){const d=Math.round((j-i)/12);v.set(d,(v.get(d)||0)+1)}}let o=0,m=0;for(const[d,n]of v){const u=n+(v.get(d-1)||0)+(v.get(d+1)||0);if(u>m){m=u;o=d*12}}if(m<3&&B.length>a.length*2)return null;const b0=Math.max(0,m<3?0:o-40),b=B.slice(b0,b0+a.length+80),n=a.length,l=b.length,H=new Int16Array((n+1)*(l+1)),w=l+1;for(let i=1;i<=n;i++)H[i*w]=-2*i;for(let i=1;i<=n;i++)for(let j=1;j<=l;j++)H[i*w+j]=Math.max(H[(i-1)*w+j-1]+(a[i-1]===b[j-1]?2:-1),H[(i-1)*w+j]-3,H[i*w+j-1]-3);let j=0,bs=-1e9;for(let q=0;q<=l;q++)if(H[n*w+q]>bs){bs=H[n*w+q];j=q}const R=Array(n).fill('-');let i=n,same=0;while(i>0&&j>0){const h=H[i*w+j];if(h===H[(i-1)*w+j-1]+(a[i-1]===b[j-1]?2:-1)){R[i-1]=b[j-1];if(a[i-1]===b[j-1])same++;i--;j--}else if(h===H[(i-1)*w+j]-3)i--;else j--}return{s:R.join(''),same,at:b0}}
const code=q=>q?.mito?MIT:STD,deg=(i,base)=>{const S=S_(),s=SC[S.sc][1],n=s.length;return base+12*Math.floor(i/n)+s[((i%n)+n)%n]};
function build(){const S=S_(),q=src(S.a);if(!q){W=null;EV=[];return}const all=strand(),s=all.slice(S.at,S.at+S.len*3),n=Math.floor(s.length/3),C=code(q),T=1/S.sp;let al=null;if(S.b&&src(S.b))al=align(s.slice(0,n*3),src(S.b).s);const cod=[];for(let i=0;i<n;i++){const c=s.slice(i*3,i*3+3),a=C[c]||'?',o={c,a};if(al){o.cb=al.s.slice(i*3,i*3+3);o.b=/-/.test(o.cb)?'-':(code(src(S.b))[o.cb]||'?')}cod.push(o)}const op=rc(s.slice(0,n*3)),os=[];for(let i=0;i<n;i++)os.push(C[op.slice(i*3,i*3+3)]||'?');W={s,n,cod,al,os,all,T};EV=[];const L=S.L,add=(k,i,t,d,key,z,pan)=>EV.push({id:`${k}.${i}.${Math.round(t*100)}`,k,i,s:r3(t),d:r3(d),key:clamp(key,20,115),z:r3(z),pan});let pr=null;
 const aak=a=>deg(ORD.indexOf(a)*SC[S.sc][1].length*2.6/19|0,S.base+12),aad=a=>T*(.55+(AA[a][2]-57)/129*1.6);
 cod.forEach((o,i)=>{const t=i*T;if(L.l.on)[...o.c].forEach((c,j)=>{const r=RU[S.rule][1][c];if(!r)return;let d=r[0];if(r[1]!=null&&pr!=null&&Math.abs(deg(r[1],0)-pr)<Math.abs(deg(d,0)-pr))d=r[1];const key=deg(d,S.base+24);pr=deg(d,0);add('l',i*3+j,t+j*T/3,T/3*1.1,key,L.l.v*(j?.62:1),.5+(j-1)*.12)});
  const A=AA[o.a],B=o.b&&AA[o.b],df=al&&o.b!==o.a;if(o.a==='*'){if(L.a.on)add('a',i,t,T*3,S.base-12,L.a.v*1.1,.5)}else if(A&&L.a.on)add('a',i,t,aad(o.a),aak(o.a),L.a.v*(o.a==='M'?1.15:.95),al?.25:.5);if(al&&L.b.on){if(B)add('b',i,t+(df?0:.012),aad(o.b),aak(o.b),L.b.v*(df?1.1:.75),.78)}
  if(L.s.on){const z=os[i];if(AA[z])add('s',i,t+T/2,aad(z)*.8,aak(z)-12,L.s.v*.8,.15)}});
 if(L.g.on)for(let i=0;i<n;i+=8){const w=s.slice(i*3,i*3+24),gc=[...w].filter(c=>c==='G'||c==='C').length/Math.max(1,w.length),k=deg(Math.round((gc-.15)*7),S.base-12);add('g',i,i*T,Math.min(8,n-i)*T+.6,k,L.g.v*.5,.4);add('g',i+.5,i*T,Math.min(8,n-i)*T+.6,k+(SC[S.sc][1].includes(7)?7:12),L.g.v*.32,.6)}
 EV.sort((a,b)=>a.s-b.s)}
const DR=`instr 25                             ; the ground: a long low tone
ihz    = cpsmidinn(p4)
aenv   linsegr 0, .7, 1, max(.05, p3-1.5), 1, .8, 0, .5, 0
a1     vco2 .3, ihz*.997, 12
a2     vco2 .3, ihz*1.004, 12
asig   butterlp a1+a2+poscil:a(.5, ihz), 800
asig   = asig*aenv*p5*.5
${OUT('p6')}
endin`,QL=()=>['l','a','b','s'].map(k=>S_().L[k].q),rowE=(e,a,c=0)=>e.k==='g'?`i 25 ${r3(a)} ${r3(Math.max(.2,e.d-c))} ${e.key} ${e.z} ${e.pan}`:K.row(S_().L[e.k].q,a,Math.max(.05,e.d-c),e.key,clamp(e.z,.03,1),e.pan),evs=()=>EV.map(e=>({id:e.id,s:e.s,d:e.d+(e.k==='g'?.6:.6),e,row:(a,c)=>rowE(e,a,c||0)})),NMX={l:'the letters',a:'the protein',b:'the second strand',s:'the other side',g:'the ground'};
const A={key:'drb-dna',ext:'dn',name:'my-strand',film:'Csound DNA',empty:'There is no strand here.',nums:[...K.nums,25],room:[.84,8000],w:1900,h:1000,fresh,events:evs,end:()=>W?W.n*W.T+2.2:0,live:()=>K.orc(QL(),1)+'\n\n'+DR,files:async()=>K.files(QL()),
 async restore(){for(const q of QL())await K.restore(q);build()},csd(){const S=S_(),q=src(S.a),on=['l','a','b','s'].filter(k=>EV.some(e=>e.k===k));return CSD(S,{what:'Made with Csound DNA',room:A.room,extra:`; The strand: ${q.t}, ${q.src||'your own'}, letters ${S.at+1} to ${S.at+W.n*3}${S.b&&W.al?`. Next to it: ${src(S.b).t}`:''}\n; ${W.s.slice(0,W.n*3).match(/.{1,60}/g).join('\n; ')}\n; The protein: ${W.cod.map(c=>c.a).join('').match(/.{1,60}/g).join('\n; ')}\n`,orc:K.orc(on.length?on.map(k=>S.L[k].q):[{k:'marimba'}])+'\n\n'+DR,score:Object.keys(NMX).map(k=>{const l=EV.filter(e=>e.k===k);return l.length?`; ---- ${NMX[k]}\n${l.map(e=>rowE(e,e.s)+`   ; ${k} ${k==='a'?W.cod[e.i].c+' '+W.cod[e.i].a:k==='l'?W.s[e.i]:''}`).join('\n')}`:''}).filter(Boolean).join('\n\n')+`\n\ni 90 0 ${(A.end()+3).toFixed(2)}   ; the room`})},
 stems:()=>({names:Object.values(NMX),tag:l=>{const m=/; (\w) /.exec(l);return m?Object.keys(NMX).indexOf(m[1]):-1}})};
/* ---- the picture ---- */
const C1=canvas($('#cv'),()=>X&&A.draw(X.now()));let geo={};
A.paint=(g,w,h,t,plain)=>{g.fillStyle='#0f1322';g.fillRect(0,0,w,h);if(!W)return;const dx=clamp(w/54,13,30),p=t==null?Math.min(9,w/dx*.3):t/W.T*3,xh=w*.34,X0=i=>xh+(i-p)*dx,yc=h*.72,am=h*.14,ph=i=>i*.6,fs=Math.round(dx*.72),a=Math.max(0,Math.floor(p-xh/dx)-1),z=Math.min(W.n*3,Math.ceil(p+(w-xh)/dx)+1),hd=Math.floor(p/3);geo={dx,xh,p};
 g.fillStyle='#ffffff10';g.beginPath();g.roundRect(X0(hd*3)-dx*.5,h*.04,dx*3,h*.92,14);g.fill();const op=i=>{const d=Math.abs(i-(hd*3+1));return clamp(1-(d-1.5)/7,0,1)};
 for(let back=1;back>=0;back--)for(let i=a;i<z;i++){const o=op(i),c=Math.cos(ph(i)),s=Math.sin(ph(i)),x=X0(i),y1=yc-am*(c*(1-o)+o*.8),y2=yc+am*(c*(1-o)+o*.95),front=s>=0;if(back){g.globalAlpha=.35+.65*(o||Math.abs(c)*.8+.2);g.lineWidth=Math.max(3,dx*.24);const ym=(y1+y2)/2,b=W.s[i],u=o>.3?(y2-y1)*.28*o:0;g.strokeStyle=LC[b]||'#999';g.beginPath();g.moveTo(x,y1);g.lineTo(x,ym-u);g.stroke();g.strokeStyle=LC[CP[b]]||'#999';g.beginPath();g.moveTo(x,ym+u);g.lineTo(x,y2);g.stroke();g.globalAlpha=1}}
 for(const sg of[-1,1]){g.strokeStyle=sg<0?'#e8eefc':'#8a93b8';g.lineWidth=Math.max(3,dx*.2);g.beginPath();for(let i=a-1;i<=z;i+=.25){const o=op(i),c=Math.cos(ph(i)),y=yc+sg*am*(c*(1-o)+o*(sg<0?.8:.95));g[i===a-1?'moveTo':'lineTo'](X0(i),y)}g.stroke()}
 g.textAlign='center';g.textBaseline='middle';const ty=h*.44;for(let i=a;i<z;i++){const x=X0(i),b=W.s[i],on=t!=null&&Math.floor(p)===i;g.fillStyle=LC[b]||'#999';g.font=`800 ${on?Math.round(fs*1.35):fs}px Archivo,Arial`;g.fillText(b,x,ty);if(W.al){const q=W.al.s[i],df=q!==b;if(df){g.fillStyle='#d63b2f';g.beginPath();g.roundRect(x-dx*.46,ty+fs*.75,dx*.92,fs*1.25,4);g.fill()}g.fillStyle=df?'#fff':(LC[q]||'#999')+'99';g.font=`700 ${Math.round(fs*.9)}px Archivo,Arial`;g.fillText(q,x,ty+fs*1.4)}}
 /* the chain of amino acids. What has been read moves up and folds */const ry=h*.24,R=dx*1.05;let px=null,py=null;for(let i=Math.max(0,hd-Math.ceil(xh/dx/1.2)-14);i<Math.min(W.n,Math.ceil(z/3)+1);i++){const o=W.cod[i],f=AA[o.a],past=hd-i,x0=X0(i*3+1),x=past>0?X0(hd*3+1)-(1-Math.exp(-past*.085))*xh*.93-Math.sin(past*.9)*R*.5:x0,y=past>0?ry+Math.sin(past*.55+1)*h*.1*Math.min(1,past/4)-Math.min(past,5)*h*.008:ry,now=past===0;if(past>=0&&px!=null&&past<40){g.strokeStyle='#fffdf688';g.lineWidth=Math.max(2,dx*.13);g.beginPath();g.moveTo(px,py);g.lineTo(x,y);g.stroke()}if(past>=0){px=x;py=y}}
 for(let i=Math.max(0,hd-46);i<Math.min(W.n,Math.ceil(z/3)+1);i++){const o=W.cod[i],f=AA[o.a],past=hd-i,x=past>0?X0(hd*3+1)-(1-Math.exp(-past*.085))*xh*.93-Math.sin(past*.9)*R*.5:X0(i*3+1),y=past>0?ry+Math.sin(past*.55+1)*h*.1*Math.min(1,past/4)-Math.min(past,5)*h*.008:ry,r=R*(f?.62+(f[2]-57)/129*.42:.6)*(past===0?1.28:past<0?.8:1);g.globalAlpha=past<0?.5:Math.max(.12,1-past/46);g.fillStyle=f?FC[f[3]]:'#d63b2f';g.beginPath();o.a==='*'?g.rect(x-r*.8,y-r*.8,r*1.6,r*1.6):g.arc(x,y,r,0,7);g.fill();g.fillStyle='#14162a';g.font=`800 ${Math.round(r*1.05)}px Archivo,Arial`;g.fillText(o.a==='*'?'■':o.a,x,y+1);if(W.al&&o.b!==o.a&&past>-9&&past<=0){g.fillStyle='#ff9a8d';g.font=`700 ${Math.round(r*.9)}px Archivo,Arial`;g.fillText(o.b,x,y+r*1.7)}}g.globalAlpha=1;
 const S=S_(),q=src(S.a);g.textAlign='left';g.textBaseline='alphabetic';g.fillStyle='#fffdf6cc';g.font=`600 ${Math.round(clamp(h/36,12,26))}px Archivo,Arial`;g.fillText(`${q.t}, letter ${S.at+Math.floor(p)+1}`,12,h-12);const c=W.cod[Math.min(W.n-1,hd)];if(c){g.textAlign='right';g.fillText(`${c.c.replace(/T/g,'T')}: ${c.a==='*'?'stop':AA[c.a]?.[0]||'unknown'}`,w-12,h-12)}};
A.draw=t=>{if(!C1.w)return;A.paint(C1.g,C1.w,C1.h,X.play||t>0?t:null);$('#n').textContent=!W?'':X.play?mm(t):`${EV.length} tones, ${mm(A.end())}`;map(t)};
const C2=canvas($('#map'),()=>X&&map(X.now()));function map(t){const{g,w,h}=C2;if(!w||!W)return;const n=W.all.length,S=S_(),q=src(S.a);g.clearRect(0,0,w,h);g.fillStyle='#14162a';g.fillRect(0,0,w,h);if(map.k!==S.a+n+S.mut.length){map.k=S.a+n+S.mut.length;const N=300,l=n/N;map.g=Array.from({length:N},(_,i)=>{const x=W.all.slice(Math.floor(i*l),Math.max(Math.floor(i*l)+12,Math.floor((i+1)*l)));let c=0;for(const b of x)if(b==='G'||b==='C')c++;return c/Math.max(1,x.length)})}g.fillStyle='#5f8dff66';map.g.forEach((v,i)=>g.fillRect(i/300*w,h-6-v*(h-24),w/300+.6,v*(h-24)));for(const[k,a,b]of q.g||[]){g.fillStyle='#ffd21f';g.fillRect(a/n*w,4,Math.max(2,(b-a)/n*w-1),7);if((b-a)/n*w>34){g.font='600 11.5px Archivo,Arial';g.fillText(k,a/n*w+1,23)}}const x=S.at/n*w,y=Math.max(3,W.n*3/n*w);g.strokeStyle='#fff';g.lineWidth=2;g.strokeRect(x,2,y,h-4);if(t>0){g.fillStyle='#ff7a6b';g.fillRect((S.at+t/W.T*3)/n*w-1,0,2.5,h)}}
$('#map').onpointerdown=e=>{const[x]=at($('#map'),e),n=W.all.length,q=src(S_().a);let p=clamp(Math.floor(x/C2.w*n),0,Math.max(0,n-30));const G=(q.g||[]).find(g=>p>=g[1]&&p<g[2]);if(G)p=G[1]+Math.floor((p-G[1])/3)*3;ch(()=>{S_().at=p;X.head=0})};
$('#cv').onpointerdown=e=>{if(X.play||!W)return;const[x]=at($('#cv'),e),i=Math.floor((x-geo.xh)/geo.dx+geo.p+.5);if(i>=0&&i<W.n*3){X.head=(Math.floor(i/3)*3+(i%3)+.01)/3*W.T;SEL=i;tool();A.draw(X.head);const j=Math.floor(i/3);X.hear(()=>EV.filter(v=>v.k!=='g'&&(v.k==='l'?Math.floor(v.i/3)===j:v.i===j)).map(v=>rowE(v,Math.max(0,v.s-j*W.T))).join('\n'),'')}};
const tool=()=>{const S=S_();$('#mu').hidden=SEL==null||!W;if(SEL==null||!W)return;const j=Math.floor(SEL/3),c=W.cod[j];if(!c)return;$('#mu-h').textContent=`Letter ${S.at+SEL+1}: ${W.s[SEL]}`;const f=AA[c.a];$('#mu-t').textContent=`It is in the word ${c.c}. ${c.a==='*'?'This word means: stop.':f?`This word means ${f[0]}, ${FN[f[3]]}.`:''} ${Object.entries(code(src(S.a))).filter(([k,v])=>v===c.a&&k!==c.c).length?`There are ${Object.values(code(src(S.a))).filter(v=>v===c.a).length} words for the same thing.`:'There is no other word for it.'}`;$('#mu-b').innerHTML=[...'ACGT'].map(b=>{const n=c.c.slice(0,SEL%3)+b+c.c.slice(SEL%3+1),a=code(src(S.a))[n];return b===W.s[SEL]?'':`<button type="button" data-b="${b}">Make it ${b}<small>${a===c.a?'nothing changes':a==='*'?'stop':AA[a][0]}</small></button>`}).join('')+'<button type="button" data-b="del">Take this letter away<small>everything after it shifts</small></button><button type="button" data-b="ins">Put a letter in here<small>everything after it shifts</small></button>'};
$('#mu-b').onclick=e=>{const b=e.target.closest('[data-b]')?.dataset.b;if(!b)return;const p=S_().at+SEL,o=W.cod.map(c=>c.a).join('');ch(()=>{S_().mut.push(b==='del'?[p,'del']:b==='ins'?[p,'ins','ACGT'[Math.floor(Math.random()*4)]]:[p,'sub',b])});const n=W.cod.map(c=>c.a).join('');let d=0;for(let i=0;i<Math.min(o.length,n.length);i++)if(o[i]!==n[i])d++;say(d?`${d} of ${n.length} amino acids are different now.`:'The word has changed, but it means the same. Nature forgives this.')};$('#mu0').onclick=()=>ch(()=>S_().mut=[]);
/* ---- the desk ---- */
const ch=f=>{X.keep();f();redo()};function redo(){const T0=W?.T;build();if(X.play){if(W&&T0&&T0!==W.T){const t=X.now()/T0*W.T;X.halt(1);X.head=t;X.done();info();tool();X.start(t);return}const t=X.now();X.play.l=evs().filter(q=>q.s>t-.02||X.play.done.has(q.id)).sort((a,b)=>a.s-b.s)}X.done();info();tool()}
const info=()=>{const S=S_();if(!W)return;const q=src(S.a),st=W.cod.findIndex(c=>c.a==='*'),gc=[...W.s].filter(c=>c==='G'||c==='C').length/Math.max(1,W.s.length);$('#info').innerHTML=`${W.n} words. ${Math.round(gc*100)} % of the letters are G and C. ${st<0?'There is no stop: this could be the inside of a gene.':st===W.n-1?'The only stop is at the very end: this is a whole gene.':`There ${W.cod.filter(c=>c.a==='*').length===1?'is one stop':`are ${W.cod.filter(c=>c.a==='*').length} stops`} inside. Nobody could build a protein out of this.`}${S.b?W.al?` The two strands have ${W.al.same} of ${W.n*3} letters in common, ${Math.round(W.al.same/W.n/3*100)} %. ${W.cod.filter(c=>c.a!==c.b).length} of ${W.n} amino acids are different.`:' In the second strand there is no place that is like this one.':''}${S.mut.length?` You have changed ${S.mut.length} ${S.mut.length===1?'letter':'letters'}.`:''}`;$('#mu0').disabled=!S.mut.length};
const opts=(sel,none)=>(none?`<option value="">${none}</option>`:'')+[...Object.entries(D),...Object.entries(S_().got)].map(([k,q])=>`<option value="${k}"${k===sel?' selected':''}>${es(q.t)}, ${q.s.length.toLocaleString('en-US')} letters</option>`).join('');
A.show=()=>{const S=S_();if(!src(S.a)){S.a='mt';S.at=5903}if(S.b&&!src(S.b))S.b='';$('#a').innerHTML=opts(S.a);$('#b').innerHTML=opts(S.b,'None');for(const k of['len','sp','base'])$('#'+k).value=S[k];$('#sc').innerHTML=Object.entries(SC).map(([k,q])=>`<option value="${k}"${k===S.sc?' selected':''}>${q[0]}</option>`).join('');$('#rule').innerHTML=Object.entries(RU).map(([k,q])=>`<option value="${k}"${k===S.rule?' selected':''}>${q[0]}</option>`).join('');for(const k in S.L){$('#o-'+k).checked=!!S.L[k].on;$('#v-'+k).value=S.L[k].v}for(const f of FI)f();genes();lab();build();info();SEL=null;tool()};
const genes=()=>{const q=src(S_().a);$('#genes').innerHTML=(q.g||[]).map((g,i)=>`<button type="button" data-g="${i}">${es(g[0])}</button>`).join('')+'<button type="button" data-g="orf">Find the longest gene</button>'},lab=()=>{const S=S_();$('#len-t').textContent=`${S.len} words`;$('#sp-t').textContent=`${S.sp} words in a second`;$('#base-t').textContent=nm(S.base)};
$('#genes').onclick=e=>{const b=e.target.closest('[data-g]');if(!b)return;if(b.dataset.g==='orf'){const s=strand(),C=code(src(S_().a));let best=[0,0];for(let f=0;f<3;f++){let a=-1;for(let i=f;i+3<=s.length;i+=3){const x=C[s.slice(i,i+3)];if(a<0&&x==='M')a=i;if(a>=0&&x==='*'){if(i+3-a>best[1])best=[a,i+3-a];a=-1}}}if(!best[1])return say('I find no gene here that begins and ends.',1);ch(()=>{S_().at=best[0];S_().len=clamp(best[1]/3,8,600);X.head=0});lab();$('#len').value=S_().len;return say(`From a start to a stop: ${best[1]/3} words, beginning with letter ${best[0]+1}.`)}const g=src(S_().a).g[+b.dataset.g];ch(()=>{S_().at=g[1];S_().len=clamp(Math.floor((g[2]-g[1])/3),8,600);X.head=0});$('#len').value=S_().len;lab()};
$('#a').onchange=()=>{ch(()=>{const S=S_();S.a=$('#a').value;S.mut=[];const g=src(S.a).g?.[0];S.at=g?g[1]:0;X.head=0;if(S.b===S.a)S.b=''});genes()};$('#b').onchange=()=>ch(()=>S_().b=$('#b').value);let tm=0;for(const k of['len','sp','base'])$('#'+k).oninput=()=>{S_()[k]=+$('#'+k).value;lab();clearTimeout(tm);tm=setTimeout(()=>{X.keep();redo()},180)};$('#sc').onchange=()=>ch(()=>S_().sc=$('#sc').value);$('#rule').onchange=()=>ch(()=>S_().rule=$('#rule').value);for(const k of['l','a','b','s','g']){$('#o-'+k).onchange=()=>ch(()=>S_().L[k].on=$('#o-'+k).checked?1:0);$('#v-'+k).oninput=()=>{S_().L[k].v=+$('#v-'+k).value;clearTimeout(tm);tm=setTimeout(redo,160)}}for(const[i,d]of[['m1',-1],['p1',1]])$('#'+i).onclick=()=>ch(()=>S_().at=clamp(S_().at+d,0,W.all.length-24));
/* ---- strands from elsewhere ---- */
const take=(id,q)=>{const S=S_();q.s=q.s.toUpperCase().replace(/U/g,'T').replace(/[^ACGTN]/g,'');if(q.s.length<24)throw Error('This is too short, or it is not DNA. There are only the letters A, C, G and T.');const cut=q.s.length>60000;q.s=q.s.slice(0,60000);X.keep();const k=Object.keys(S.got);if(k.length>=8)delete S.got[k.find(x=>x!==S.a&&x!==S.b)];S.got[id]=q;S.a=id;S.mut=[];const g=q.g?.[0];S.at=g?g[1]:0;S.len=g?clamp(Math.floor((g[2]-g[1])/3),8,300):Math.min(96,Math.floor(q.s.length/3));if(S.b===id)S.b='';X.head=0;A.show();X.done();say(`${q.t}: ${q.s.length.toLocaleString('en-US')} letters.${cut?' Only the first 60,000 were taken.':''}`)};
const gbk=t=>{const s=(t.split(/^ORIGIN.*$/m)[1]||'').replace(/[^a-zA-Z]/g,''),d=/^DEFINITION\s+([\s\S]*?)\n[A-Z]/m.exec(t)?.[1].replace(/\s+/g,' ')||'',org=/ORGANISM\s+(.*)/.exec(t)?.[1]||'',g=[];for(const m of t.matchAll(/^     CDS +(?:join\()?<?(\d+)\.\.>?(\d+)[\s\S]*?\/(?:gene|product)="([^"]+)"/gm))g.push([m[3].slice(0,18),+m[1]-1,+m[2]]);return{s,t:(d||org).slice(0,70),mito:/mitochondri/i.test(d)?1:0,g:g.slice(0,40)}};
export const fasta=t=>{const m=/^>(.*)$/m.exec(t);return{t:(m?m[1]:'A strand of your own').slice(0,60),s:(m?t.slice(m.index+m[0].length).split(/^>/m)[0]:t),g:[]}};
const net=async id=>{const u=encodeURIComponent(id);say(`${id} is on its way from the library in Bethesda.`);let t='';try{const r=await fetch(`https://eutils.ncbi.nlm.nih.gov/entrez/eutils/efetch.fcgi?db=nuccore&id=${u}&rettype=gb&retmode=text`);t=r.ok?await r.text():''}catch{}if(/^ORIGIN/m.test(t)){const q=gbk(t);q.src=id;return q}try{const r=await fetch(`https://www.ebi.ac.uk/ena/browser/api/fasta/${u}`);if(r.ok){const q=fasta(await r.text());q.src=id;return q}}catch{}throw Error(`${id} did not come. Is the number right, and are you online?`)};
const FAM=[['NM_000207','Insulin, human'],['NM_000518','Hemoglobin, human'],['M62653','The jellyfish that glows green'],['NM_014491','FOXP2, a gene that one needs to speak'],['NM_022817','PER2, a gene of the inner clock'],['V00882','Hemoglobin, rabbit'],['NC_001416','Virus lambda'],['X56734','A clover']];$('#fam').innerHTML=FAM.map(([k,t])=>`<button type="button" data-n="${k}">${t}</button>`).join('');const go=async(id,t)=>{const b=$$('#fam button,#acc-g');b.forEach(x=>x.disabled=true);try{const q=await net(id);if(t)q.t=t;take('n:'+id,q)}catch(e){say(e.message,1)}b.forEach(x=>x.disabled=false)};$('#fam').onclick=e=>{const b=e.target.closest('[data-n]');if(b)go(b.dataset.n,b.textContent)};$('#acc-g').onclick=()=>{const v=$('#acc').value.trim();if(!/^[A-Za-z]{1,4}_?\d{4,9}(\.\d+)?$/.test(v))return say('A number looks like this: NM_000207, or M62653.',1);go(v)};
$('#own-g').onclick=()=>{try{take('o:'+Date.now()%1e6,fasta($('#own').value))}catch(e){say(e.message,1)}};$('#file').onchange=async e=>{const f=e.target.files[0];e.target.value='';if(!f)return;try{const t=await f.text(),q=/^ORIGIN/m.test(t)?gbk(t):fasta(t);if(!/^>/m.test(t)&&!/^ORIGIN/m.test(t))q.t=f.name.slice(0,60);take('o:'+Date.now()%1e6,q)}catch(x){say(x.message,1)}};
$('#rand').onclick=()=>{const n=W.n*3;let s='';for(let i=0;i<n;i++)s+='ACGT'[Math.floor(Math.random()*4)];take('o:chance',{t:'Pure chance',s,g:[]});say('This strand was made by dice. Compare it with a real one. How many stops do you hear?')};$('#shuf').onclick=()=>{const l=[...W.s];for(let i=l.length-1;i>0;i--){const j=Math.floor(Math.random()*(i+1));[l[i],l[j]]=[l[j],l[i]]}take('o:shuffled',{t:'The same letters, shuffled',s:l.join(''),mito:src(S_().a).mito,g:[]})};
$('#mid').onclick=()=>{if(!X.some())return;dl(X.fn('.mid'),new Blob([midi(EV.map(e=>({s:e.s,d:e.d,key:e.key,loud:clamp(e.z*1.2,.1,1),ch:'labsg'.indexOf(e.k)})),60)],{type:'audio/midi'}));say(`Saved: ${X.fn('.mid')}. Each voice has a channel of its own.`)};$('#fas').onclick=()=>{if(!W)return;dl(X.fn('.fasta'),`>${src(S_().a).t}, letters ${S_().at+1} to ${S_().at+W.n*3}${S_().mut.length?`, ${S_().mut.length} changed`:''}\n${W.s.slice(0,W.n*3).match(/.{1,60}/g).join('\n')}\n`,'text/plain');say(`Saved: ${X.fn('.fasta')}`)};
/* Csound reads the strand itself */
const self1=()=>{const S=S_(),s=W.s.slice(0,Math.min(W.n,400)*3),C=code(src(S.a)),sc=SC[S.sc][1],ks=[];for(let i=0;i<64;i++){const c='ACGT'[i>>4]+'ACGT'[i>>2&3]+'ACGT'[i&3],a=C[c];ks.push(a==='*'?-1:ORD.indexOf(a)*sc.length*2.6/19|0)}return`<CsoundSynthesizer>
; ${S.title||'A strand'}. Csound reads the letters itself, three at a time. ${src(S.a).t}, ${src(S.a).src||'your own strand'}
; From Csound DNA, Dr.B's Csound Instrument Library
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

; the strand: 0 = A, 1 = C, 2 = G, 3 = T
giDNA  ftgen 0, 0, -${s.length}, -2, ${[...s].map(c=>Math.max(0,'ACGT'.indexOf(c))).join(',').replace(/(.{100}[^,]*,)/g,'$1 \\\n             ')}
; the genetic code: for each of the 64 words a step of the scale. -1 means stop
giCode ftgen 0, 0, 64, -2, ${ks.join(',')}
giScale ftgen 0, 0, -${sc.length}, -2, ${sc.join(',')}
gaRoom init 0

instr 1                              ; the ribosome: it goes from word to word
ipos   = p4
i1     table ipos, giDNA
i2     table ipos+1, giDNA
i3     table ipos+2, giDNA
iword  = i1*16+i2*4+i3               ; three letters are one number from 0 to 63
istep  table iword, giCode
if istep >= 0 then
ikey   = ${S.base+12}+12*int(istep/${sc.length})+table(istep % ${sc.length}, giScale)
       event_i "i", 2, 0, 1.4, ikey, .2
else
       event_i "i", 2, 0, 4, ${S.base-12}, .35     ; stop
endif
ilet[] fillarray 0, 7, 9, 2          ; the letters themselves, higher and softer
       event_i "i", 2, 0, .3, ${S.base+24}+ilet[i1], .06
       event_i "i", 2, ${r3(W.T/3)}, .3, ${S.base+24}+ilet[i2], .04
       event_i "i", 2, ${r3(W.T*2/3)}, .3, ${S.base+24}+ilet[i3], .04
if ipos+5 < ftlen(giDNA) then
       event_i "i", 1, ${r3(W.T)}, .1, ipos+3        ; and the next word
endif
endin

instr 2                              ; a bar of metal
aenv   expsegr .001, .003, 1, p3, .001, .1, .001
asig   = poscil:a(.7, cpsmidinn(p4))+poscil:a(expon:a(.3, .4, .001), cpsmidinn(p4)*4)
asig   = asig*aenv*p5
       outs asig, asig
gaRoom = gaRoom+asig*.35
endin

instr 99
aL, aR reverbsc gaRoom, gaRoom, .84, 8000
       outs aL, aR
gaRoom = 0
endin
</CsInstruments>
<CsScore>
i 1  0 .1 0
i 99 0 ${Math.ceil(s.length/3*W.T)+6}
</CsScore>
</CsoundSynthesizer>
`};$('#selfc').onclick=()=>{if(X.some()){dl(X.fn('-reads-itself.csd'),self1(),'text/plain');say('Saved. In this file Csound reads the strand.')}};$('#selfl').onclick=()=>{const p=$('#selfp');p.hidden=!p.hidden;p.textContent=self1();$('#selfl').textContent=p.hidden?'Read it':'Close it'};
const PRE={breath:{title:'Every Breath You Take In',a:'mt',at:5903,len:140,sp:2.5,sc:'dorian',base:45},cousin:{title:'My Cousin in the Forest',a:'mt',b:'or',at:5903,len:150,sp:2,sc:'minorp',base:43,L:{l:{on:0,q:{k:'marimba'},v:.35},a:{on:1,q:{k:'model'},v:.75},b:{on:1,q:{k:'harp'},v:.7},s:{on:0,q:{k:'harp'},v:.5},g:{on:1,v:.5}}},frost:{title:'Against the Frost',a:'co',at:49,len:67,sp:1.6,sc:'hira',base:50,rule:'ohno',L:{l:{on:1,q:{k:'musicbox'},v:.45},a:{on:1,q:{k:'celesta'},v:.8},b:{on:1,q:{k:'celesta'},v:.6},s:{on:1,q:{k:'vibes'},v:.45},g:{on:1,v:.4}}},first:{title:'The First One That Was Read',a:'px',at:1000,len:200,sp:4,sc:'lydian',base:41,L:{l:{on:1,q:{k:'marimba'},v:.5},a:{on:1,q:{k:'marimba'},v:.6},b:{on:1,q:{k:'celesta'},v:.6},s:{on:1,q:{k:'model'},v:.45},g:{on:1,v:.45}}}};
const pre=k=>{X.keep();if(X.play)X.halt(1);X.head=0;X.S={...fresh(),by:X.S.by,got:X.S.got,...structuredClone(PRE[k])};X.all()};$('#pre').onclick=e=>{const b=e.target.closest('[data-p]');if(b){pre(b.dataset.p);X.start(0)}};
$('#code20').innerHTML=ORD.map(k=>`<li><i style="background:${FC[AA[k][3]]}">${k}</i> ${AA[k][0]} <small>${Object.entries(STD).filter(([,v])=>v===k).map(x=>x[0]).join(' ')}</small></li>`).join('');
X=system(A);follow(X,A,{drums:[4]});const FI=['l','a','b','s'].map(k=>K.menu($('#q-'+k),X,()=>X.S.L[k].q,q=>{X.S.L[k].q=q;redo()}));self.DN={X,A,pre,take,fasta,gbk,self1,align,W:()=>W,EV:()=>EV,sel:i=>{SEL=i;tool()}};
(async()=>{X.S={...fresh(),...structuredClone(PRE.breath)};await X.init();self.DN.ok=1})();
