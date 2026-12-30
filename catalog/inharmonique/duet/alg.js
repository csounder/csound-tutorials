/* The algorithms of a duet for one pianist, once in JavaScript for the picture, and once in Csound. After Jean-Claude Risset, 1989 and 1992. Dr.B & Dr.C, December 30, 2026 */
export const RUN=[[2,4,5,7,9,11,12,14,16],[-1,-3,-5,-7,-8,-10,-12,-13,-15],[2,0,2,0,2,0,2,0,2],[4,7,12,16,19,24,28,31,36]],HARM=[12,19,24,28,31,34,36];
const cl=(x,a,b)=>Math.min(b,Math.max(a,x));
/* each one: name, what it does, sliders [name, from, to, step, start, unit] */
export const ALG={
 double:{t:'Double',c:'#ffb45e',w:'First you play alone. When the music comes back, certain keys call an ornament, and it takes its speed from you.',p:[['Which keys call it',0,4095,1,2064,'pcs'],['How many notes',2,9,1,5],['It stays silent for the first … seconds',0,30,.5,0,'s'],['Run up, run down, trill, broken chord',0,3,1,0,['run up','run down','trill','broken chord']]]},
 mirror:{t:'Mirrors',c:'#7cc0ff',w:'Each key is reflected at a line on the keyboard, a little later. Up becomes down.',p:[['The line',36,96,.5,69,'key'],['After … seconds',0,2,.005,.125,'s'],['A second line, twice as late',35,96,.5,35,'key0']]},
 ext:{t:'Extensions',c:'#5fe0a0',w:'Your notes come back in other places of the keyboard. Your arpeggio becomes longer than your arms.',p:[['First voice, half-tones',-60,60,1,-40],['After … seconds',0,2,.01,.4,'s'],['Second voice, half-tones (0 = none)',-60,60,1,28],['After … seconds',0,2,.01,.2,'s']]},
 fractal:{t:'Fractals',c:'#ff7a6b',w:'Each note gets a tower of others, an octave and a half-tone apart. Then an octave up sounds like a half-tone down.',p:[['Distance, half-tones',5,19,1,13],['How many',1,6,1,5],['After … seconds',0,1.2,.002,.566,'s']]},
 stretch:{t:'Stretch',c:'#ff9ad5',w:'A second pianist with a keyboard made of rubber. All your intervals are pulled apart, more and more.',p:[['Stretched at the beginning',.5,3,.05,1.3,'×'],['And at the end',.5,3,.05,2.7,'×'],['This key stays where it is',24,84,1,48,'key']]},
 res:{t:'Resonances',c:'#b9a5ff',w:'You press your keys without a sound. The computer plays short notes, and your open strings answer.',p:[['Notes for each string',1,24,1,9],['Seconds between them',.05,.6,.01,.16,'s'],['Their order',1,6,1,3]]},
 updown:{t:'Up Down',c:'#ffe27a',w:'One key, and an arpeggio runs through the octaves until you press the next one.',p:[['Its speed comes from',0,2,1,2,['your last three notes','the pitch','the loudness']],['How many notes',2,24,1,10],['Direction',0,2,1,2,['up','down','by turns']],['Steps, half-tones',1,12,1,4],['and then',1,12,1,3],['and then',1,12,1,5]]},
 metro:{t:'Metronomes',c:'#9fe8e0',w:'Repeat one key, and the computer goes on with it, in your tempo. The key beside it switches it off.',p:[['An accent on every … beat',1,12,1,4],['Loudness of the pulses',.1,1,.01,.6]]},
 echo:{t:'Echo',c:'#d0d6e8',w:'From 1992. The echo comes in another key and in another tempo.',p:[['Half-tones',-36,36,1,7],['How much slower',1,3,.05,1.5,'×'],['After … seconds',0,4,.05,1,'s']]},
 none:{t:'You alone',c:'#666',w:'Nobody answers. This is also a scene.',p:[]}};
