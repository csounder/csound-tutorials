/* The Csound Gardener: eight seeds, the weather, the bees, and the three ways to take a garden home. In homage to Rory Walsh. Dr.B & Dr.C, December 30, 2026 */
const I=Math.trunc;export const R=x=>+(+x).toFixed(4);
/* a channel: [name, label, from, to, at the beginning, skew, step] */
export const SEED={
cabbage:{t:'Cabbage',w:'Many leaves, one behind the other: six saws, a little out of tune',ch:[['cut','Sunlight',120,9000,1500,.35,1],['res','Bite',0,.85,.25,1,.01],['leaves','Between the leaves',0,60,14,.6,.1],['attack','It opens',.005,2,.12,.4,.001],['release','It closes',.05,5,.9,.4,.01]],c:`instr 1                              ; CABBAGE: six saws, a little out of tune
icps  = cpsmidinn(p4)
kcut  = port(chnget:k("cut"), .03, chnget:i("cut"))
kspr  = port(chnget:k("leaves"), .05, chnget:i("leaves"))
kenv  madsr chnget:i("attack"), .4, .8, chnget:i("release")
a1    vco2 .25, icps*cent(kspr)
a2    vco2 .25, icps*cent(-.8*kspr)
a3    vco2 .25, icps*cent(.45*kspr)
a4    vco2 .25, icps*cent(-.35*kspr)
a5    vco2 .25, icps*cent(1.3*kspr)
a6    vco2 .25, icps*.5, 2, .5
kfc   = limit(kcut*(.45+.55*kenv)*(.6+.6*p5), 60, 14000)
aL    moogladder a1+a3+a4*.4+a6*.8, kfc, chnget:k("res")
aR    moogladder a2+a5+a4*.4+a6*.8, kfc, chnget:k("res")
gaL   = gaL+aL*kenv*p5*1.15
gaR   = gaR+aR*kenv*p5*1.15
endin`},
bamboo:{t:'Bamboo',w:'A plucked string in a hollow tube',ch:[['bright','Freshly cut',400,9000,3200,.4,1],['ring','It rings for',.1,5,1.6,.5,.01],['tube','The tube',.25,4,1,.5,.01],['hollow','How hollow',0,.93,.72,1,.01],['breath','A knock',0,1,.35,1,.01]],c:`instr 1                              ; BAMBOO: a plucked string in a hollow tube
icps  = cpsmidinn(p4)
irng  = chnget:i("ring")
xtratim .1
kbri  = port(chnget:k("bright"), .03, chnget:i("bright"))
aplk  pluck .8, icps, icps, 0, 1
aplk  tone aplk, kbri
aknk  = butterbp(rand:a(expon:a(1, .02, .001)), 1400, 900)*chnget:k("breath")*2
ktub  = port(icps*chnget:k("tube"), .05, icps*chnget:i("tube"))
atub  vcomb aplk+aknk, chnget:k("hollow")*1.2, 1/limit(ktub, 30, 5000), .05
asig  = (aplk+aknk+dcblock2(atub)*.45)*expsegr:a(1, irng, .01, .1, .001)*p5
aL, aR pan2 asig*1.25, .3+.4*((p4%7)/6)
gaL   = gaL+aL
gaR   = gaR+aR
endin`},
bluebell:{t:'Bluebell',w:'A small bell of two sine waves. One modulates the other',ch:[['ratio','The form of the bell',.5,7,3.53,.6,.01],['index','How much metal',0,12,3.2,.6,.01],['decay','It rings for',.2,9,3.5,.5,.01],['shimmer','Dew',0,12,3,1,.1]],c:`instr 1                              ; BLUEBELL: one sine wave modulates another one
icps  = cpsmidinn(p4)
idec  = chnget:i("decay")
xtratim .15
krat  = port(chnget:k("ratio"), .05, chnget:i("ratio"))
kndx  = port(chnget:k("index"), .03, chnget:i("index"))*expseg:k(1, idec, .05)*(.4+p5)
amod  = poscil:a(kndx*icps*krat, icps*krat)
kshi  = chnget:k("shimmer")
aL    = poscil:a(1, icps+kshi*.5+amod)
aR    = poscil:a(1, icps-kshi*.5+amod)
aenv  = transegr:a(0, .003, 2, 1, idec, -5, .001, .15, 0, 0)*p5*.27
gaL   = gaL+aL*aenv
gaR   = gaR+aR*aenv
endin`},
nettle:{t:'Nettle',w:'It stings: one saw, one filter, and a sharp envelope',ch:[['cut','The stem',60,3000,320,.4,1],['res','The sting',0,.95,.72,1,.01],['env','How deep it goes',0,6,3.4,1,.01],['decay','How long it burns',.03,1.5,.24,.5,.01],['drive','Poison',1,12,3,.6,.1]],c:`instr 1                              ; NETTLE: it stings
icps  = cpsmidinn(p4)
kcut  = port(chnget:k("cut"), .02, chnget:i("cut"))
kenv  = expsegr:k(1, chnget:i("decay"), .02, .05, .001)
kfc   = limit(kcut*2^(chnget:k("env")*kenv*(.4+.8*p5)), 40, 12000)
asig  = vco2(.5, icps)+vco2(.35, icps*.5, 10)
asig  moogladder asig, kfc, chnget:k("res")
kdrv  = chnget:k("drive")
asig  = tanh(asig*kdrv)/(1+.16*kdrv)
asig  = asig*linsegr:a(0, .003, 1, .06, 0)*p5*.62
gaL   = gaL+asig
gaR   = gaR+asig
endin`},
mushroom:{t:'Mushroom',w:'Round and soft, close to the ground. A tone that falls',ch:[['fall','How far it falls',0,36,14,.6,.1],['speed','How fast',.01,.4,.06,.5,.001],['decay','How long',.05,3,.7,.5,.01],['spores','Spores',0,1,.25,.6,.01],['round','The hat',0,1,.4,1,.01]],c:`instr 1                              ; MUSHROOM: a round tone that falls
icps  = cpsmidinn(p4-12)
idec  = chnget:i("decay")
xtratim .1
kfl   = 2^(chnget:k("fall")*expseg:k(1, chnget:i("speed")*4, .002)/12)
asig  = poscil:a(1, icps*kfl)
asig  = tanh(asig*(1+4*chnget:k("round")))*.8
aspo  = butterbp(rand:a(expon:a(1, .05+idec*.2, .001)), icps*9, icps*6)*chnget:k("spores")*2.2
asig  = (asig+aspo)*transegr:a(0, .002, 1, 1, idec, -4, 0, .05, 0, 0)*p5*.95
aL, aR pan2 asig, .5+.25*sin(p4)
gaL   = gaL+aL
gaR   = gaR+aR
endin`},
fern:{t:'Fern',w:'It unrolls: one partial after the other comes out',ch:[['unroll','It unrolls in',.05,8,2.2,.5,.01],['tips','How many tips',1,12,8,1,1],['tilt','Young or old',.2,2.5,1.05,1,.01],['curl','How curled',0,40,9,.6,.1],['release','It rolls up in',.05,5,1.2,.5,.01]],c:`opcode FernTip, aa, iiiikk            ; one tip, and then the next one
icps, in1, inum, iunr, ktil, kcur xin
aL    init 0
aR    init 0
if in1 < inum then
 aL, aR FernTip icps, in1+1, inum, iunr, ktil, kcur
endif
kamp  = in1^(-ktil)*(1+.35*oscili:k(1, .13*in1+.2))
asig  = poscil:a(1, limit(icps*in1*cent(kcur*sin(in1*2.4)), 20, 15000))*kamp*linseg:a(0, iunr*(in1-1)/inum+.004, 0, iunr/inum+.02, 1, 1, 1)
ipan  = .5+.38*sin(in1*1.7)
aL    = aL+asig*(1-ipan)
aR    = aR+asig*ipan
      xout aL, aR
endop
instr 1                              ; FERN: it unrolls
ktil  = port(chnget:k("tilt"), .05, chnget:i("tilt"))
aL, aR FernTip cpsmidinn(p4), 1, chnget:i("tips"), chnget:i("unroll"), ktil, chnget:k("curl")
aenv  = linsegr:a(0, .02, 1, chnget:i("release"), 0)*p5*.23
gaL   = gaL+aL*aenv
gaR   = gaR+aR*aenv
endin`},
dandelion:{t:'Dandelion',w:'Blow, and a hundred small tones fly away',ch:[['wind','Wind',1,40,14,.6,.1],['height','How high they fly',0,48,24,1,1],['size','How big they are',.02,.8,.16,.5,.01],['order','Lawn or meadow',0,1,1,1,1],['wide','How far',0,1,.8,1,.01]],c:`instr 1                              ; DANDELION: each tone lets others fly away
kenv  linsegr 1, .4, 0
if metro(chnget:k("wind")*kenv+.5) == 1 && kenv > .05 then
 kup   = random:k(0, chnget:k("height")+.99)
 kup   = (chnget:k("order") > .5 ? int(kup/12)*12+int((kup%12)/12*5)*2+(int((kup%12)/12*5) > 2 ? 1 : 0) : kup)
 kpan  = .5+(random:k(0, 1)-.5)*chnget:k("wide")
      event "i", 2, random:k(0, .05), chnget:k("size")*random:k(.7, 1.6), p4+kup, p5*kenv*random:k(.3, 1), kpan
endif
endin
instr 2                              ; one of them
asig  = poscil:a(1, cpsmidinn(p4))+.25*poscil:a(1, cpsmidinn(p4)*2.003)
asig  = asig*transeg:a(0, .004, 1, 1, max(p3-.02, .01), -3, .01, .015, 0, 0)*p5*.6
aL, aR pan2 asig, p6
gaL   = gaL+aL
gaR   = gaR+aR
endin`},
reed:{t:'Reed',w:'It bends in the wind and hums',ch:[['pressure','The wind',0,1,.55,1,.01],['mouth','The mouth',300,3500,950,.5,1],['sway','It sways',0,60,14,.6,.1],['rush','A rustle',0,1,.25,.7,.01],['attack','It wakes up in',.01,1.5,.09,.5,.01]],c:`instr 1                              ; REED: it hums in the wind
kprs  = port(chnget:k("pressure"), .05, chnget:i("pressure"))
kvib  = cent(chnget:k("sway")*oscili:k(1, 4.6+randi:k(.5, 1))*linseg:k(0, .4, 0, .6, 1, 1, 1))
khz   = cpsmidinn(p4)*kvib
kenv  linsegr 0, chnget:i("attack"), 1, .16, 0
asig  = vco2(.5, khz, 2, .5-.32*kprs*kenv)
arsh  = pinker()*chnget:k("rush")*.6*kenv
kmou  = port(chnget:k("mouth"), .04, chnget:i("mouth"))
asig  = asig+arsh
asig  = tone(asig, khz*(1.5+7*kprs*kenv))*.7+butterbp(asig, kmou, kmou*.25)*1.3
asig  = asig*kenv*p5*.48
aL, aR pan2 asig, .5+.2*sin(p4*1.3)
gaL   = gaL+aL
gaR   = gaR+aR
endin`}};
export const pos=(w,v)=>{const u=(v-w.lo)/((w.hi-w.lo)||1);return Math.pow(Math.min(1,Math.max(0,u)),w.sk)},val=(w,p)=>{const v=w.lo+(w.hi-w.lo)*Math.pow(Math.min(1,Math.max(0,p)),1/w.sk);return R(Math.min(w.hi,Math.max(w.lo,w.st>0?Math.round((v-w.lo)/w.st)*w.st+w.lo:v)))};
/* the weather: two slow waves for each plant. A switch is not moved */
export const wind=(j,t,sp)=>.62*Math.sin(2*Math.PI*sp*(.031+.0073*j)*t+j*2.4)+.38*Math.sin(2*Math.PI*sp*(.083+.011*j)*t+j*1.1);
export const SC={penta:['Five tones, bright',[0,2,4,7,9]],minor:['Five tones, dark',[0,3,5,7,10]],major:['Major',[0,2,4,5,7,9,11]],dorian:['Dorian',[0,2,3,5,7,9,10]],lydian:['Lydian',[0,2,4,6,7,9,11]],harm:['Harmonic minor',[0,2,3,5,7,8,11]],whole:['Whole tones',[0,2,4,6,8,10]],over:['Overtones',[0,2,4,6,7,9,10]]};
/* the bees: they fly from tone to tone, mostly to a neighbor */
export function bees(b,T){const S=SC[b.sc][1],n=S.length,mx=Math.max(1,Math.round(b.ra/12*n)),o=[];let q=b.n*7919+17;const r=()=>(q=q*16807%2147483647)/2147483647;r();let t=0,d=I(r()*mx),k=0;while(t<T-.05&&o.length<3000){const beat=1/b.sp,u=r()<b.sw?(r()<.5?.5:2):1,x=r(),y=r(),z=r();if(x>=b.rest){const h=r()<b.two?2:1;for(let i=0;i<h;i++){const e=d+i*2,key=b.root+S[((e%n)+n)%n]+12*Math.floor(e/n);o.push({s:R(t),d:R(beat*u*b.len),k:key,z:R((k%4===0?.82:.6)+.16*z)})}}d+=y<.12?I(r()*7)-3:y<.56?1:-1;if(d<0)d=1;if(d>mx)d=mx-1;t+=beat*u;k++}return o}
export const chans=code=>[...new Set([...code.replace(/;[^\n]*/g,'').matchAll(/\bchnget(?:\s*:\s*[kaiS])?\s*\(?\s*"([^"]+)"/g)].map(m=>m[1]))];
/* all channels of the widgets, in order: {w, id, lo, hi, v, sk, st} */
export const list=W=>W.flatMap(w=>w.t==='pond'?[{...w,w,id:w.id},{w,id:w.id2,lo:w.lo2,hi:w.hi2,v:w.v2,sk:w.sk2,st:w.st2}]:[{...w,w}]);
const OPC=`opcode GardWind, k, kiiiikk               ; the weather moves a plant: where it stands, from, to, skew, number, time, how much
kv, ilo, ihi, isk, ij, kt, kam xin
kp    = limit((kv-ilo)/(ihi-ilo), 0, 1)^isk
kw    = .62*sin(6.2831853*(.031+.0073*ij)*kt+ij*2.4)+.38*sin(6.2831853*(.083+.011*ij)*kt+ij*1.1)
      xout ilo+(ihi-ilo)*limit(kp+kam*.5*kw, 0, 1)^(1/isk)
endop`;
export const SET=W=>list(W).map(c=>`      chnset ${R(c.v)}, "${c.id}"`).join('\n');
const mov=W=>list(W).map((c,j)=>({c,j})).filter(q=>q.c.w.t!=='mushroom'&&!(q.c.st>=(q.c.hi-q.c.lo)/3));
export const WEATHER=(W,x)=>`${OPC}
instr 96                             ; the weather
kt    = timeinsts()*${R(x.sp)}
${mov(W).map(({c,j})=>`      chnset GardWind(${R(c.v)}, ${c.lo}, ${c.hi}, ${c.sk}, ${j}, kt, ${R(x.amt)}), "${c.id}"`).join('\n')}
endin`;
export const moves=(W,x,t)=>mov(W).map(({c,j})=>[c,Math.min(1,Math.max(0,pos(c,c.v)+x.amt*.5*wind(j,t,x.sp)))]);
const ROOM90=(g)=>`instr 90                             ; the room, and out
krm   ${g} "room"
kvo   ${g} "vol"
awL, awR reverbsc gaL, gaR, .84, 9000
      outs tanh((gaL+awL*krm)*kvo*.8), tanh((gaR+awR*krm)*kvo*.8)
gaL   = 0
gaR   = 0
endin`;
const CWEA=(W,g)=>{const m=mov(W);return`${OPC}
instr 96                             ; the weather. Switch it on, and the plants move by themselves
kon   ${g} "weather"
kam   ${g} "storm"
kgo   = changed(kon)*kon
kt    init 0
if kgo == 1 then                     ; remember where everything stands
kt    = 0
${m.map(({c,j})=>` kw${j}  ${g} "${c.id}"`).join('\n')}
endif
kt    = kt+ksmps/sr
if kon == 1 then
 ktr  metro 25
${m.map(({c,j})=>`       cabbageSetValue "${c.id}", GardWind(kw${j}, ${c.lo}, ${c.hi}, ${c.sk}, ${j}, kt, kam), ktr`).join('\n')}
endif
endin`};
const hex=c=>[1,3,5].map(i=>parseInt(c.slice(i,i+2),16)).join(', '),B=w=>`bounds(${[w.x,w.y,w.w,w.h].map(Math.round).join(', ')})`,q=s=>String(s).replace(/["\\()]/g,'').slice(0,40);
export const PW=960,PH=520,pid=t=>(t.toLowerCase().replace(/[^a-z]/g,'')+'gard').slice(0,4);
const extra=S=>[{t:'flower',x:12,y:PH+8,w:90,h:92,id:'room',lab:'Room',lo:0,hi:1,v:S.room,sk:1,st:.01,c:'#5b7f95'},{t:'flower',x:104,y:PH+8,w:90,h:92,id:'vol',lab:'Volume',lo:0,hi:2,v:S.vol,sk:1,st:.01,c:'#5b7f95'},{t:'flower',x:196,y:PH+8,w:90,h:92,id:'storm',lab:'Storm',lo:0,hi:1,v:S.wx.amt,sk:1,st:.01,c:'#5b7f95'},{t:'mushroom',x:290,y:PH+38,w:92,h:26,id:'weather',lab:'Weather',lo:0,hi:1,v:0,sk:1,st:1,c:'#ffd21f'}];
const orcCab=(S,g,code)=>`; sr is set by the host\nksmps  = 32\nnchnls = 2\n0dbfs  = 1\n\ngaL    init 0\ngaR    init 0\n\n${code}\n\n${CWEA(S.W,g)}\n\n${ROOM90(g)}`;
const head=(S,n)=>`; ${S.title.trim()||'My Garden'}${S.by.trim()?', by '+S.by.trim():''}\n; Grown in The Csound Gardener, Dr.B's Csound Instrument Library, for Cabbage ${n}\n; Cabbage is by Rory Walsh, cabbageaudio.com\n`;
export function cab2(S){const W=[...S.W,...extra(S)],r=w=>`range(${w.lo}, ${w.hi}, ${R(w.v)}, ${w.sk}, ${w.st})`,txt=`textColour(20, 22, 42)`;return`<Cabbage>
form caption("${q(S.title||'My Garden')}") size(${PW}, ${PH+110}), guiMode("queue"), pluginId("${pid(S.title||'mygarden')}"), colour(226, 236, 214)
${W.map(w=>w.t==='pond'?`xypad ${B(w)}, channel("${w.id}", "${w.id2}"), rangeX(${w.lo}, ${w.hi}, ${R(w.v)}), rangeY(${w.lo2}, ${w.hi2}, ${R(w.v2)}), text("${q(w.lab)}, ${q(w.lab2)}"), colour(120, 170, 190), ballColour(${hex(w.c)}), ${txt}`:w.t==='mushroom'?`checkbox ${B(w)}, channel("${w.id}"), value(${w.v>=.5?1:0}), text("${q(w.lab)}"), colour:1(${hex(w.c)}), fontColour:0(20, 22, 42), fontColour:1(20, 22, 42)`:`${{flower:'rslider',stem:'vslider',snail:'hslider'}[w.t]} ${B(w)}, channel("${w.id}"), ${r(w)}, text("${q(w.lab)}"), trackerColour(${hex(w.c)}), ${txt}, valueTextBox(1)`).join('\n')}
keyboard bounds(400, ${PH+10}, ${PW-412}, 90)
</Cabbage>
<CsoundSynthesizer>
${head(S,2)}<CsOptions>
-n -d -+rtmidi=NULL -M0 -m0d --midi-key=4 --midi-velocity-amp=5
</CsOptions>
<CsInstruments>
${orcCab(S,'chnget',S.code)}
</CsInstruments>
<CsScore>
f0 z
i 90 0 z
i 96 0 z
</CsScore>
</CsoundSynthesizer>
`}
export const toGet=(code,ids)=>code.replace(/\bchnget(\s*:\s*[ki])?(\s*\(?\s*")([^"]+)"/g,(m,a,b,id)=>ids.has(id)?`cabbageGetValue${a||''}${b}${id}"`:m);
export function cab3(S){const W=[...S.W,...extra(S)],ids=new Set(list(W).map(c=>c.id)),bd=w=>({left:Math.round(w.x),top:Math.round(w.y),width:Math.round(w.w),height:Math.round(w.h)}),rg=c=>({min:c.lo,max:c.hi,defaultValue:R(c.v),skew:c.sk,increment:c.st}),st=w=>({track:{fillColor:w.c,backgroundColor:'#c9d3bd'},thumb:{backgroundColor:w.c},label:{fontColor:'#14162a'},valueText:{fontColor:'#3b4050'}});
 const J={pluginId:pid(S.title||'mygarden'),channelConfig:[{name:'0 in 2 out',ins:'0',outs:'2'}],widgets:[{type:'form',caption:S.title.trim()||'My Garden',size:{width:PW,height:PH+110},style:{backgroundColor:'#e2ecd6'}},...W.map(w=>w.t==='pond'?{type:'xyPad',bounds:bd(w),channels:[{id:w.id,event:'mouseDragX',range:rg(w)},{id:w.id2,event:'mouseDragY',range:{min:w.lo2,max:w.hi2,defaultValue:R(w.v2),skew:w.sk2,increment:w.st2}}],label:{textX:w.lab,textY:w.lab2}}:w.t==='mushroom'?{type:'checkBox',bounds:bd(w),channels:[{id:w.id,event:'valueChanged',range:{min:0,max:1,defaultValue:w.v>=.5?1:0,skew:1,increment:1}}],label:{text:w.lab}}:{type:{flower:'rotarySlider',stem:'verticalSlider',snail:'horizontalSlider'}[w.t],bounds:bd(w),channels:[{id:w.id,event:'valueChanged',range:rg(w)}],label:{text:w.lab},style:st(w)}),{type:'keyboard',bounds:{left:400,top:PH+10,width:PW-412,height:90},channels:[{id:'keyboard'}]}]};
 return`<Cabbage>
${JSON.stringify(J,null,1).replace(/\{\n\s+("(?:left|min|width|fontColor|backgroundColor|name|text|textX|fillColor)"[^{}]*?)\n\s+\}/g,(m,a)=>'{'+a.replace(/\n\s+/g,' ')+'}')}
</Cabbage>
<CsoundSynthesizer>
${head(S,3)}<CsOptions>
-n -d -+rtmidi=NULL -M0 -m0d --midi-key=4 --midi-velocity-amp=5
</CsOptions>
<CsInstruments>
${toGet(orcCab(S,'cabbageGetValue',S.code),ids)}
</CsInstruments>
<CsScore>
f0 z
i 90 0 z
i 96 0 z
</CsScore>
</CsoundSynthesizer>
`}
/* a CSD from outside, also one that was made for Cabbage 2 or 3 */
export function graft(txt){const g=(t)=>(new RegExp(`<${t}[^>]*>([\\s\\S]*?)</${t}>`,'i').exec(txt)||[0,''])[1],cab=g('Cabbage'),opt=g('CsOptions');let orc=g('CsInstruments')||txt,sco=g('CsScore');const note=[];if(!/\binstr\b/.test(orc))throw Error('There is no instrument in it.');orc=orc.replace(/\/\*[\s\S]*?\*\//g,'').replace(/\r/g,'');
 const db=/^\s*0dbfs\s*=\s*([\d.e+]+)/m.exec(orc),full=db?+db[1]:32768;orc=orc.replace(/^\s*(sr|kr|ksmps|nchnls|nchnls_i|0dbfs)\s*=.*$/gm,'');
 if(/\b(inch|ins|in|inleta|diskin2?|soundin|mp3in)\b(?!\s*=)/.test(orc.replace(/;[^\n]*/g,'').replace(/"[^"]*"/g,''))&&/\b(inch|ins)\b/.test(orc))throw Error('This is an effect. It wants a sound from outside. The garden needs an instrument that makes its own sound.');
 if(/\b(diskin2?|soundin|sfload|pvanal|"[^"]+\.(wav|aiff?|sf2)")/i.test(orc))note.push('It looks for sound files. They are not here, so it may stay silent.');
 const G=full===1?'':`/${full}`;orc=orc.replace(/^\s*(massign|pgmassign)\b.*$/gm,'').replace(/^(\s*)(outs|out|outc|outall)\b\s*([^\n;]*?)\s*(;[^\n]*)?$/gm,(m,sp,op,a)=>{const cut=t=>{let d=0,p=[''];for(const c of t){if(c==='('||c==='[')d++;if(c===')'||c===']')d--;if(c===','&&!d)p.push('');else p[p.length-1]+=c}return p.map(z=>z.trim())};if(a[0]==='('){let d=0,i=0;for(;i<a.length;i++){if(a[i]==='(')d++;if(a[i]===')'&&!--d)break}if(i===a.length-1)a=a.slice(1,-1)}const[x,y]=cut(a);if(!x)return m;return`${sp}gaL = gaL+(${x})${G}\n${sp}gaR = gaR+(${op==='outall'?x:y||x})${G}`});
 orc=orc.replace(/\bcabbageGetValue\b/g,'chnget').replace(/^\s*cabbage(Set|SetValue)\b.*$/gm,'').replace(/\bcpsmidi(\s*\(\s*\))?(?!\w)/g,'= cpsmidinn(p4)').replace(/=\s*= cpsmidinn/g,'= cpsmidinn').replace(/^(\s*\w+)\s+ampmidi\s+([^\n;]+)/gm,'$1 = p5*($2)').replace(/\bampmidi\s*\(([^)]*)\)/g,'(p5*($1))').replace(/^(\s*\w+)\s+notnum\b/gm,'$1 = p4').replace(/^(\s*\w+)\s+veloc\b/gm,'$1 = p5*127');
 const tabs=[...sco.matchAll(/^\s*f\s*(\d+)\s+0\s+([-\d.]+)\s+([-\d.]+)\s+([^\n;]+)/gm)].map(m=>`gift${m[1]} ftgen ${m[1]}, 0, ${m[2]}, ${m[3]}, ${m[4].trim().split(/\s+/).join(', ')}`);if(tabs.length)orc=tabs.join('\n')+'\n'+orc;
 const ins=[...orc.matchAll(/^[ \t]*instr\s+([^\s,;(]+)[^\n]*\n([\s\S]*?)^\s*endin/gm)].map(m=>({n:m[1],b:m[2]}));if(!ins.length)throw Error('There is no instrument in it.');let M=ins.find(i=>/\bp4\b/.test(i.b)&&/cps|\bp4\b/.test(i.b)&&!/^9\d$/.test(i.n))||ins[0];if(M.n!=='1'){const ren=(a,b)=>{orc=orc.replace(new RegExp(`^([ \\t]*instr\\s+)${a.replace(/[^\w]/g,'\\$&')}\\b`,'m'),`$1${b}`);sco=sco.replace(new RegExp(`^(\\s*i\\s*)"?${a.replace(/[^\w]/g,'\\$&')}"?(?=\\s)`,'gm'),`$1${b}`)};if(ins.some(i=>i.n==='1'))ren('1','51');ren(M.n,'1')}
 const always=[...new Set([...sco.matchAll(/^\s*i\s*"?([\w.]+)"?\s+0\s+(z|\[[^\]]*\]|\d{2,}[\d.]*)/gm)].map(m=>m[1]).filter(n=>n!=='1'&&n!=='90'&&n!=='96'))];
 const W=[];if(/"widgets"|"type"/.test(cab)){try{const J=JSON.parse(cab.replace(/^\s*\/\/.*$/gm,'').replace(/,(\s*[}\]])/g,'$1')),T={rotarySlider:'flower',numberSlider:'flower',horizontalSlider:'snail',verticalSlider:'stem',checkBox:'mushroom',button:'mushroom',xyPad:'pond'};for(const w of J.widgets||J){const t=T[w.type],c=w.channels||[];if(!t||!c[0])continue;const r=c[0].range||{},b=w.bounds||{},l=w.label?.text;W.push({t,x:b.left||0,y:b.top||0,w:b.width||100,h:b.height||100,id:c[0].id,lab:typeof l==='string'?l:w.label?.textX||w.text||c[0].id,lo:r.min??0,hi:r.max??1,v:r.defaultValue??0,sk:r.skew||1,st:r.increment??.001,...(t==='pond'&&c[1]?{id2:c[1].id,lab2:w.label?.textY||c[1].id,lo2:c[1].range.min,hi2:c[1].range.max,v2:c[1].range.defaultValue,sk2:c[1].range.skew||1,st2:c[1].range.increment??.001}:{})})}}catch{note.push('The interface of Cabbage 3 could not be read.')}}
 else for(const l of cab.split('\n')){const m=/^\s*(rslider|hslider|vslider|nslider|checkbox|button|xypad)\b/i.exec(l);if(!m)continue;const k=m[1].toLowerCase(),a=n=>{const z=new RegExp(`\\b${n}\\s*\\(([^)]*)\\)`,'i').exec(l);return z?z[1].split(',').map(s=>s.trim().replace(/^"|"$/g,'')):null},b=(a('bounds')||[0,0,100,100]).map(Number),c=a('channel')||a('chan')||a('channels');if(!c)continue;const r=(a('range')||[0,1,0,1,.001]).map(Number),t={rslider:'flower',nslider:'flower',hslider:'snail',vslider:'stem',checkbox:'mushroom',button:'mushroom',xypad:'pond'}[k],w={t,x:b[0],y:b[1],w:b[2],h:b[3],id:c[0],lab:(a('text')||[c[0]])[0]||c[0],lo:r[0],hi:r[1],v:r[2]??r[0],sk:r[3]||1,st:r[4]||.001};if(t==='mushroom'){w.lo=0;w.hi=1;w.v=+(a('value')||[0])[0]||0;w.sk=1;w.st=1}if(t==='pond'){if(!c[1])continue;const x=(a('rangex')||[0,1,0]).map(Number),y=(a('rangey')||[0,1,0]).map(Number);Object.assign(w,{lo:x[0],hi:x[1],v:x[2]??x[0],sk:1,id2:c[1],lab2:c[1],lo2:y[0],hi2:y[1],v2:y[2]??y[0],sk2:1,st2:.001})}W.push(w)}
 const cps=/--midi-key-cps=4|--midi-key-oct=4/.test(opt)||(/(oscil\w*|vco2|poscil\w*|pluck)[^\n]*\bp4\b/.test(orc)&&!/(cpsmidinn|mtof)\s*(:\s*[ki])?\s*\(?\s*p4/.test(orc))||/\bi(cps|freq|hz)\w*\s*=\s*p4\b/i.test(orc),pch=/cpspch\s*\(?\s*p4/.test(orc);
 return{code:orc.trim().replace(/\n{3,}/g,'\n\n'),W,always,p4:pch?'pch':cps?'cps':'key',p5:/--midi-velocity=5/.test(opt)?127:full===1?1:/\bp5\b/.test(orc)&&/ampmidi/.test(txt)===false?full*.3:1,note}}
