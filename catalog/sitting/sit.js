/* Sitting in a Csound Room: a voice goes into a room again and again, until only the room speaks. Dr.B & Dr.C, December 2026 */
import{$,$$,clamp,v,r3,mm,say,es,nm,system,CSD,OUT,canvas,at,wait}from'./core.js';import{writeWav,render,zip}from'./space.js';
const VO={slt:['A computer, high voice','../chatter/v/slt.flac'],rms:['A computer, low voice','../chatter/v/rms.flac'],drb:['Dr. B','../chatter/v/drb.flac'],kitchen:['The kitchen','../chatter/v/kitchen.flac'],clicks:['Only clicks','']},SR=44100;
const ROOMS={hall:['A concert room',[21,13,8,1.1]],living:['A living room',[5.2,4.1,2.6,.55]],bath:['A bathroom with tiles',[2.6,1.9,2.4,.9]],stairs:['A stairwell',[3,3.2,14,1.6]],corridor:['A long corridor',[32,2.2,2.7,1.2]],box:['A box for shoes',[.33,.21,.12,.09]]};
const TR=k=>({on:1,s:0,l:.8,p:0,t:0,lo:20,hi:12000}),A={key:'drb-sitting',ext:'sit',name:'my-room',film:'Sitting in a Csound Room',empty:'There are no generations yet. Press “Play it into the room”.',nums:[1,2,3],room:[.8,9000],w:1800,h:960,
 fresh:()=>({sit:1,title:'',by:'',room:0,vol:1,src:'slt',kind:'room',dim:[5.2,4.1,2.6,.55],ch:'A2 E3 B3 C4 G4',path:'same',n:12,way:'his',gap:3,tr:[]})};