export const AK=Object.keys(ALG),fresh=a=>ALG[a].p.map(q=>q[4]);
/* one partner in one scene. push(t,k,d,z,tag) receives what it plays; tag allows to take it back */
export function partner(a,p,sc,out){const st={last:-9,io:.5,q:[],n:0,run:0,dir:1,when:{},pul:{},anc:-9};
 const o=(t,k,d,z,tag)=>{k=Math.round(k);if(k>=21&&k<=108)out({t,k,d:Math.max(.05,d),z:cl(z,.04,1),tag})};
 return{st,note(t,k,d,z){const gap=t-st.last;if(st.last>=0&&gap>.02)st.io=cl(gap,.12,1.2);const pre=st.last;st.last=t;
  if(a==='double'){if((p[0]>>((k%12+12)%12)&1)&&t-sc.t0>=p[2]){const dt=st.io/p[1];for(let j=0;j<p[1];j++)o(t+dt*(j+1),k+RUN[p[3]][j],dt*1.2,z*.72)}}
  else if(a==='mirror'){o(t+p[1],2*p[0]-k,d,z*.9);if(p[2]>35)o(t+2*p[1],2*p[2]-k,d,z*.75)}
  else if(a==='ext'){if(p[0])o(t+p[1],k+p[0],d,z*.9);if(p[2])o(t+p[3],k+p[2],d,z*.75)}
  else if(a==='fractal'){const J=[1,-1,2,-2,3,-3];for(let j=0;j<p[1];j++)o(t+p[2],k+p[0]*J[j],d,z*.62)}
  else if(a==='stretch'){const c=p[0]+(p[1]-p[0])*cl((t-sc.t0)/sc.len,0,1);o(t,p[2]+(k-p[2])*c,d,z*.85)}
  else if(a==='res'){out({t,k,d,z,res:1});for(let j=0;j<p[0]&&.15+j*p[1]<d;j++)o(t+.15+j*p[1],k+HARM[(j*p[2])%7],.07,z*.8)}
  else if(a==='updown'){if(gap>1.5)st.q=[];else st.q.push(gap);if(st.q.length>3)st.q.shift();st.n=gap>1.5?0:st.n+1;let dt;if(p[0]===0){if(st.n%4!==3)return;dt=cl((st.q[0]+st.q[1]+st.q[2])/6,.03,.5)}else dt=p[0]===1?cl(.3*2**((36-k)/18),.03,.5):cl(.34*2**(-4*z),.02,.4);
   out({cut:st.run,t});st.run++;const s=p[2]===0?1:p[2]===1?-1:st.dir;if(p[2]===2)st.dir=-st.dir;let q=k;for(let j=0;j<p[1];j++){q+=s*p[3+j%3];o(t+dt*(j+1),q,dt*1.6,z*(.85-.03*j),st.run)}}
  else if(a==='metro'){let sw=0;for(const x of[k-1,k+1])if(st.pul[x]){out({stop:x,t});delete st.pul[x];sw=1}const w=st.when[k];st.when[k]=t;if(!sw&&!st.pul[k]&&w!=null&&t-w<2&&t-w>.08){st.pul[k]=1;out({pulse:k,t:t+(t-w),per:t-w,z:p[1]*Math.max(.3,z),ac:p[0]})}}
  else if(a==='echo'){if(gap>.8||pre<0)st.anc=t;o(t+p[2]+(t-st.anc)*(p[1]-1),k+p[0],d*p[1],z*.78)}
 }}}
