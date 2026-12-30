/* Csound Serial: your own scale, your own row, and five ways to compose with it. Dr.B & Dr.C, December 30, 2026 */
import{$,$$,clamp,r3,mm,say,es,nm,dl,system,CSD,canvas,at,OUT}from'./core.js';import{sheet}from'./sheet.js';import{midi,recorder}from'./voice.js';import{ORC,LV,GM}from'./band.js';import*as R from'./row.js';
const{NM,mod,PL,CHAR,FN,SO,ST,CS}=R,CO=['#ffd21f','#5fe0a0','#7cc0ff','#ff8a6b'],WAY={ch:['Chamber music','quartet'],tot:['Everything is a series','everything-is-a-series'],dom:['Chords that multiply','chords'],sha:['A player and a shadow','shadow'],snd:['A series of sounds','sounds']},GA={ch:2.2,tot:1.4,dom:1.5,sha:2.6},ROW0=[4,5,1,9,8,10,2,0,11,3,7,6];
const fresh=()=>({se:1,title:'',by:'',room:.28,vol:1,w:'ch',seed:4,steps:R.SCALES.chrom[1],row:[...ROW0],level:4,pl:['vn','cl','vc'],char:'song',bars:24,wide:.8,trans:1,share:0,bpm:{ch:63,tot:88,dom:58,sha:72},tot:{dur:'P',dyn:'P',att:'P',pl:'P'},unit:12,threads:2,parts:[2,4,2,1,3],move:'turn',sunit:.25,slines:3,scyc:2,sstate:'grow',sloud:1,splace:1,ring:1.6,own:0});
let X=null,P=null,sel=null,sw=null,OWN=null;const S_=()=>X.S,W_=()=>S_().w,u_=()=>60/P.bpm/48,SC=()=>R.scale(S_().steps,0),oct=()=>SC().per===12,dn=d=>oct()?NM[mod(SC().c[d],12)]:String(d+1),KEY=d=>{const s=SC();return s.key(d,Math.floor(60/s.per))};
const build=()=>{const S={...S_(),bpm:S_().bpm[S_().w]||60};return S.w==='ch'?R.chamber(S):S.w==='tot'?R.total(S):S.w==='dom'?R.domains(S):S.w==='sha'?R.shadow(S):R.sounds(S)};
/* ---- the staves ---- */
const SP=[[0,0],[0,1],[1,0],[2,-1],[2,0],[3,0],[3,1],[4,0],[5,-1],[5,0],[6,-1],[6,0]],spell=k=>{const[s,a]=SP[mod(k,12)];return[Math.floor(k/12)-1,s,a]},TK={0:'ordinary',1:'pizz.',2:'trem.',9:'overtone',10:'muted'},who=st=>W_()==='sha'?(st?'The shadow':PL[S_().pl[0]][0]):PL[S_().pl[st]]?.[0]||'';
function toQ(p){const bars=[];let T=0;const by=p.cl.map((_,st)=>p.N.filter(n=>n.st===st).sort((a,b)=>a.t-b.t)),was=p.cl.map(()=>0);p.bars.forEach((b,m)=>{const E=T+b.len,s=by.map((L,st)=>{const V=[];let a=T;for(const n of L){if(n.t+n.d<=T)continue;if(n.t>=E)break;const x=Math.max(n.t,T),y=Math.min(n.t+n.d,E);if(x>a)V.push({d:x-a,p:[]});const e={d:y-x,p:n.k.map(spell),n,gr:Math.floor((x-T)/48)};if(n.t<T)e.tb=1;if(n.t+n.d>E)e.tie=1;if(n.t>=T){if(n.sc)e.st=1;if(n.ac)e.ac=1;const k=n.tk||0,tx=[];if(k!==was[st]){tx.push(TK[k]);was[st]=k}if(n.dyn)tx.push(n.dyn);if(n.tx)tx.push(n.tx);if(tx.length)e.tx=tx.join(', ')}V.push(e);a=y}if(a<E)V.push({d:E-a,p:[]});return[V]});bars.push({s,len:b.len,...(m?{}:{num:b.num,den:b.den})});T=E});const S=S_(),b=p.bars[0];return{t:S.title.trim()||WAY[S.w][0],by:S.by.trim(),cl:p.cl,fifths:0,mode:'none',num:b.num,den:b.den,beam:48,bpm:p.bpm,bars}}
/* ---- Csound: the shadow, and twelve sounds in twelve states ---- */
const ORX=`instr 72                             ; the shadow. p4 key, p5 loudness, p6 where it begins and p7 where it ends on a circle around you, in degrees, 0 is in front, p8 instrument, p9 level
aL, aR sfplay3 int(35+70*p5), p4, 1, 1, p8
asig   = (aL+aR)/65536*linseg:a(0, .03, 1, max(p3-.17, .01), 1, .14, 0)*p5*p9*4
kang   line p6, p3, p7
kfront = .5+.5*cos(kang*$M_PI/180)   ; 1 in front, 0 behind you
kpan   = .5+.47*sin(kang*$M_PI/180)
asig   tone asig, 900+5200*kfront    ; what comes from behind is darker
asig   = asig*(.75+.35*kfront)
afar   delay asig, .031+.02*p5       ; and has more of the hall in it
aL, aR pan2 asig, kpan
aX, aY pan2 afar*(.75-.45*kfront), 1-kpan
gaL    = gaL+aL+aX
gaR    = gaR+aR+aY
endin

gifold ftgen 0, 0, 8193, 13, 1, 1, 0, 1, 0, -.6, 0, .5, 0, -.4
giown  ftgen 201, 0, 1024, 2, 0      ; here your own recording can lie
instr 71                             ; a sound. p4 which one, 0 to 11, p5 loudness, p6 left and right, p7 its state, 0 untouched to 11 destroyed, p8 key, p9 1: a piece of your own recording
ihz    = cpsmidinn(p8)
aenv   = linseg:a(0, .003, 1, max(p3-.053, .01), 1, .05, 0)
ilen   = max(p3, .15)
if p9 == 1 then                      ; piece number p4 of twelve
 itab  = 201
 inum  = nsamp(itab)
 kph   line p4/12*inum, p3, p4/12*inum+p3*sr
 a1    tablei interp(kph), itab
 asig  = a1*(kph < min(inum, (p4+1)/12*inum) ? 1 : 0)*1.4
elseif p4 == 0 then                  ; a bell
 a1    poscil expon:a(1, ilen, .01), ihz
 a2    poscil expon:a(.7, ilen*.7, .005), ihz*2.756
 a3    poscil expon:a(.5, ilen*.45, .003), ihz*5.404
 a4    poscil expon:a(.3, ilen*.25, .002), ihz*8.933
 asig  = (a1+a2+a3+a4)*.42
elseif p4 == 1 then                  ; glass
 a0    mpulse .9, 0
 a0    = a0+rand:a(.05)*expon:a(1, .03, .001)
 a1    mode a0, ihz*4.1, 900
 a2    mode a0, ihz*6.7, 700
 a3    mode a0, ihz*9.2, 500
 asig  balance a1+a2*.7+a3*.5, poscil:a(expon:a(.5, ilen, .004), 300)
elseif p4 == 2 then                  ; wood, knocked faster and faster
 krt   expon 4, ilen, 19
 kt    metro krt
 aim   = upsamp(kt)
 a1    mode aim*30, ihz*1.5, 22
 a2    mode aim*22, ihz*3.9, 28
 asig  = (a1+a2)*.007
elseif p4 == 3 then                  ; breath
 anz   rand 1
 kfr   expseg 500, ilen*.4, 2600, ilen*.6, 420
 a1    butterbp anz, kfr, kfr*.35
 asig  = a1*2.1*linseg:a(0, ilen*.45, 1, ilen*.55, 0)
elseif p4 == 4 then                  ; bowed metal
 anz   = rand:a(.06)+poscil:a(.04, ihz*.5)
 a1    mode anz, ihz*2.02, 700
 a2    mode anz, ihz*3.37, 600
 a3    mode anz, ihz*5.61, 500
 asig  balance a1+a2+a3, poscil:a(linseg:a(0, ilen*.6, .42, ilen*.4, 0), 200)
elseif p4 == 5 then                  ; a drum
 a1    poscil expon:a(1, min(ilen, 1.4), .002), expseg:k(ihz*.62, .06, ihz*.3, 5, ihz*.26)
 a2    butterlp rand:a(expon:a(.7, .05, .001)), 1800
 asig  = a1*.95+a2
elseif p4 == 6 then                  ; a plucked string
 a1    pluck 1, ihz, ihz, 0, 1
 asig  = butterlp:a(a1, 3800)*1.5*expon:a(1, ilen*1.6, .02)
elseif p4 == 7 then                  ; a voice on one vowel
 kvb   = poscil:k(.007, 5.2)*linseg:k(0, .35, 1, 1, 1)
 a0    buzz .6, ihz*(1+kvb), int(sr/2.4/ihz), -1
 a1    reson a0, 640, 80, 1
 a2    reson a0, 1080, 100, 1
 a3    reson a0, 2700, 160, 1
 asig  balance a1+a2*.55+a3*.22, poscil:a(linseg:a(0, min(.12, ilen*.3), .5, ilen*.4, .4, ilen*.5, 0), 300)
elseif p4 == 8 then                  ; drops
 kt    dust2 1, 9
 kt    = abs(kt) > 0 ? 1 : 0
 kf    samphold random:k(ihz*3, ihz*9), kt
 kev   init 0
 kev   = kt == 1 ? 1 : kev*.965
 asig  poscil interp(kev)*.75, kf*(1+.3*(1-kev))
elseif p4 == 9 then                  ; gravel
 a0    dust2 .9, expseg:k(20, ilen*.5, 210, ilen*.5, 12)
 a1    butterbp a0, 1900, 1500
 a2    butterbp a0, 520, 300
 asig  = (a1+a2)*17
elseif p4 == 10 then                 ; a distant horn
 kix   linseg 0, ilen*.3, 2.2, ilen*.7, .3
 a1    foscili .55, ihz*.5, 1, 1, kix
 asig  = butterlp:a(a1, 1500)*linseg:a(0, ilen*.2, 1, ilen*.5, .8, ilen*.3, 0)
else                                 ; a wire in the wind
 a0    vco2 .5, ihz*.5*(1+jspline:k(.004, 1, 4))
 a1    moogladder a0, 300+abs(jspline:k(2600, .4, 1.4)), .72
 asig  = a1*3.4*linseg:a(0, ilen*.35, 1, ilen*.65, 0)
endif
asrc   = asig
if p7 == 1 then
 asig  butterlp asig, 700
 asig  = asig*1.5
elseif p7 == 2 then
 asig  butterhp asig, ihz*2
 asig  = asig*2.2
elseif p7 == 3 then
 asig  = asig*(.55+.45*poscil:a(1, linseg:k(5, ilen, 9)))*1.25
elseif p7 == 4 then
 asig  = asig*.8+comb:a(asig*expon:a(1, ilen, .3), 1.4, .19)*.42
elseif p7 == 5 then
 a1    vcomb asig, .28, 1/(ihz*.75), .1
 asig  = asig*.6+a1*.62
elseif p7 == 6 then
 asig  = asig*poscil:a(1, ihz*1.414)*1.45
elseif p7 == 7 then
 kgt   = randh:k(1, 14, 2, 1) > .1 ? 1 : 0
 asig  = asig*interp(port:k(kgt, .003))*1.25
elseif p7 == 8 then
 asig  = tanh(asig*1.4)
 asig  = sin(asig*7)*.42*(1-exp(-6*follow2:a(asrc, .005, .08)))
elseif p7 == 9 then
 asig  = round(fold:a(asig, 9)*7)/7*.9
elseif p7 == 10 then
 adl   = interp(9+abs(jspline:k(7, .7, 3)))
 asig  vdelay3 asig, adl, 40
 asig  = butterlp:a(asig, 3200)*(.55+abs(jspline:k(.7, 6, 14)))*1.2
elseif p7 == 11 then
 kgt   = randh:k(1, 23, 2, 1) > -.15 ? 1 : 0
 a1    = sin(tanh(asig*2)*11)*(1-exp(-7*follow2:a(asrc, .004, .06)))
 a1    = a1*poscil:a(1, ihz*2.63)*interp(port:k(kgt, .002))
 asig  = round(a1*5)/5*.62
endif
asig   = dcblock2(asig)*aenv*p5*.56
asig   clip asig, 0, .85
${OUT('p6')}
endin`;
let gm=null;const bank=()=>gm||=fetch('../samples/'+GM).then(r=>{if(!r.ok)throw Error('The instruments could not be loaded.');return r.arrayBuffer()}).then(b=>new Uint8Array(b)).catch(e=>{gm=null;throw e});
const wavOf=x=>{const n=x.length,b=new DataView(new ArrayBuffer(44+n*2)),w=(o,s)=>[...s].forEach((c,i)=>b.setUint8(o+i,c.charCodeAt(0)));w(0,'RIFF');b.setUint32(4,36+n*2,true);w(8,'WAVEfmt ');b.setUint32(16,16,true);b.setUint16(20,1,true);b.setUint16(22,1,true);b.setUint32(24,44100,true);b.setUint32(28,88200,true);b.setUint16(32,2,true);b.setUint16(34,16,true);w(36,'data');b.setUint32(40,n*2,true);for(let i=0;i<n;i++)b.setInt16(44+i*2,clamp(x[i],-1,1)*32767,true);return new Uint8Array(b.buffer)},own=()=>S_().w==='snd'&&S_().own&&OWN;
const pans=n=>{const w=W_(),k=S_().pl.length;return n.pn!=null?.08+.84*n.pn:k<2||w==='sha'?.5:.2+.6*n.st/(k-1)};
const row1=(k,a,d,z,p=.5,pr=0,tk=0)=>`i 63 ${r3(a)} ${r3(Math.max(.09,d))} ${k} ${r3(z)} ${r3(p)} ${pr} ${tk} ${LV[pr]||1}`;
const rowN=(n,k,a,cut=0)=>{const w=W_(),u=u_();if(w==='snd')return`i 71 ${r3(a)} ${r3(Math.max(.12,n.sd-cut))} ${n.sn} ${r3(n.z)} ${r3(pans(n))} ${n.sy} ${n.k[0]} ${own()?1:0}`;const prog=INS[S_().pl[w==='sha'?0:n.st]],z=clamp(n.z*(n.ac?1.25:1),.04,1.15)*GA[w]/Math.sqrt(1+.35*(P.cl.length-1)),d=n.d*u*(n.sc?.5:n.te?1.02:.96)+.04-cut;return n.a0!=null?`i 72 ${r3(a)} ${r3(Math.max(.09,d))} ${k} ${r3(z)} ${r3(n.a0+(n.a1-n.a0)*Math.min(1,cut/(d+cut)))} ${r3(n.a1)} ${prog} ${LV[prog]||1}`:row1(k,a,d,z,pans(n),prog,n.tk||0)};
const INS={fl:73,ob:68,cl:71,bn:70,hn:60,tp:56,vn:40,va:41,vc:42,vb:11};
const evs=()=>{const u=u_();return P.N.flatMap((n,i)=>n.k.map((k,j)=>({id:i+'.'+j,s:n.t*u,d:(n.sd||n.d*u)+.1,n,k,row:(a,c)=>rowN(n,k,a,c||0)}))).sort((a,b)=>a.s-b.s)},LEN=()=>P.bars.reduce((a,b)=>a+b.len,0),END=()=>P?LEN()*u_()+(W_()==='snd'?3:2.5):0;
const SH=sheet({X:()=>X,Q:()=>{P=build();return W_()==='snd'?null:toQ(P)},inst:()=>[],size:()=>S_().pl.length>3?32:36,foot:'Dr.B\u2019s Csound Instrument Library',click:n=>why(n.e.n),done:()=>{info();X&&X.done()}});
const voices=()=>W_()==='snd'?Array.from({length:S_().slines},(_,i)=>`Line ${i+1}`):P.cl.map((_,i)=>who(i));
const A={key:'drb-serial',ext:'se',name:'my-row',film:'Csound Serial',empty:'There is no piece yet.',nums:[63,71,72],room:[.86,8200],w:1800,h:1000,fresh,events:()=>P?evs():[],end:END,own:()=>own(),live:()=>ORC+'\n\n'+ORX,before:()=>{A.late=1},files:async live=>{const l=live||W_()!=='snd'?[[GM,(await bank()).slice()]]:[];if(own())l.push(['my-sound.wav',wavOf(OWN)]);return l},draw:t=>{if(W_()!=='snd')SH.draw(t);if(C1.w)paint(C1.g,C1.w,C1.h,X.play||t>0?t:null)},paint:(g,w,h,t)=>paint(g,w,h,t),
 csd(){const S=S_(),E=evs(),n=SC().n;let o=W_()==='snd'?ORX.slice(ORX.indexOf('gifold')):W_()==='sha'?ORC+'\n\n'+ORX.slice(0,ORX.indexOf('gifold')).trim():ORC;if(own())o=o.replace(/giown .*\n/,'giown  ftgen 201, 0, 0, 1, "my-sound.wav", 0, 0, 1\n');return CSD(S,{what:`${WAY[S.w][0]}. Made with Csound Serial`,room:A.room,extra:`; The scale, in semitones: ${S.steps}\n; The row: ${S.row.map(dn).join(' ')}\n; Upside down: ${R.form(S.row,'I',0,n).map(dn).join(' ')}\n`,orc:o,score:voices().map((t,st)=>{const x=E.filter(e=>e.n.st===st);let l=-1;return x.length?`; ---- ${t}\n`+x.map(e=>{const c=e.n.lb!==l?`   ; ${P.L[e.n.lb]}`:'';l=e.n.lb;return e.row(e.s)+c}).join('\n'):''}).filter(Boolean).join('\n\n')+`\n\ni 90 0 ${(END()+3).toFixed(2)}   ; the room`})},stems:()=>{const M=new Map(evs().map(e=>[e.row(e.s),e.n.st]));return{names:voices(),tag:l=>M.get(l.replace(/\s*;.*$/,'').trim())??-1}}};