/* ---- numbers: a fast Fourier transform, and a voice that is folded with a room ---- */
export function fft(re,im,inv){const n=re.length;for(let i=1,j=0;i<n;i++){let b=n>>1;for(;j&b;b>>=1)j^=b;j^=b;if(i<j){let t=re[i];re[i]=re[j];re[j]=t;t=im[i];im[i]=im[j];im[j]=t}}for(let L=2;L<=n;L<<=1){const h=L>>1,a=(inv?2:-2)*Math.PI/L,C=new Float64Array(h),D=new Float64Array(h);for(let k=0;k<h;k++){C[k]=Math.cos(a*k);D[k]=Math.sin(a*k)}for(let i=0;i<n;i+=L)for(let k=0;k<h;k++){const p=i+k,q=p+h,x=re[q]*C[k]-im[q]*D[k],y=re[q]*D[k]+im[q]*C[k];re[q]=re[p]-x;im[q]=im[p]-y;re[p]+=x;im[p]+=y}}if(inv)for(let i=0;i<n;i++){re[i]/=n;im[i]/=n}}
const spec=(x,N)=>{const r=new Float64Array(N),i=new Float64Array(N);r.set(x);fft(r,i);return[r,i]};
/* the resonances of a room with straight walls: how many half waves fit between them. 343 meters a second is the speed of sound */
export const modes=([a,b,c],hi=1400)=>{const o=[];for(let x=0;x<60;x++)for(let y=0;y<60;y++)for(let z=0;z<60;z++){if(x+y+z===0)continue;const f=171.5*Math.hypot(x/a,y/b,z/c);if(f>hi)break;if(f>38)o.push([f,[x,y,z].filter(Boolean).length])}return o.sort((p,q)=>p[0]-q[0])};
const NO={C:0,D:2,E:4,F:5,G:7,A:9,B:11};export const keys=t=>(t.match(/[A-G][#b♯♭]?-?\d/g)||[]).map(s=>NO[s[0]]+(/[#♯]/.test(s)?1:/[b♭]/.test(s)?-1:0)+12*(+s.slice(-1)+1)),hz=k=>440*2**((k-69)/12);
function response(S,pass){let s=97+pass;const r=()=>(s=s*16807%2147483647)/2147483647;let M,T,tail;if(S.kind==='chord'){const K=keys(S.ch),shift=S.path==='other'?[0,5,3,-2,7,0,-4,2][pass%8]:0;M=K.flatMap(k=>[1,2,3,4,5].map(h=>[hz(k+shift)*h,1+(h>1),1/h]));T=1.4;tail=.25}else{let d=S.dim;if(S.path==='other'){const f=[1,.8,1.27,.63,1.5,.9,1.12,.71][pass%8];d=[d[0]*f,d[1]*(2-f*.8>.4?2-f*.8:.4),d[2]*(1+.1*(pass%3)),d[3]]}M=modes(d,1600);if(M.length>420)M=M.filter((_,i)=>i%Math.ceil(M.length/420)===0||M[i][0]<200);M=M.map(m=>[m[0],m[1],1]);T=d[3];tail=1}
 const n=Math.floor(SR*Math.min(2.4,T*1.15+.1)),h=new Float64Array(n);h[0]=S.kind==='chord'?.15:.5;for(const[f,k,g]of M){if(f>9000)continue;const t=T*(k===1?1:k===2?.85:.7)*(1/(1+f/2600))*(.55+.9*r()),a=g*(.8+.4*r())*(k===1?1.3:1)/Math.sqrt(M.length)*.5,w=2*Math.PI*f/SR,c=2*Math.cos(w),q=Math.exp(-6.9/t/SR);let y1=0,y2=-Math.sin(w+0)*a;const ph=r()*6.283;let p1=Math.sin(ph-w)*a,p2=Math.sin(ph-2*w)*a;const L=Math.min(n,Math.floor(t*SR*1.1));for(let i=0;i<L;i++){const y=c*q*p1-q*q*p2;h[i]+=y*Math.min(1,i/60);p2=p1;p1=y}}
 let lp=0;for(let i=80;i<n;i++){const e=Math.exp(-6.9*i/SR/(T*.8));lp+=(.25+.35*e)*((r()*2-1)-lp);h[i]+=lp*e*.028*tail}return even(h,S.kind==='chord'?.75:.95)}
/* a good loudspeaker and a patient person at the mixer: the deep tones do not win only because they are deep. What stays are the narrow resonances */
const even=(h,q)=>{let N=1;while(N<h.length*1.3)N<<=1;const[a,b]=spec(h,N),M=N/2,P=new Float64Array(M+2);for(let i=0;i<=M;i++)P[i+1]=P[i]+a[i]*a[i]+b[i]*b[i];for(let i=0;i<=M;i++){const w=Math.max(6,i*.32),l=Math.max(0,Math.floor(i-w)),u=Math.min(M,Math.ceil(i+w)),m=Math.sqrt((P[u+1]-P[l])/(u-l+1))+1e-9,f=i*SR/N,g=m**-q*(f/(f+90))**2*(f>7000?(7000/f)**2:1);a[i]*=g;b[i]*=g;if(i&&i<M){a[N-i]*=g;b[N-i]*=g}}fft(a,b,1);const o=new Float64Array(h.length),n=h.length;for(let i=0;i<n;i++)o[i]=a[i]*(i>n*.9?(n-i)/(n*.1):1);return o}
const rms=x=>{let s=0;for(const y of x)s+=y*y;return Math.sqrt(s/x.length)},level=x=>{const q=rms(x)||1;let m=0;for(const y of x)m=Math.max(m,Math.abs(y));const g=Math.min(.13/q,.9/(m||1));for(let i=0;i<x.length;i++)x[i]*=g;const f=Math.min(2000,x.length>>3);for(let i=0;i<f;i++)x[x.length-1-i]*=i/f;return x};
let SRC=null,GEN=[],IRS=[],PIC=[],oc=null;const store=new Map,dec=()=>oc||=new OfflineAudioContext(1,SR,SR),mono=b=>{const n=b.length,x=new Float32Array(n);for(let c=0;c<b.numberOfChannels;c++){const y=b.getChannelData(c);for(let i=0;i<n;i++)x[i]+=y[i]/b.numberOfChannels}return x};
async function source(k){if(store.has(k))return SRC=store.get(k);if(!VO[k])throw Error('This recording is not here any more.');let x;if(k==='clicks'){x=new Float32Array(SR*6);for(let i=0;i<9;i++)for(let j=0;j<40;j++)x[Math.floor(SR*(.1+i*.62+(i%3)*.05))+j]=.9*Math.exp(-j/9)*(i%2?-1:1)}else{const r=await fetch(VO[k][1]);if(!r.ok)throw Error('The voice could not be loaded.');x=mono(await dec().decodeAudioData(await r.arrayBuffer()));const y=new Float32Array(x.length+SR*.6);y.set(x);x=y}store.set(k,level(x));return SRC=x}
const key=()=>JSON.stringify([X.S.src,X.S.kind,X.S.dim,X.S.ch,X.S.path,X.S.n,X.S.kind==='mine'?mineId:0]);let made='',mine=null,mineId=0,busy=0;
/* a small picture of the sound: 90 steps of time, 64 bands from 60 to 8000 Hz */
function picture(x){const W=90,B=64,N=2048,o=new Float32Array(W*B);for(let t=0;t<W;t++){const p=Math.floor(t*(x.length-N)/W),r=new Float64Array(N),i=new Float64Array(N);for(let k=0;k<N;k++)r[k]=(x[p+k]||0)*(.5-.5*Math.cos(2*Math.PI*k/N));fft(r,i);for(let b=0;b<B;b++){const f0=60*133**(b/B),f1=60*133**((b+1)/B);let m=0;for(let k=Math.max(1,Math.floor(f0*N/SR));k<=Math.ceil(f1*N/SR);k++)m=Math.max(m,Math.hypot(r[k],i[k]));o[t*B+b]=clamp((20*Math.log10(m+1e-6)+22)/62,0,1)}}return o}
async function make(){if(busy)return;busy=1;$('#go').disabled=true;try{const S=X.S;await source(S.src);if(S.kind==='mine'&&!mine)throw Error('Clap in your room first, or choose another one.');const L=SRC.length;let h=S.kind==='mine'?mine:response(S,0),N=1;while(N<L+h.length)N<<=1;let H=spec(h,N);IRS=[h];GEN=[SRC];PIC=[picture(SRC)];let cur=SRC;for(let k=1;k<=S.n;k++){say(`Generation ${k} of ${S.n}. The recording of the room is played into the room.`);A.draw(0);await wait(4);if(S.path==='other'&&S.kind!=='mine'&&k>1){h=response(S,k-1);IRS.push(h);while(N<L+h.length)N<<=1;H=spec(h,N)}const[r,i]=spec(cur,N);for(let j=0;j<N;j++){const a=r[j]*H[0][j]-i[j]*H[1][j];i[j]=r[j]*H[1][j]+i[j]*H[0][j];r[j]=a}fft(r,i,1);const y=new Float32Array(L);for(let j=0;j<L;j++)y[j]=r[j];cur=level(y);GEN.push(cur);PIC.push(picture(cur))}made=key();if(S.tr.length!==S.n+1)arrange(S.way);if(X.eng)await push();say(`${S.n} generations. The first one is the voice, and the last one is the room.`);X.done()}catch(e){say(e.message||String(e),1)}busy=0;$('#go').disabled=false}
const ready=()=>GEN.length===X.S.n+1&&made===key(),push=async()=>{const b=++bn;for(let k=0;k<GEN.length;k++){await X.write(`g${b}-${k}.wav`,writeWav([GEN[k]],SR));await X.evalCode(`gi${101+k} ftgen ${101+k}, 0, 0, 1, "g${b}-${k}.wav", 0, 0, 1`)}};let bn=0;
/* ---- what one can do with the generations ---- */
const dur=()=>SRC?SRC.length/SR:1;
function arrange(w){const S=X.S,D=dur(),n=S.n+1;S.way=w;S.tr=[...Array(n)].map((_,k)=>{const u=k/(n-1||1),t=TR(k);if(w==='his')Object.assign(t,{s:k*D,l:.9});else if(w==='canon')Object.assign(t,{s:k*S.gap,l:.9/Math.sqrt(Math.min(n,D/S.gap+1)),p:Math.sin(k*2.4)*.9});else if(w==='all')Object.assign(t,{s:k%2?0:.01*k,l:1.4/Math.sqrt(n)*(1-.4*u),p:(k%2?1:-1)*u*.9});else if(w==='fan'){const b=60*110**((n-1-k)/n);Object.assign(t,{s:k*S.gap*.5,l:1.5/Math.sqrt(n)*1.3,p:-1+2*u,lo:Math.round(b),hi:Math.round(b*110**(1/n)*2.2)})}else if(w==='back')Object.assign(t,{s:(n-1-k)*D*.55,l:.75,p:Math.cos(k*1.9)*.7});else if(w==='tune')Object.assign(t,{s:k*S.gap,l:.8/Math.sqrt(Math.min(n,D/S.gap+1))*1.1,p:Math.sin(k*1.7)*.8,t:[0,0,7,0,-5,0,12,0,3,-12,7,0][k%12]});for(const q of['s','l','p'])t[q]=r3(t[q]);return t})}
let memo=['',[]];A.events=()=>{const S=X.S;if(!GEN.length)return[];const k=JSON.stringify(S.tr)+made;if(memo[0]===k)return memo[1];const D=dur();memo=[k,S.tr.map((t,g)=>({id:'g'+g,g,s:t.s,d:D/1,on:t.on,row:(s,cut)=>`i 1 ${s.toFixed(3)} ${Math.max(.05,D-cut).toFixed(3)} ${101+g} ${r3(cut)} ${r3(t.l)} ${r3(clamp(.5+t.p*.48,.02,.98))} ${t.t} ${t.lo} ${t.hi}`})).filter(e=>e.on&&GEN[e.g])];return memo[1]};A.end=()=>A.events().reduce((m,e)=>Math.max(m,e.s+e.d),0);
const PLAYER=`instr 1                              ; one generation of the recording
; p4 table, p5 where it begins, p6 loudness, p7 place, p8 half-tones up or down, p9 and p10 the band that one hears
kkey   = 60
if p8 == 0 then
 asig  tablei (p5+line:a(0, p3, p3))*ftsr(p4), p4
else
 asig  mincer p5+line:a(0, p3, p3), 1, semitone(p8), p4, 1, 2048, 4
endif
if p9 > 25 then
 asig  butterhp asig, p9
 asig  butterhp asig, p9
endif
if p10 < 11000 then
 asig  butterlp asig, p10
 asig  butterlp asig, p10
endif
asig   = asig*linseg:a(0, .02, 1, max(p3-.1, .01), 1, .08, 0)*p6
${OUT()}
endin`,WIRE=`instr 2                              ; a long thin wire. A tone drives it, and it answers in its own way
gkHz   chnget "whz"
gkPush chnget "wpush"
gkOn   chnget "won"
ifund  = 27.5
khz    port gkHz, .2, 55
kpush  port gkPush, .2, .4
kon    port gkOn, .6
kmid   init 0
adrive poscil 1, khz
ay1    init 0
; the wire: two waves that run up and down, longer than the room. The more it swings, the tighter it gets
kamp   rms ay1
aback  vdelay3 ay1, a(1000/(ifund*(1+kamp*.06*kpush))), 80
afilt  butterlp aback, 3800
ay1    = tanh(adrive*.09*kpush-afilt*.992)
kwalk  jspline .35, .05, .3
a2     vdelay3 ay1, a(9+5*kwalk), 40            ; you walk along the wire
asig   dcblock2 (ay1-a2)
aL, aR pan2 asig*kon*.6, .5+.4*kwalk
       outs tanh(aL*14)*.5, tanh(aR*14)*.5
endin`,CLOCK=`instr 3                              ; a clock whose time you bend
gkBend chnget "cbend"
gkFeed chnget "cfeed"
gkCon  chnget "con"
kbend  port gkBend, .5, .3
kfeed  port gkFeed, .1, .5
kon    port gkCon, .1
atick  mpulse .8, .5
atock  mpulse .5, .5, .25
aclock = mode(atick, 2900, 22)+mode(atock, 2300, 22)+mode(atick, 880, 9)*.4
aclock = aclock*.8
atap   init 0
atime  = a(5+kbend*kbend*900)
atap   vdelay3 aclock+atap*kfeed*.93, atime, 1000
aL     = aclock+atap
aR     vdelay3 atap, a(3+kbend*40), 100
       outs aL*kon*.8, aR*kon*.8
endin`;
A.live=()=>`${[...Array(33)].map((_,k)=>`gi${101+k} ftgen ${101+k}, 0, 1024, 2, 0`).join('\n')}\n${PLAYER}\n${WIRE}\n${CLOCK}`;A.before=async()=>{if(!GEN.length)await make()};A.files=async live=>{if(live)return[];const o=A.events().map(e=>[`generation-${String(e.g).padStart(2,'0')}.wav`,writeWav([GEN[e.g]],SR)]);if(!A.space&&IRS.length===1)o.push(['the-process.csd',new TextEncoder().encode(process())],['room.wav',writeWav([norm(IRS[0])],SR)],['voice.wav',writeWav([GEN[0]],SR)]);return o};const norm=h=>{let m=0;for(const y of h)m=Math.max(m,Math.abs(y));return Float32Array.from(h,y=>y/m*.9)};
/* the whole process as one program: play, listen, record, and again */
const process=()=>`<CsoundSynthesizer>
; A voice is played into a room, and the recording is played into the room again.
; This program does what Alvin Lucier did in 1969 with two tape recorders. Dr.B & Dr.C
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 64
nchnls = 2
0dbfs  = 1

giVoice ftgen 0, 0, 0, 1, "voice.wav", 0, 0, 1
giRoom  ftgen 0, 0, 0, 1, "room.wav", 0, 0, 1     ; the echo of one clap in the room
giTape1 ftgen 0, 0, ftlen(giVoice), 2, 0           ; two tape recorders
giTape2 ftgen 0, 0, ftlen(giVoice), 2, 0
giLen   = ftlen(giVoice)/sr

instr 1                              ; p4 which generation, 0 is the voice itself
if p4 == 0 then
 iplay = giVoice
elseif p4 % 2 == 1 then
 iplay = (p4 == 1 ? giVoice : giTape2)
else
 iplay = giTape1
endif
irec   = (p4 % 2 == 1 ? giTape1 : giTape2)
p3     = giLen
aindex line 0, p3, ftlen(iplay)
; how loud is the tape? Look at every hundredth sample before it starts
isum   = 0
ipos   = 0
while ipos < ftlen(iplay) do
 ix    table ipos, iplay
 isum  = isum+ix*ix
 ipos  += 97
od
igain  = .13/sqrt(isum/(ftlen(iplay)/97)+.000001)
atape  tablei aindex, iplay
atape  = atape*igain
if p4 == 0 then
 aroom = atape
else
 aroom ftconv atape, giRoom, 512
 aroom = aroom*.2
 tablew aroom, aindex, irec
endif
aout   balance aroom, atape, 1
       outs aout, aout
if release() == 0 && timeinsts() > p3-3/kr then
 schedulek 1, 3/kr, 1, p4+1
 turnoff
endif
endin
</CsInstruments>
<CsScore>
i 1 0 1 0     ; it begins with the voice, and goes on by itself
f 0 ${Math.ceil(dur()*(X.S.n+1))}
e
</CsScore>
</CsoundSynthesizer>
`;
A.csd=()=>{const E=[...A.events()].sort((a,b)=>a.s-b.s);if(!GEN.length)return'';return CSD(X.S,{what:'Made with Sitting in a Csound Room',extra:'; After the idea of I Am Sitting in a Room by Alvin Lucier (1969)\n',room:A.room,orc:`${E.map(e=>`gi${101+e.g} ftgen ${101+e.g}, 0, 0, 1, "generation-${String(e.g).padStart(2,'0')}.wav", 0, 0, 1`).sort().join('\n')}\n\n${PLAYER}`,score:E.map(e=>`; generation ${e.g}\n${e.row(e.s,0)}`).join('\n')+`\n\ni 90 0 ${(A.end()+1).toFixed(2)}   ; out`})};
A.stems=()=>{const u=A.events().map(e=>e.g);return{names:u.map(g=>'generation '+g),tag:(l,h)=>Math.max(0,u.indexOf(+(h.match(/generation (\d+)/)||[0,0])[1]))}};A.own=()=>!VO[X.S.src]||X.S.kind==='mine';
/* ---- the pictures ---- */
const hue=m=>{const a=clamp(m,0,1);return`rgb(${Math.round(255-a*225)},${Math.round(253-a*200)},${Math.round(246-a*50)})`},pics=new WeakMap,bmp=p=>{let c=pics.get(p);if(!c){c=document.createElement('canvas');c.width=90;c.height=64;const g=c.getContext('2d');for(let t=0;t<90;t++)for(let b=0;b<64;b++){g.fillStyle=hue(p[t*64+b]);g.fillRect(t,63-b,1,1)}pics.set(p,c)}return c};
const L0=44;A.paint=(g,w,h,t,plain)=>{const S=X.S,n=Math.max(S.tr.length,1),E=Math.max(A.end(),1),lh=(h-22)/n,Xx=s=>L0+s/E*(w-L0-8);g.fillStyle='#fffdf6';g.fillRect(0,0,w,h);g.textBaseline='middle';let c=0;S.tr.forEach((q,k)=>{const y=k*lh;g.fillStyle=k%2?'#f8f3e3':'#fdfaf0';g.fillRect(L0,y,w-L0,lh);g.fillStyle=q.on?'#14162a':'#b9b6a8';g.textAlign='center';g.font=`800 ${clamp(lh*.5,10,17)}px Archivo,Arial`;g.fillText(k,L0/2,y+lh/2);if(!PIC[k])return;const a=Xx(q.s),b=Xx(q.s+dur()),lit=q.on&&t!=null&&t>=q.s&&t<q.s+dur();c+=lit;g.globalAlpha=q.on?1:.25;g.imageSmoothingEnabled=true;g.drawImage(bmp(PIC[k]),a,y+1,b-a,lh-2);g.globalAlpha=1;if(k===sel&&!plain||lit){g.strokeStyle=lit?'#ffb800':'#2747c9';g.lineWidth=3;g.strokeRect(a+1.5,y+2.5,b-a-3,lh-5)}});const st=[1,2,5,10,20,30,60,120].find(s=>E/s<(w<700?7:14))||300;g.font='600 12px Archivo,Arial';g.fillStyle='#6d7085';g.textAlign='center';for(let s=0;s<E;s+=st)g.fillText(mm(s),Xx(s),h-9);if(t!=null){g.fillStyle='#d63b2f';g.fillRect(Xx(t)-1,0,2,h-20)}return c};
let sel=0,act=null;const cv=$('#sheet');A.draw=t=>{if(!C1.w)return;const c=A.paint(C1.g,C1.w,C1.h,X.play||X.head>0?t:null);$('#hint').hidden=GEN.length>0;$('#n').textContent=X.play?`${mm(t)}   ${c} at once`:GEN.length?`${GEN.length-1} generations, ${mm(A.end())}`:'';$('#old').hidden=!GEN.length||made===key()};A.changed=()=>panel();
const X=system(A),C1=canvas(cv,()=>A.draw(X.now())),rowAt=y=>clamp(Math.floor(y/((C1.h-22)/Math.max(1,X.S.tr.length))),0,X.S.tr.length-1);
const hear1=k=>X.hear(`i 1 .02 ${r3(dur())} ${101+k} 0 .8 .5 ${X.S.tr[k]?.t||0} 20 12000`,k?`Generation ${k}.`:'The voice, before it goes into the room.');
cv.onpointerdown=e=>{if(e.button||!GEN.length)return;e.preventDefault();cv.focus({preventScroll:true});const[x,y]=at(cv,e),k=rowAt(y);if(x<L0){X.keep();X.S.tr[k].on^=1;return X.done()}if(X.play)return X.halt();sel=k;act={x,k,s:X.S.tr[k].s,was:JSON.stringify(X.S)};try{cv.setPointerCapture(e.pointerId)}catch{}X.done()};cv.onpointermove=e=>{if(!act)return;const[x]=at(cv,e);if(!act.m&&Math.abs(x-act.x)<4)return;act.m=1;X.S.tr[act.k].s=r3(Math.max(0,act.s+(x-act.x)/(C1.w-L0-8)*act.E));A.draw(0)};cv.addEventListener('pointerdown',()=>{if(act)act.E=Math.max(A.end(),1)});cv.onpointerup=cv.onpointercancel=()=>{const a=act;act=null;if(!a)return;if(a.m){X.undo.push(a.was);X.redo=[];X.S.way='own';$('#way').value='own';return X.done()}hear1(a.k)};cv.onkeydown=e=>{const t=X.S.tr[sel];if(e.key===' '){e.preventDefault();$('#play').click()}else if(t&&/^Arrow/.test(e.key)){e.preventDefault();if(/Up|Down/.test(e.key)){sel=clamp(sel+(e.key==='ArrowDown'?1:-1),0,X.S.tr.length-1);X.done()}else{X.keep();t.s=r3(Math.max(0,t.s+(e.key==='ArrowRight'?.25:-.25)));X.done()}}};
function panel(){const t=X.S.tr[sel];$('#one').hidden=!t||!GEN.length;if(!t)return;$('#onet').textContent=sel?`Generation ${sel}`:'Generation 0, the voice itself';for(const k of['s','l','p','t','lo','hi'])$('#t-'+k).value=k==='lo'||k==='hi'?Math.log2(t[k]/20)/Math.log2(600)*100:t[k];$('#t-lot').textContent=t.lo+' Hz';$('#t-hit').textContent=t.hi+' Hz'}
for(const k of['s','l','p','t','lo','hi'])$('#t-'+k).onchange=()=>{X.keep();const x=v('t-'+k),t=X.S.tr[sel];t[k]=k==='lo'||k==='hi'?Math.round(20*600**(x/100)):x;if(k==='s')X.S.way='own',$('#way').value='own';X.done();if(k!=='s')X.hear(A.events().find(e=>e.g===sel)?.row(.02,0)||'')};
/* ---- the room ---- */
const S0=()=>X.S,tell=()=>{const S=S0();$('#rbox').hidden=S.kind!=='room';$('#cbox').hidden=S.kind!=='chord';$('#mbox').hidden=S.kind!=='mine';['a','b','c','d'].forEach((k,i)=>{$('#d'+k).value=i===3?S.dim[3]:Math.log(S.dim[i]/.1)/Math.log(400)*100;$('#d'+k+'t').textContent=i===3?S.dim[3].toFixed(2)+' s':S.dim[i].toFixed(2)+' m'});if(S.kind==='room'){const l=S.dim.slice(0,3).map((x,i)=>[171.5/x,['length','width','height'][i]]).sort((a,b)=>a[0]-b[0]);$('#res').innerHTML='The deepest tones that stand in this room: '+l.map(([f,n])=>`${f.toFixed(1)} Hz${f>25?`, near ${nm(69+12*Math.log2(f/440))}`:', too deep to hear'}, from the ${n}`).join('. ')+`. Below 300 Hz it has ${modes(S.dim,300).length} resonances.`}else if(S.kind==='chord'){const k=keys(S.ch);$('#res').textContent=k.length?`This room can ring only on ${k.map(nm).join(', ')}, and on their first partials.`:'Write notes with their octave, for example A2 E3 C4.'}else $('#res').textContent=mine?'Your room is here. It stays on your computer.':'Clap once, sharply, and wait until it is quiet.'};
const ch=f=>{X.keep();if(X.play)X.halt();f();tell();X.done()};$('#src').innerHTML=Object.entries(VO).map(([k,q])=>`<option value="${k}">${q[0]}</option>`).join('')+'<option value="own" hidden>Your own voice</option>';$('#src').onchange=()=>ch(()=>X.S.src=$('#src').value);$('#kind').onchange=()=>ch(()=>X.S.kind=$('#kind').value);$('#path').onchange=()=>ch(()=>X.S.path=$('#path').value);$('#pre').innerHTML='<option value="">Choose</option>'+Object.entries(ROOMS).map(([k,r])=>`<option value="${k}">${r[0]}</option>`).join('');$('#pre').onchange=()=>{const r=ROOMS[$('#pre').value];if(r)ch(()=>X.S.dim=[...r[1]]);$('#pre').value=''};['a','b','c','d'].forEach((k,i)=>$('#d'+k).oninput=()=>{X.S.dim[i]=i===3?v('dd'):+(.1*400**(v('d'+k)/100)).toFixed(2);tell();X.done()});$('#ch').onchange=()=>ch(()=>X.S.ch=$('#ch').value);$('#ng').onchange=()=>ch(()=>X.S.n=v('ng'));$('#ng').oninput=()=>$('#ngt').textContent=v('ng');$('#go').onclick=()=>{if(X.play)X.halt();make()};
$('#way').onchange=()=>{const w=$('#way').value;if(w==='own'||!GEN.length)return;ch(()=>arrange(w))};$('#gap').onchange=()=>ch(()=>{X.S.gap=v('gap');if(X.S.way!=='own')arrange(X.S.way)});
$('#clap').onclick=()=>{let h=response(X.S.kind==='mine'?{...X.S,kind:'room'}:X.S,0);if(X.S.kind==='mine'){if(!mine)return say('Clap first.',1);h=mine}say('This is the answer of the room to one clap.');const c=new AudioContext({sampleRate:SR}),b=c.createBuffer(1,h.length,SR);b.copyToChannel(norm(h),0);const s=c.createBufferSource();s.buffer=b;s.connect(c.destination);s.start();s.onended=()=>c.close()};
const own=async(x,t)=>{let m=0;for(const y of x)m=Math.max(m,Math.abs(y));if(m<.004)throw Error('There is nothing to hear in this recording.');if(t==='room'){let p=0;while(Math.abs(x[p])<m*.5)p++;const n=Math.min(x.length-p,Math.floor(SR*2.4)),h=new Float64Array(n);for(let i=0;i<n;i++)h[i]=x[p+i]/m*(i>n*.85?(n-i)/(n*.15):1);mine=even(h,.95);mineId++;ch(()=>X.S.kind='mine');$('#kind').value='mine';return say('This is your room. Now play a voice into it.')}const k='own'+(++on);const y=new Float32Array(Math.min(x.length,SR*40)+Math.floor(SR*.6));y.set(x.length>SR*40?x.subarray(0,SR*40):x);store.set(k,level(y));ch(()=>X.S.src=k);$('#src').value='own';say('Your voice is here. Now play it into the room.')};let on=0,rec=null;
const record=(b,label,max,t)=>$(b).onclick=async()=>{if(rec)return rec.stop();let st;try{st=await navigator.mediaDevices.getUserMedia({audio:{echoCancellation:false,noiseSuppression:false,autoGainControl:false}})}catch{return say('The microphone is not allowed to listen.',1)}const m=new MediaRecorder(st),D=[];m.ondataavailable=e=>D.push(e.data);m.onstop=async()=>{st.getTracks().forEach(t=>t.stop());clearTimeout(z);rec=null;$(b).textContent=label;try{await own(mono(await dec().decodeAudioData(await new Blob(D).arrayBuffer())),t)}catch(e){say(e.message||'The recording could not be read.',1)}};rec=m;m.start();const z=setTimeout(()=>m.stop(),max);$(b).textContent='Stop the recording';say(t==='room'?'Clap once now, and wait.':'Say where you are, and what you hear.')};record('#mic','Record your voice',40000);record('#cmic','Record a clap in your room',5000,'room');
for(const[i,t]of[['#file',''],['#cfile','room']])$(i).onchange=async e=>{const f=e.target.files[0];e.target.value='';if(f)try{await own(mono(await dec().decodeAudioData(await f.arrayBuffer())),t)}catch(er){say(er.message.startsWith('There')?er.message:'This file cannot be read. Try a WAV or an MP3.',1)}};
A.show=()=>{const S=X.S;$('#src').value=VO[S.src]?S.src:'own';for(const k of['kind','path','ch','way','gap'])$('#'+k).value=S[k];$('#ng').value=S.n;$('#ngt').textContent=S.n;tell()};A.restore=async()=>{if(!VO[X.S.src]&&!store.has(X.S.src))X.S.src='slt';if(X.S.kind==='mine'&&!mine)X.S.kind='room';await make()};A.forget=1;
/* wire and clock */
let on2={};const live=(i,n,ch)=>$(i).onclick=async()=>{if(X.play)X.halt();try{X.first();await X.ready();await X.eng.ac.resume()}catch{return}if(/loading/.test($('#say').textContent))say('');const a=on2[n]=!on2[n];for(const q of $$(`[data-ch]`))X.ch(q.dataset.ch,q.value);if(!on2['r'+n]){on2['r'+n]=1;X.read(`i ${n} 0 36000`)}X.ch(ch,+a);$(i).textContent=a?'Stop it':(n===2?'Stretch the wire':'Start the clock')};live('#wire',2,'won');live('#clock',3,'con');$$('[data-ch]').forEach(q=>q.oninput=()=>X.ch(q.dataset.ch,q.value));
const start0=X.start;$('#play').addEventListener('click',()=>{on2={};$('#wire').textContent='Stretch the wire';$('#clock').textContent='Start the clock'},true);
const EX={his:{title:'My Room, Thirteen Times',src:'slt',dim:[5.2,4.1,2.6,.55],n:12,way:'his'},canon:{title:'Thirteen of Me',src:'rms',dim:[3,3.2,14,1.6],n:12,way:'canon',gap:2.5},chord:{title:'A Room in A Minor',src:'slt',kind:'chord',ch:'A2 E3 A3 C4 E4 G4 B4',n:9,way:'canon',gap:4},fan:{title:'The Fan',src:'drb',dim:[21,13,8,1.1],n:10,way:'fan',gap:3},many:{title:'Moving House',src:'slt',kind:'chord',path:'other',ch:'D2 A2 D3 F3 C4 E4',n:8,way:'tune',gap:5}};$('#exs').onclick=async e=>{const b=e.target.closest('[data-x]');if(!b||busy)return;X.keep();if(X.play)X.halt();X.S={...A.fresh(),...structuredClone(EX[b.dataset.x]),by:'Dr.B & Dr.C'};sel=0;X.all();await make();X.head=0;X.all();$('#desk').scrollIntoView({block:'nearest'});X.start(0)};
A.ctl=['room','vol'];X.init();self.SIT=X;X.A=A;X.make=make;Object.defineProperty(X,'GEN',{get:()=>GEN});X.process=process;