/* the whole answer to a written part. N: [{s,k,d,z}], scenes: [{len,q:[{a,p}]}] */
export function answer(N,SC){const R=[];let t0=0;SC.forEach((sc,ix)=>{const s={t0,len:sc.len},end=t0+sc.len,L=N.map((n,i)=>({...n,i})).filter(n=>n.s>=t0-1e-6&&n.s<end-1e-6).sort((a,b)=>a.s-b.s||a.k-b.k);sc.q.forEach((q,qi)=>{let src=0;const got=[],pul=[],P=partner(q.a,q.p,s,e=>{if(e.cut!=null){for(const g of got)if(g.tag===e.cut&&g.t>=e.t-1e-6)g.dead=1}else if(e.stop!=null){for(const x of pul)if(x.k===e.stop&&!x.end)x.end=e.t}else if(e.pulse!=null)pul.push({k:e.pulse,...e,src});else got.push({...e,src,sc:ix,a:q.a,qi})});for(const n of L){src=n.i;P.note(n.s,n.k,n.d,n.z)}for(const x of pul){let j=0;for(let t=x.t;t<(x.end||end)-1e-6&&j<900;t+=x.per)got.push({t,k:x.k,d:.09,z:x.z*(j++%x.ac?.7:1),src:x.src,sc:ix,a:q.a,qi})}R.push(...got.filter(g=>!g.dead))});t0=end});return R.sort((a,b)=>a.t-b.t)}
/* ---- the same in Csound ---- */
export const CS=`; ==== the partner. Copy everything from here to the next long line into a CSD of yours ====
giRun   ftgen 0, 0, -36, -2, 2,4,5,7,9,11,12,14,16, -1,-3,-5,-7,-8,-10,-12,-13,-15, 2,0,2,0,2,0,2,0,2, 4,7,12,16,19,24,28,31,36
giHarm  ftgen 0, 0, -7, -2, 12, 19, 24, 28, 31, 34, 36
giPar   ftgen 0, 0, -40, -2, 0       ; what the scene says: 20 places for each of two partners
giMem   ftgen 0, 0, -40, -2, 0       ; what a partner remembers
giWhen  ftgen 0, 0, -256, -2, -99    ; when was this key pressed the last time?
giPulse ftgen 0, 0, -256, -2, 0      ; is there a pulse on this key?
giT0    init 0
giLen   init 60

instr 1                              ; a new scene. p4 its length, p5 and p12 the numbers of two partners, then six settings for each
giT0    = times:i()
giLen   = p4
 tableiw p5, 0, giPar
 tableiw p6, 1, giPar
 tableiw p7, 2, giPar
 tableiw p8, 3, giPar
 tableiw p9, 4, giPar
 tableiw p10, 5, giPar
 tableiw p11, 6, giPar
 tableiw p12, 20, giPar
 tableiw p13, 21, giPar
 tableiw p14, 22, giPar
 tableiw p15, 23, giPar
 tableiw p16, 24, giPar
 tableiw p17, 25, giPar
 tableiw p18, 26, giPar
ix      = 0
while ix < 40 do
 tableiw (ix % 20 == 0 ? -99 : (ix % 20 == 1 ? .5 : (ix % 20 == 4 ? 1 : 0))), ix, giMem
 ix     += 1
od
ix      = 0
while ix < 256 do
 tableiw -99, ix, giWhen
 tableiw 0, ix, giPulse
 ix     += 1
od
 turnoff
endin

instr 2                              ; somebody plays a note. p4 key, p5 loudness from 0 to 1
isilent = (tablei:i(0, giPar) == 6 || tablei:i(20, giPar) == 6 ? 1 : 0)
if isilent == 0 then
 schedule giYou, 0, p3+.1, p4, p5, .42
else
 schedule 60, 0, p3, p4, p5          ; the string is open, and says nothing
endif
if tablei:i(0, giPar) > 0 then
 schedule 3, 0, p3, p4, p5, 0
endif
if tablei:i(20, giPar) > 0 then
 schedule 3.5, 0, p3, p4, p5, 20
endif
 turnoff
endin

opcode Say, 0, iiii                  ; the partner plays: when, key, how long, how loud
iw, ik, id, iz xin
ik      = round(ik)
if ik >= 21 && ik <= 108 then
 schedule giMe, iw, max(id, .05)+.1, ik, limit(iz, .04, 1), .6
endif
endop

instr 3                              ; the partner thinks. p6 = 0 or 20, the first or the second one
io      = p6
ia      = tablei:i(io, giPar)
i1      = tablei:i(io+1, giPar)
i2      = tablei:i(io+2, giPar)
i3      = tablei:i(io+3, giPar)
i4      = tablei:i(io+4, giPar)
i5      = tablei:i(io+5, giPar)
i6      = tablei:i(io+6, giPar)
inow    = times:i()
ilast   = tablei:i(io, giMem)
igap    = inow-ilast
if ilast >= 0 && igap > .02 then
 tableiw limit(igap, .12, 1.2), io+1, giMem
endif
iper    = tablei:i(io+1, giMem)      ; seconds between your notes
 tableiw inow, io, giMem
ix      = 0
if ia == 1 then                      ; ---- Double: certain keys call an ornament
 if (int(i1/2^(p4 % 12)) % 2) == 1 && inow-giT0 >= i3 then
  while ix < i2 do
   Say iper/i2*(ix+1), p4+tablei:i(i4*9+ix, giRun), iper/i2*1.2, p5*.72
   ix   += 1
  od
 endif
elseif ia == 2 then                  ; ---- Mirrors: 2 times the line, minus the key
  Say i2, 2*i1-p4, p3, p5*.9
 if i3 > 35 then
  Say 2*i2, 2*i3-p4, p3, p5*.75
 endif
elseif ia == 3 then                  ; ---- Extensions: other places, a little later
 if i1 != 0 then
  Say i2, p4+i1, p3, p5*.9
 endif
 if i3 != 0 then
  Say i4, p4+i3, p3, p5*.75
 endif
elseif ia == 4 then                  ; ---- Fractals: a tower, upwards and downwards by turns
 while ix < i2 do
  Say i3, p4+i1*(int(ix/2)+1)*(ix % 2 == 0 ? 1 : -1), p3, p5*.62
  ix    += 1
 od
elseif ia == 5 then                  ; ---- Stretch: the distance to one key, times a number that grows
  Say 0, i3+(p4-i3)*(i1+(i2-i1)*limit((inow-giT0)/giLen, 0, 1)), p3, p5*.85
elseif ia == 6 then                  ; ---- Resonances: short notes that wake up your open strings
 while ix < i1 && .15+ix*i2 < p3 do
  Say .15+ix*i2, p4+tablei:i((ix*i3) % 7, giHarm), .07, p5*.8
  ix    += 1
 od
elseif ia == 7 then                  ; ---- Up Down: an arpeggio, until the next key
 icnt   = (igap > 1.5 ? 0 : tablei:i(io+2, giMem)+1)
 tableiw icnt, io+2, giMem
 ig1    = tablei:i(io+7, giMem)
 ig2    = tablei:i(io+8, giMem)
 tableiw ig2, io+7, giMem
 tableiw igap, io+8, giMem
 igo    = (i1 == 0 && icnt % 4 != 3 ? 0 : 1)
 if igo == 1 then
  idt   = (i1 == 0 ? limit((ig1+ig2+igap)/6, .03, .5) : (i1 == 1 ? limit(.3*2^((36-p4)/18), .03, .5) : limit(.34*2^(-4*p5), .02, .4)))
  irun  = tablei:i(io+3, giMem)+1
  tableiw irun, io+3, giMem          ; an older arpeggio sees this number, and stops
  isign = (i3 == 0 ? 1 : (i3 == 1 ? -1 : tablei:i(io+4, giMem)))
  if i3 == 2 then
   tableiw -isign, io+4, giMem
  endif
  schedule 4+io/100, idt, .01, p4, p5, io, irun, idt, isign, 0
 endif
elseif ia == 8 then                  ; ---- Metronomes: a repeated key goes on by itself
 isw    = 0
 if tablei:i(p4-1, giPulse) > 0 || tablei:i(p4+1, giPulse) > 0 then
  isw   = 1
 endif
 tableiw 0, p4-1, giPulse            ; the keys beside it switch it off
 tableiw 0, p4+1, giPulse
 iwhen  = tablei:i(p4, giWhen)
 tableiw inow, p4, giWhen
 if isw == 0 && tablei:i(p4, giPulse) == 0 && inow-iwhen < 2 && inow-iwhen > .08 then
  tableiw inow, p4, giPulse
  schedule 5+p4/1000, inow-iwhen, .01, p4, i2*max(.3, p5), inow-iwhen, i1, 0, inow
 endif
elseif ia == 9 then                  ; ---- Echo: another key, another tempo
 if igap > .8 || ilast < 0 then
  tableiw inow, io+6, giMem          ; a new phrase begins
 endif
  Say i3+(inow-tablei:i(io+6, giMem))*(i2-1), p4+i1, p3*i2, p5*.78
endif
 turnoff
endin

instr 4                              ; one step of an arpeggio, and then the next one
if tablei:i(p6+3, giMem) == p7 then
 ikey   = p4+p9*tablei:i(p6+4+(p10 % 3), giPar)
  Say 0, ikey, p8*1.6, p5*(.85-.03*p10)
 if p10+1 < tablei:i(p6+2, giPar) then
  schedule p1, p8, .01, ikey, p5, p6, p7, p8, p9, p10+1
 endif
endif
 turnoff
endin

instr 5                              ; one beat of a pulse, and then the next one
if tablei:i(p4, giPulse) == p9 && times:i()-giT0 < giLen-.001 then
  Say 0, p4, .09, p5*(p8 % p7 == 0 ? 1 : .7)
 schedule p1, p6, .01, p4, p5, p6, p7, p8+1, p9
endif
 turnoff
endin
; ==== the end of the partner ====`;
export const STR=`instr 60                             ; an open string. It hears everything that sounds, and answers
ihz    = cpsmidinn(p4)
ain    = (gaL+gaR)*.0045
a1     streson ain, ihz, .992
a2     streson ain, ihz*1.0011, .991
aenv   = linsegr:a(0, .08, 1, .4, 0)
aout   = butterhp(a1+a2, 40)*aenv
gaL    = gaL+aout*.6
gaR    = gaR+aout*.5
endin`;