/* ---- the picture ---- */
const C1=canvas($('#pic'),()=>X&&P&&A.draw(X.now()));let GEO=null;const txt=(g,s,x,y,f,c='#fffdf6',al='left')=>{g.font=`600 ${f}px Archivo,Arial`;g.textAlign=al;g.textBaseline='middle';g.fillStyle=c;g.fillText(s,x,y)},RED='#ff5548';
function paint(g,w,h,t){g.save();g.fillStyle='#0b0e1a';g.fillRect(0,0,w,h);GEO=null;if(P){const tt=t==null?null:t/u_(),k=W_();(k==='dom'?pDom:k==='sha'?pSha:k==='snd'?pSnd:pRoll)(g,w,h,tt)}g.restore()}
function pRoll(g,w,h,tt){const T=LEN(),B=P.bars[0].len,SP2=B*(w>700?6:3),t0=clamp((tt??0)-SP2*.3,0,Math.max(0,T-SP2)),K=P.N.map(n=>n.k[0]),lo=Math.min(...K)-2,hi=Math.max(...K)+2,x=t=>w*.02+(t-t0)/SP2*w*.96,y=k=>h*.87-(k-lo)/(hi-lo)*h*.78,f=clamp(h/34,11,20),rh=clamp(h*.78/(hi-lo)*1.5,9,26);g.strokeStyle='#ffffff16';for(let b=Math.floor(t0/B);b*B<=t0+SP2;b++){g.beginPath();g.moveTo(x(b*B),h*.07);g.lineTo(x(b*B),h*.89);g.stroke();if(b*B<T)txt(g,String(b+1),x(b*B)+5,h*.05,f*.8,'#ffffff80')}GEO={x,y,rh,h:[]};const nv=P.cl.length;for(let v=0;v<nv;v++){const L=P.N.filter(n=>n.st===v&&n.t<t0+SP2+B&&n.t+n.d>t0-B);for(let i=1;i<L.length;i++){const a=L[i-1],b=L[i];if((b.no||0)<=(a.no||0))continue;g.strokeStyle=CO[b.c]+'55';g.lineWidth=2;g.beginPath();g.moveTo(x(a.t+a.d),y(a.k[0]));g.lineTo(x(b.t),y(b.k[0]));g.stroke()}for(const n of L){const on=tt!=null&&tt>=n.t&&tt<n.t+n.d,X0=x(n.t),W0=Math.max(4,x(n.t+n.d*(n.sc?.5:.94))-X0),Y=y(n.k[0]),H=rh*(.45+.75*Math.min(1,n.z));g.globalAlpha=on?1:.5+.5*Math.min(1,n.z*1.2);g.fillStyle=on?'#fff':CO[n.c];g.beginPath();g.roundRect(X0,Y-H/2,W0,H,Math.min(H/2,6));g.fill();g.globalAlpha=1;if(n.bad?.length||n===sel){g.strokeStyle=n===sel?'#fff':RED;g.lineWidth=3;g.beginPath();g.roundRect(X0-4,Y-H/2-4,W0+8,H+8,8);g.stroke()}if(n.no&&W0>13)txt(g,String(n.no),X0+W0/2,Y+1,clamp(rh*.72,10,15),'#14162a','center');GEO.h.push([X0,Y,W0,n])}}if(tt!=null){g.strokeStyle='#fffffff0';g.lineWidth=2;g.beginPath();g.moveTo(x(tt),h*.07);g.lineTo(x(tt),h*.89);g.stroke()}let q=w*.02;['the row','upside down','backwards','both'].forEach((s,i)=>{g.fillStyle=CO[i];g.beginPath();g.arc(q+6,h*.95,6,0,7);g.fill();txt(g,s,q+18,h*.95+1,f);q+=g.measureText(s).width+42})}
const clock=(g,cx,cy,R0,on,col,lab)=>{const n=SC().n,p=d=>{const a=-Math.PI/2+2*Math.PI*d/n;return[cx+Math.cos(a)*R0,cy+Math.sin(a)*R0]};if(on.length>1){g.beginPath();on.forEach((d,i)=>g[i?'lineTo':'moveTo'](...p(d)));g.closePath();g.fillStyle=col+'44';g.fill();g.strokeStyle=col;g.lineWidth=2.5;g.stroke()}for(let d=0;d<n;d++){const[x,y]=p(d),o=on.includes(d);g.fillStyle=o?col:'#262b45';g.beginPath();g.arc(x,y,R0*.12,0,7);g.fill();txt(g,dn(d),x,y+1,clamp(R0*.115,9,18),o?'#14162a':'#b8bdd4','center')}if(lab)txt(g,lab,cx,cy+1,clamp(R0*.24,13,34),'#fffdf6','center')};
function pDom(g,w,h,tt){const S=S_(),n=SC().n,G=R.groups(S.row,S.parts),m=G.length,wide=w>620,a=wide?Math.min(w*.52,h*.9):Math.min(w*.94,h*.52),ox=wide?w*.02+a*.02:w*.03,oy=h*.05,c=a/(m+.0),A8='abcdefgh';const now=tt==null?-1:P.N.reduce((b,q)=>q.t<=tt?q.lb:b,-1),nm2=now>=0?P.L[now].slice(0,2):null;GEO={cell:[]};const H=wide?h*.9/m:c;for(let i=0;i<m;i++)for(let j=0;j<m;j++){const nmx=A8[i]+A8[j],ch=R.times(G[i],G[j],n),on=nmx===nm2,x=ox+j*c,y=oy+i*H;g.fillStyle=on?'#ffd21f':'#171b30';g.beginPath();g.roundRect(x+3,y+3,c-6,H-6,8);g.fill();txt(g,nmx,x+12,y+Math.min(20,H*.2),clamp(H*.15,10,19),on?'#14162a':'#8f96b5');for(let d=0;d<n;d++){const r0=Math.min(c,H)*.3,an=-Math.PI/2+2*Math.PI*d/n,ix=ch.includes(d);g.fillStyle=on?(ix?'#14162a':'#14162a33'):ix?CO[(i+j)%4]:'#ffffff18';g.beginPath();g.arc(x+c*.56+Math.cos(an)*r0,y+H*.55+Math.sin(an)*r0,ix?Math.min(c,H)*.052:1.6,0,7);g.fill()}GEO.cell.push([x,y,c,H,nmx,ch])}const i=nm2?A8.indexOf(nm2[0]):0,j=nm2?A8.indexOf(nm2[1]):0;if(i>=m||j>=m)return;const R0=wide?Math.min((w-a)*.36,h*.34):Math.min(w*.3,h*.17),cx=wide?a+(w-a)*.52:w/2,cy=wide?h*.47:h*.78;clock(g,cx,cy,R0,R.times(G[i],G[j],n),'#ffd21f',A8[i]+A8[j]);txt(g,`${A8[i]}: ${G[i].map(dn).join(' ')}    ${A8[j]}: ${G[j].map(dn).join(' ')}`,cx,wide?h*.93:h*.975,clamp(h/34,11,20),'#fffdf6','center')}
function pSha(g,w,h,tt){const cx=w/2,cy=h*.52,Rx=Math.min(w*.4,h*.62),Ry=h*.39,p=(a,q=1)=>[cx+Math.sin(a*Math.PI/180)*Rx*q,cy-Math.cos(a*Math.PI/180)*Ry*q],f=clamp(h/32,12,21),t=tt??0,sec=P.secs.find(s=>t>=s.t&&t<s.t+s.d)||P.secs.at(-1);let gr=g.createRadialGradient(cx,cy,0,cx,cy,Rx*1.2);gr.addColorStop(0,'#1d2140');gr.addColorStop(1,'#0b0e1a');g.fillStyle=gr;g.fillRect(0,0,w,h);g.strokeStyle='#ffffff22';g.setLineDash([4,7]);g.beginPath();g.ellipse(cx,cy,Rx,Ry,0,0,7);g.stroke();g.setLineDash([]);for(let i=0;i<6;i++){const[x,y]=p(30+60*i);g.save();g.translate(x,y);g.fillStyle='#3b4266';g.beginPath();g.roundRect(-13,-17,26,34,5);g.fill();g.fillStyle='#0b0e1a';g.beginPath();g.arc(0,5,8,0,7);g.arc(0,-9,4,0,7);g.fill();g.restore();txt(g,String(i+1),x+(x<cx?-26:26),y,f*.85,'#8f96b5','center')}
 const act=st=>P.N.filter(n=>n.st===st&&t>=n.t&&t<n.t+n.d&&tt!=null)[0],a=act(0),lit=!sec||sec.who!==1||tt==null;gr=g.createRadialGradient(cx,cy,0,cx,cy,h*.2);gr.addColorStop(0,a?'#ffd21fcc':lit?'#ffd21f44':'#ffd21f14');gr.addColorStop(1,'#ffd21f00');g.fillStyle=gr;g.fillRect(cx-h*.2,cy-h*.2,h*.4,h*.4);g.fillStyle=lit?'#fffdf6':'#6d7390';g.beginPath();g.arc(cx,cy-13,8,0,7);g.fill();g.beginPath();g.roundRect(cx-9,cy-4,18,24,8);g.fill();txt(g,PL[S_().pl[0]][0],cx,cy+38,f*.85,lit?'#fffdf6':'#6d7390','center');
 if(tt!=null)for(const n of P.N){if(n.st!==1||n.t>t)continue;const age=(t-n.t-n.d)*u_();if(age>1.6)continue;const on=age<0,q=on?(t-n.t)/n.d:1,an=n.a0+(n.a1-n.a0)*q,[x,y]=p(an),z=on?1:1-age/1.6,r=h*(.05+.09*n.z)*(on?1.15:1);gr=g.createRadialGradient(x,y,0,x,y,r*1.7);gr.addColorStop(0,on?'#cfe4ff':'#7cc0ff');gr.addColorStop(.4,'#7cc0ff88');gr.addColorStop(1,'#7cc0ff00');g.globalAlpha=z*.95;g.fillStyle=gr;g.beginPath();g.arc(x,y,r*1.7,0,7);g.fill()}g.globalAlpha=1;txt(g,tt==null?'You sit somewhere in this circle. The shadow moves around you.':sec.who===0?'The player is alone':sec.tx+'.',cx,h*.965,f,'#fffdf6','center')}
const blob=(g,x,y,r,st,seed,col,on)=>{const N=40,j=st/11;g.beginPath();for(let i=0;i<=N;i++){const a=2*Math.PI*i/N,s=Math.sin((i%N)*12.9898+seed*78.233)*43758.5453,nz=s-Math.floor(s),q=r*(1-j*.62*nz+(i%2?j*.22:0));g[i?'lineTo':'moveTo'](x+Math.cos(a)*q,y+Math.sin(a)*q)}g.closePath();g.fillStyle=on?'#ffffff':col;g.fill();if(st>6){g.fillStyle='#0b0e1a';for(let i=0;i<st-5;i++){const s=Math.sin(i*41.3+seed*17.7)*9301,z=s-Math.floor(s),s2=Math.sin(i*7.1+seed*3.3)*4711,z2=s2-Math.floor(s2);g.beginPath();g.arc(x+(z-.5)*r*1.3,y+(z2-.5)*r*1.3,r*.13,0,7);g.fill()}}};
function pSnd(g,w,h,tt){const u=u_(),span=(w>700?14:7)/u,t=tt??0,t0=clamp(t-span*.3,0,Math.max(0,P.T-span*.8)),x=q=>w*.06+(q-t0)/span*w*.92,y=p=>h*.08+p*h*.78,f=clamp(h/34,11,20);txt(g,'left',8,h*.08,f*.8,'#8f96b5');txt(g,'right',8,h*.86,f*.8,'#8f96b5');g.strokeStyle='#ffffff14';for(let i=0;i<12;i++){g.beginPath();g.moveTo(w*.05,y(i/11));g.lineTo(w,y(i/11));g.stroke()}GEO={h:[],x,y,rh:40};let cur=null;P.N.forEach((n,i)=>{if(n.t>t0+span*1.05||n.t+n.d*2<t0-span*.1)return;const X0=x(n.t),Y=y(n.pn),r=h*(.018+.05*n.z),on=tt!=null&&tt>=n.t&&tt<n.t+n.sd/u,e=x(n.t+n.sd/u);g.strokeStyle=CS[n.sn]+(on?'cc':'44');g.lineWidth=on?5:3;g.beginPath();g.moveTo(X0,Y);g.lineTo(e,Y);g.stroke();blob(g,X0,Y,r*(on?1.3:1),n.sy,i,CS[n.sn]);if(on){g.strokeStyle='#fff';g.lineWidth=3;g.stroke()}if(n===sel){g.strokeStyle='#fff';g.lineWidth=3;g.beginPath();g.arc(X0,Y,r*1.5,0,7);g.stroke()}if(on)cur=n;GEO.h.push([X0-r,Y,r*2,n])});if(tt!=null){g.strokeStyle='#ffffffc0';g.lineWidth=2;g.beginPath();g.moveTo(x(tt),0);g.lineTo(x(tt),h*.9);g.stroke()}txt(g,cur?`${sname(cur.sn)}, ${ST[cur.sy]}`:'Round is untouched. The more a shape is torn, the more its sound is destroyed.',w*.02,h*.955,f)}
const sname=i=>own()?`Piece ${i+1} of your sound`:SO[i];
$('#pic').onclick=e=>{if(!GEO)return;const[mx,my]=at($('#pic'),e);if(GEO.cell){const c=GEO.cell.find(([x,y,a,b])=>mx>=x&&mx<x+a&&my>=y&&my<y+b);if(!c)return;if(X.play)X.halt();return X.hear(c[5].map((d,i)=>row1(KEY(d),i*.03,2.4,.95/Math.sqrt(c[5].length),.3+.4*i/c[5].length,0)).join('\n'),`${c[4]}: ${c[5].map(dn).join(', ')}`)}if(!GEO.h)return;let b=null,d=30;for(const[x,y,W0,n]of GEO.h){const q=Math.hypot(mx<x?x-mx:mx>x+W0?mx-x-W0:0,y-my);if(q<d){d=q;b=n}}if(!b)return;why(b);const s=b.t*u_();if(X.play)X.start(s);else{X.head=s;A.draw(s)}};
function why(n){if(!n)return;sel=n;$('#why').hidden=false;$('#why-t').innerHTML=(W_()==='snd'?`<b>${es(own()?sname(n.sn)+', '+ST[n.sy]:P.L[n.lb].split('. ')[0])}</b>. ${es(P.L[n.lb].split('. ')[1])}.`:`<b>${n.k.map(nm).join(', ')}</b>. ${es(P.L[n.lb])}.`)+(n.bad?.length?' <span class="bd">'+n.bad.map(b=>'A broken rule: '+es(R.RULES.find(r=>r[0]===b)[1].toLowerCase())).join('. ')+'.</span>':'');if(!X.play)X.hear(()=>n.k.map(k=>rowN({...n,d:Math.max(n.d,24)},k,0)).join('\n'),'')}
/* ---- the desk ---- */
const RT={order:'tones out of order',rep:'tones that come back too soon',oct:'octaves between two players',tri:'major or minor chords',leap:'leaps back into the old place',pair:'forms that share tones'};
const info=()=>{const w=W_();$('#n').textContent=`${P.N.length} ${w==='snd'?'sounds':'tones'}, ${mm(END())}`;let l=[];if(w==='ch'){const c={};for(const[,q]of P.bad)c[q]=(c[q]||0)+1;const H=P.happen;l.push(P.bad.length?`Rules were broken ${P.bad.length} ${P.bad.length===1?'time':'times'}: ${Object.entries(c).map(([k,v])=>`${v} ${RT[k]}`).join(', ')}. They have a red ring in the picture.`:'No rule was broken.');if(P.wait)l.push(`${P.wait} times a player chose to wait, because every possible tone would have broken a rule. A rest costs nothing.`);const off=Object.entries(H).filter(([k])=>!R.LEVEL[S_().level].includes(k)&&RT[k]);if(off.length)l.push(`Not forbidden at this step, and it happens: ${off.map(([k,v])=>`${v} ${RT[k]}`).join(', ')}.`);l.push(`Forms in the order in which they begin: ${P.used.slice(0,18).join(', ')}${P.used.length>18?' …':''}.`)}if(w==='tot')l.push(`One row decides ${1+Object.values(S_().tot).filter(Boolean).length} things. Each of them takes another line of the square above.`);if(w==='dom')l.push(`The way through the table: ${P.path.map(([a,b])=>'abcdefgh'[a]+'abcdefgh'[b]).join(', ')}.`);if(w!=='snd'&&oct()){const m=Math.max(...P.cnt),q=Math.min(...SC().c.map(c=>P.cnt[mod(c,12)]));l.push(`The tone that comes most often sounds ${m} times, the rarest ${q} times.`)}$('#facts').innerHTML=l.map(f=>`<li>${es(f)}</li>`).join('')};
let u0=1,tm=0;const again=async rew=>{sel=null;$('#why').hidden=true;const p=X.play?X.now()/u0:null;if(rew&&X.play)X.halt(1);if(rew)X.head=0;try{await SH.refresh();if(W_()==='snd'){info();X.done()}}catch(e){say(e.message,1)}u0=u_();if(p!=null&&!rew){const s=p*u0;X.start(s<END()-2?s:0)}},ch=(f,rew)=>{X.keep();f();desk();return again(rew)},soft=f=>{f();lab();clearTimeout(tm);tm=setTimeout(()=>{X.keep();again()},280)};
const lab=()=>{const S=S_();$('#bpm-t').textContent=S.bpm[S.w]||'';$('#lev-t').textContent=`${S.level}: ${R.LT[S.level]}`;$('#rules').innerHTML=R.RULES.filter(r=>r[0]!=='order'||1).map(([k,t,d])=>{const o=R.LEVEL[S.level].includes(k);return`<li class="${o?'on':''}"><b>${t}</b> ${o?d:'<i>Not at this step.</i>'}</li>`}).join('');$('#wide-t').textContent=S.wide<.35?'small steps':S.wide<.8?'some leaps':'over the whole instrument';$('#bars-t').textContent=S.bars;$('#thr-t').textContent=S.threads;$('#sunit-t').textContent=`${S.sunit} seconds`;$('#slines-t').textContent=S.slines;$('#scyc-t').textContent=S.scyc;$('#ring-t').textContent=S.ring.toFixed(1)};
function clockS(){const S=S_(),n=SC().n,c=170,r=128,p=d=>{const a=-Math.PI/2+2*Math.PI*d/n;return[c+Math.cos(a)*r,c+Math.sin(a)*r]},pt=S.row.map(p);$('#clock').innerHTML=`<svg viewBox="0 0 340 340" role="img" aria-label="Your row as a way around a circle"><circle cx="${c}" cy="${c}" r="${r}" fill="none" stroke="#14162a33"/><polyline points="${pt.map(q=>q.map(v=>v.toFixed(1)).join()).join(' ')}" fill="none" stroke="#d63b2f" stroke-width="3" stroke-linejoin="round"/>${S.row.map((d,i)=>{const[x,y]=p(d);return`<g data-i="${i}" class="${sw===i?'s':''}"><circle cx="${x}" cy="${y}" r="21"/><text x="${x}" y="${y+1}">${dn(d)}</text><text class="o" x="${c+(x-c)*1.24}" y="${c+(y-c)*1.24+1}">${i+1}</text></g>`}).join('')}</svg>`}
function mat(){const S=S_(),n=SC().n,b=S.row[0],inv=R.form(S.row,'I',0,n);$('#mat').innerHTML=`<table><tr><td></td>${S.row.map(d=>`<th><button type="button" data-f="I" data-t="${mod(d-b,n)}">I${mod(d-b,n)}</button></th>`).join('')}</tr>${inv.map(q=>{const t=mod(q-b,n);return`<tr><th><button type="button" data-f="P" data-t="${t}">P${t}</button></th>${S.row.map(d=>`<td${mod(d+t,n)===b?' class="h"':''}>${dn(mod(d+t,n))}</td>`).join('')}<th><button type="button" data-f="R" data-t="${t}">R${t}</button></th></tr>`}).join('')}<tr><td></td>${S.row.map(d=>`<th><button type="button" data-f="RI" data-t="${mod(d-b,n)}">RI${mod(d-b,n)}</button></th>`).join('')}</tr></table>`}
const sqr=()=>{const S=S_(),M=R.square(S.row,SC().n);$('#sq').innerHTML='<table>'+M.map(l=>`<tr>${l.map(x=>`<td style="background:hsl(${48+x*26/ M.length*8} 75% ${88-x/M.length*38}%)">${x+1}</td>`).join('')}</tr>`).join('')+'</table>'};
function desk(){const S=S_(),n=SC().n;if(S.row.length!==n||new Set(S.row).size!==n||S.row.some(d=>d>=n))S.row=R.randRow(n,R.rng(S.seed,'r'));const L=Object.entries(R.SCALES);$('#scale').innerHTML=L.map(([k,[t]])=>`<option value="${k}">${t}</option>`).join('')+'<option value="own">My own steps</option>';$('#scale').value=L.find(([,x])=>x[1]===S.steps)?.[0]||'own';$('#steps').value=S.steps;const sc=SC();$('#sc-t').textContent=`${sc.n} tones in ${sc.per} semitones. ${sc.per===12?'The pattern begins again at each octave.':'It does not repeat at the octave, so each region of the instrument has other tones. Here we call the tones 1, 2, 3 …'}`;
 $('#row').innerHTML=S.row.map((d,i)=>`<button type="button" data-i="${i}" aria-pressed="${sw===i}"><small>${i+1}</small>${dn(d)}</button>`).join('');clockS();mat();$('#rf').innerHTML=R.facts(S.row,n).map(f=>`<li>${es(f)}</li>`).join('');for(const b of $$('[data-sp]'))b.disabled=b.dataset.sp==='cell'?n%3&&n%4:n%2===1;
 $$('#ways [data-w]').forEach(b=>b.setAttribute('aria-pressed',String(b.dataset.w===S.w)));$$('[data-g]').forEach(e=>e.hidden=!e.dataset.g.split(' ').includes(S.w));$('#wrap').hidden=S.w==='snd';$('#prt').hidden=$('#mxl').hidden=$('#mid').hidden=S.w==='snd';$('#wt').textContent=WAY[S.w][0];
 $('#nump').value=S.pl.length;$('#band').innerHTML=(S.w==='sha'?S.pl.slice(0,1):S.pl).map((p,i)=>`<label>${S.w==='sha'?'The player':'Player '+(i+1)}<select data-i="${i}">${Object.entries(PL).map(([k,q])=>`<option value="${k}"${k===p?' selected':''}>${q[0]}</option>`).join('')}</select></label>`).join('');$('#lev').value=S.level;$('#char').value=S.char;for(const k of['wide','bars'])$('#'+k).value=S[k];for(const k of['trans','share'])$('#'+k).checked=!!S[k];for(const k in S.tot)$('#t-'+k).value=S.tot[k]||'';$('#unit').value=S.unit;$('#thr').value=S.threads;if(S.w==='tot')sqr();$('#parts').value=S.parts.join(' ');$('#move').value=S.move;for(const k of['sunit','slines','scyc','ring','sstate'])$('#'+k).value=S[k];for(const k of['sloud','splace'])$('#'+k).checked=!!S[k];$('#own-x').hidden=!OWN;$('#own-x').textContent=S.own?'Back to our twelve sounds':'Use my sound again';const G=$('#sg');G.innerHTML=SO.map((_,i)=>`<button type="button" data-s="${i}" style="background:${CS[i]}">${es(sname(i))}</button>`).join('');if(!$('#stt').innerHTML)$('#stt').innerHTML=ST.map((t,i)=>`<option value="${i}">${i+1}. ${t}</option>`).join('');
 const b0={ch:CHAR[S.char].bpm,tot:88,dom:58,sha:CHAR[S.char].bpm}[S.w]||60;$('#bpm').min=Math.round(b0*.4);$('#bpm').max=Math.round(b0*2.2);$('#bpm').value=S.bpm[S.w]||60;lab()}
A.show=()=>{desk();return SH.refresh().then(()=>{if(W_()==='snd')info();u0=u_()})};
$('#scale').onchange=()=>{const k=$('#scale').value;if(k==='own')return $('#steps').focus();ch(()=>{S_().steps=R.SCALES[k][1];sw=null},1).then(hearS)};$('#steps').onchange=()=>{const t=$('#steps').value.trim().replace(/[\s,+-]+/g,' ');try{R.scale(t)}catch(e){return say(e.message,1)}ch(()=>{S_().steps=t;sw=null},1).then(hearS)};
const hearS=()=>{if(X.play)X.halt();const s=SC(),o=Math.floor(60/s.per),l=[];for(let i=0;i<=s.n;i++)l.push(s.key(i%s.n,o+Math.floor(i/s.n)));X.hear(l.map((k,i)=>row1(k,i*.26,.5,.85)).join('\n'),'Your scale, from below.')},hearF=(l,t)=>{if(X.play)X.halt();const s=SC(),o=Math.floor(60/s.per);X.hear(l.map((d,i)=>row1(s.key(d,o),i*.34,.6,.85,.5,11)).join('\n'),t)};$('#sc-h').onclick=hearS;$('#r-h').onclick=()=>hearF(S_().row,'Your row.');
const swap=i=>{if(sw==null){sw=i;desk();return say('Now click the tone with which it changes its place.')}const a=sw;sw=null;if(a===i)return desk();ch(()=>{const r=S_().row;[r[a],r[i]]=[r[i],r[a]]}).then(()=>{if(!X.play)hearF(S_().row,'This is your new row.')})};$('#row').onclick=e=>{const b=e.target.closest('[data-i]');if(b)swap(+b.dataset.i)};$('#clock').onclick=e=>{const b=e.target.closest('[data-i]');if(b)swap(+b.dataset.i)};$('#mat').onclick=e=>{const b=e.target.closest('[data-f]');if(b)hearF(R.form(S_().row,b.dataset.f,+b.dataset.t,SC().n),`${b.textContent}: ${R.form(S_().row,b.dataset.f,+b.dataset.t,SC().n).map(dn).join(', ')}`)};
const sp=k=>{const l=R.special(k,SC().n,Math.random);if(!l)return say('With this scale there is no such row, or we did not find one.',1);sw=null;ch(()=>S_().row=l,1).then(()=>hearF(l,'A new row.'))};$$('[data-sp]').forEach(b=>b.onclick=()=>sp(b.dataset.sp));
$('#ways').onclick=async e=>{const b=e.target.closest('[data-w]');if(!b)return;if(X.play)X.halt(1);await ch(()=>S_().w=b.dataset.w,1);X.start(0)};$('#dice').onclick=async()=>{await ch(()=>S_().seed=1+Math.floor(Math.random()*99999),1);X.start(0)};$('#bpm').oninput=()=>soft(()=>S_().bpm[W_()]=+$('#bpm').value);
$('#lev').oninput=()=>soft(()=>S_().level=+$('#lev').value);$('#char').onchange=()=>ch(()=>{const S=S_();S.char=$('#char').value;S.bpm.ch=S.bpm.sha=CHAR[S.char].bpm});for(const k of['wide','bars'])$('#'+k).oninput=()=>soft(()=>S_()[k]=+$('#'+k).value);for(const k of['trans','share','sloud','splace'])$('#'+k).onchange=()=>ch(()=>S_()[k]=$('#'+k).checked?1:0);$('#nump').onchange=()=>ch(()=>{const S=S_(),n=+$('#nump').value,d={1:['cl'],2:['fl','cl'],3:['vn','cl','vc'],4:['vn','vn','va','vc']}[n];S.pl=n<S.pl.length?S.pl.slice(0,n):n===4?d:[...S.pl,...d.filter(x=>!S.pl.includes(x))].slice(0,n)});$('#band').onchange=e=>ch(()=>S_().pl[+e.target.dataset.i]=e.target.value);
for(const k of['dur','dyn','att','pl'])$('#t-'+k).onchange=()=>ch(()=>S_().tot[k]=$('#t-'+k).value);$('#unit').onchange=()=>ch(()=>S_().unit=+$('#unit').value);$('#thr').oninput=()=>soft(()=>S_().threads=+$('#thr').value);$('#parts').onchange=()=>{const p=$('#parts').value.trim().split(/[\s,-]+/).map(Number),n=SC().n;if(p.length<2||p.length>7||p.some(x=>!(x>=1&&x<=6)||x%1)||p.reduce((a,b)=>a+b,0)!==n)return say(`Two to seven groups, each with one to six tones, together ${n}.`,1);ch(()=>S_().parts=p,1)};$('#p-r').onclick=()=>ch(()=>{const p=S_().parts;S_().parts=[...p.slice(1),p[0]]});$('#move').onchange=()=>ch(()=>S_().move=$('#move').value);for(const k of['sunit','slines','scyc','ring'])$('#'+k).oninput=()=>soft(()=>S_()[k]=+$('#'+k).value);$('#sstate').onchange=()=>ch(()=>S_().sstate=$('#sstate').value);
$('#sg').onclick=e=>{const b=e.target.closest('[data-s]');if(!b)return;if(X.play)X.halt();const y=+$('#stt').value;X.hear(`i 71 0 ${own()?r3(Math.max(.2,OWN.length/44100/12)):2} ${b.dataset.s} .8 .5 ${y} 60 ${own()?1:0}`,`${sname(+b.dataset.s)}, ${ST[y]}`)};let lastS=0;$('#st-all').onclick=()=>{if(X.play)X.halt();const s=lastS++%12,d=own()?Math.max(.4,OWN.length/44100/12):1.3;X.hear(ST.map((_,y)=>`i 71 ${r3(y*(d+.1))} ${r3(d)} ${s} .8 .5 ${y} 60 ${own()?1:0}`).join('\n'),`${sname(s)}, in all twelve states. Press again for the next sound.`)};
const load=async()=>{if(!X.eng||!OWN)return;await X.write('my-sound.wav',wavOf(OWN));X.read('f 201 0 0 1 "my-sound.wav" 0 0 1')};recorder('#mic','#file',24,async x=>{OWN=x;await X.ready();await load();await ch(()=>S_().own=1);say(`Your sound is here, ${(x.length/44100).toFixed(1)} seconds long, and cut into twelve pieces. It stays on your computer.`)});$('#own-x').onclick=()=>ch(()=>S_().own=S_().own?0:1);
const midi3=()=>{if(!X.some())return;dl(X.fn('.mid'),new Blob([midi(evs().map(e=>({s:e.s,d:e.n.d*u_()*(e.n.sc?.5:1),key:e.k,loud:clamp(e.n.z,.1,1),ch:e.n.st})),P.bpm)],{type:'audio/midi'}));say(`Saved: ${X.fn('.mid')}. Each player has a channel, beginning with channel 1.`)};
X=system(A);self.SE={X,A,SH,R,get P(){return P},why};
(async()=>{const png0=$('#png').onclick;SH.wire();const png1=$('#png').onclick,f1=$('#film').onclick;$('#png').onclick=()=>W_()==='snd'?png0():png1();$('#mid').onclick=midi3;await X.init();self.SE.ok=1})();
