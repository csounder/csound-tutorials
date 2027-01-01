/* Rock Music: one sound, and all that hides in it. One rich sound goes on all the time, and every part is made out of this sound. Dr.B & Dr.C, December 31, 2026 */
export const ORC=`; table 200: the 24 tones of the one sound, in Hz. Table 201: how loud they are
; tables 101 to 107: how much one sees of each part, 111 to 117: where it stands, 120: how near the eye is
giSin  ftgen 199, 0, 16384, 10, 1
giF    ftgen 200, 0, -24, -2, 55.51, 111.01, 166.53, 222.05, 277.59, 333.14, 388.71, 444.3, 499.92, 555.56, 611.23, 666.93, 722.67, 778.46, 834.28, 890.14, 1002.03, 1114.13, 1339.07, 1565.16, 1792.58, 2252.19, 2719.33, 3681.88
giA    ftgen 201, 0, -24, -2, 0.2554, 0.2287, 0.3715, 0.133, 0.2667, 0.1396, 0.1926, 0.415, 0.2461, 0.173, 0.133, 0.1382, 0.1116, 0.0693, 0.1436, 0.0622, 0.0786, 0.0916, 0.1525, 0.1355, 0.0928, 0.0391, 0.0306, 0.0237
giFib  ftgen 202, 0, -34, -2, 1,1,1,0,1,0,0,1,0,0,0,0,1,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0
gaA    init 0                          ; the one sound, twice: a little lower, and a little higher
gaB    init 0
gaOne  init 0
gaRich init 0
gkCut  init 1
gkNear init 0

opcode Look, kkk, iii                  ; what does the eye see now? p4: where the piece begins, p5: how long it is. 0: the hand leads
iL, ioff, itot xin
if itot > 0 then
 kx    = (timeinsts()+ioff)/itot
 klev  tablei kx, 100+iL, 1
 kpan  tablei kx, 110+iL, 1
 knear tablei kx, 120, 1
else
 klev  chnget sprintf("l%d", iL)
 kpan  chnget sprintf("p%d", iL)
 knear chnget "near"
endif
klev   portk klev, .25
kpan   portk kpan, .2
gkNear portk knear, .3
       xout klev, .5+(kpan-.5)*.8, gkNear
endop

opcode Tones, aa, ikk                  ; 24 tones that move together: this is why they are one sound
ii, kbend, kbr xin
kf     portk tab:k(ii, 200), .2, tab_i(ii, 200)
kown   jspline .28, .08, .5            ; each tone breathes a little
kbow   randi .2, 11+ii*1.7             ; and it has the grain of a bow on a string
kam    = tab:k(ii, 201)*(1+kown+kbow)*exp(-ii*(1-kbr)*.13)
kam    port kam, .01
aA     poscil kam, kf*kbend*(1-.0011-ii*.00004), giSin
aB     poscil kam, kf*kbend*(1+.0011+ii*.00005), giSin, .37
if ii < 23 then
 aC, aD Tones ii+1, kbend, kbr
 aA    = aA+aC
 aB    = aB+aD
endif
       xout aA, aB
endop

instr 2                                ; the one sound. It never stops. Everything else is made out of it
kvib   = lfo(.0032*(.55+.45*lfo(1, .071)), 4.9+.4*jitter(1, .2, .6))
kdrift jspline .0022, .07, .3
kbr    = .6+.2*lfo(1, .053)+.14*lfo(1, .117)+.12*gkNear
aA, aB Tones 0, 1+kvib+kdrift, limit(kbr, .2, 1)
kswell = .82+.18*lfo(1, .091)
kin    linseg 0, 2.5, 1, 1, 1
gaA    = tanh(aA*.55)*kswell*kin
gaB    = tanh(aB*.55)*kswell*kin
gaOne  = (gaA+gaB)*.7
gaRich butterhp tanh(gaOne*5)*.5, 90   ; the same sound, played harder: now it has all overtones
endin

opcode Own, a, akiii                   ; the secret of this piece. kl = 0: the part moves exactly with the whole, and nobody hears it
ain, kl, irate, icent, ipha xin        ; kl = 1: it has a vibrato of its own, and the ear says: this is somebody else
krt    = irate*(1+.07*jspline(1, .3, 1.1))
kdp    = kl*icent*.0005776/(6.283*irate)*1000
amod   poscil a(kdp), krt, giSin, ipha
aout   vdelay3 ain, 14+amod, 40
       xout aout
endop

instr 11                               ; the whole: the one sound, as it is
kl, kp, kn Look 1, p4, p5
ienv   = 1
aA     = gaA*.75+gaB*.25
aB     = gaB*.75+gaA*.25
aA     butterlp aA, 1500+9000*kl
aB     butterlp aB, 1500+9000*kl
aen    = (.1+.9*kl)*gkCut*.62*linsegr:a(0, 1.5, 1, 2, 0)
aA     = aA*aen
aB     = aB*aen
gaL    = gaL+aA
gaR    = gaR+aB
endin

instr 12                               ; the rough side: the same sound under so much pressure that it growls
kl, kp, kn Look 2, p4, p5
krate  = 23+26*kl+6*jspline(1, .5, 2)
ktr    = .5+.5*lfo(1, krate)
a1     = tanh(gaOne*(2+9*kl))
a1     Own a1, kl, 3.1, 24, .2
a1     = a1*a(1-kl*.85*(1-ktr^3))
kct    = 500+1500*(.5+.5*jspline(1, .2, .9))
a1     bqrez a1, kct, 3
asig   butterhp a1, 130
asig   = asig*kl*gkCut*.11*linsegr:a(0, .3, 1, .6, 0)
aL, aR pan2 asig, kp
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 13                               ; the white line: a voice that walks along the overtones of the one sound, as overtone singers do it
kl, kp, kn Look 3, p4, p5
kwait  init 0
knote  init 7
kold   init 7
kwait  = kwait-1/kr
if kwait <= 0 then
 kstep = int(random:k(-2.999, 3.999))
 knote = knote+(kstep == 0 ? 2 : kstep)
 knote = (knote > 13 ? 10 : (knote < 4 ? 6 : knote))
 kpick = int(random:k(0, 3.999))
 kwait = .55*(kpick == 0 ? 2 : (kpick == 1 ? 3 : (kpick == 2 ? 5 : 8)))
endif
kfr    portk tab:k(knote, 200), .14
a1     reson gaRich, kfr, kfr*.045, 1
a1     reson a1, kfr, kfr*.09, 1
a2     reson gaRich, kfr*2, kfr*.09, 1
a3     reson gaRich, kfr*3, kfr*.12, 1
a4     reson gaRich, kfr*4, kfr*.2, 1
asig   = a1*1.5+a2*.8+a3*.55+a4*.3
asig   Own asig, kl, 5.7, 34, .5
aen    = 1-.45*a(portk(kwait < .12 ? 1 : 0, .05))
asig   = tanh(asig*2)*aen*kl*gkCut*.58*linsegr:a(0, .5, 1, .8, 0)
aL, aR pan2 asig, kp
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 14                               ; the hole: one goes inside. The same sound, an octave deeper, and its walls say "oh"
kl, kp, kn Look 4, p4, p5
ain    Own gaOne, kl, 1.3, 20, .7
fa     pvsanal ain+gaRich*.3, 2048, 512, 2048, 1
fb     pvscale fa, .5
a1     pvsynth fb
kvo    = .5+.5*lfo(1, .13)
a2     reson a1, 330+220*kvo, 90, 1
a3     reson a1, 700+500*kvo, 130, 1
asig   = a1*.8+a2*1.3+a3*.9
al, ar reverbsc asig*.5, asig*.5, .9, 2600
asig   = (asig*.7+(al+ar)*.45)*kl*gkCut*.62*linsegr:a(0, .6, 1, 1, 0)
aL, aR pan2 asig, kp
gaL    = gaL+aL
gaR    = gaR+aR
endin

opcode Wart, a, ik                     ; one overtone is pushed out of the sound, and falls back into it
iv, kl xin
kwait  init .15+iv*.31
ken    init 0
kfr    init 1000
kwait  = kwait-1/kr
if kwait <= 0 then
 kfr   = tab:k(int(random:k(6, 19.999)), 200)
 ken   = random:k(.45, 1)
 kwait = .154*int(random:k(3, 13.999))
endif
ken    = ken*(1-1/(kr*.42))
a1     reson gaRich, kfr, kfr*.03, 1
a2     reson gaRich, kfr*2, kfr*.06, 1
ax     = (a1+a2*.5)*a(portk(ken, .003))
if iv < 4 then
 ay    Wart iv+1, kl
 ax    = ax+ay
endif
       xout ax
endop

instr 15                               ; the warts: single overtones come out, as if somebody plucked them
kl, kp, kn Look 5, p4, p5
asig   Wart 0, kl
asig   Own asig, kl, 6.3, 12, .1
asig   = tanh(asig*2.6)*kl*gkCut*.62*linsegr:a(0, .2, 1, .6, 0)
ade    delay asig, .231
aL, aR pan2 asig+ade*.3, kp
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 16                               ; the notch: here something is missing. The sound stops, and starts again, with the gaps 1, 1, 2, 3, 5, 8
kl, kp, kn Look 6, p4, p5
ktk    metro 5.2
kct    init -1
kct    = (ktk == 1 ? (kct+1)%34 : kct)
khit   = (ktk == 1 && tab:k(max(0, kct), 202) == 1 ? 1 : 0)
kph    init 9
kph    = (khit == 1 ? 0 : kph+1/kr)
gkCut  = 1-limit(kl*1.2, 0, 1)*(kph < .085 ? 1 : 0)
gkCut  portk gkCut, .006
kq     = max(0, kph-.085)
ken    = (kph < .085 ? 0 : exp(-kq*3.4))
ken    portk ken, .003
a1     moogladder gaRich+gaOne*.6, 250+5200*ken*ken, .25
asig   = a1*a(ken)*kl*.75*linsegr:a(1, .3, 0)
aL, aR pan2 asig, kp
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 17                               ; where it shines: the highest overtones, an octave higher, and they melt into light
kl, kp, kn Look 7, p4, p5
a1     butterhp gaRich, 900
fa     pvsanal a1, 2048, 512, 2048, 1
fb     pvscale fa, 2
fc     pvsblur fb, .5, .6
a2     pvsynth fc
a2     butterhp a2, 1800
asig   = a1*.25+a2*1.5
asig   Own asig, kl, 4.1, 16, .3
k1     = .6+.4*jspline(1, .6, 2.5)
k2     = .6+.4*jspline(1, .6, 2.5)
asig   = asig*kl*gkCut*1.3*linsegr:a(0, .5, 1, .9, 0)
aL, aR pan2 asig, kp
aL     = aL*a(k1)
aR     = aR*a(k2)
gaL    = gaL+aL
gaR    = gaR+aR
endin`;
/* the one sound of this stone: a deep tone, 24 overtones, and its own colors */
const H=[1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,18,20,24,28,32,40,48,64],LOVE=[[2,3,5,9],[2,3,7,9],[3,5,8,15],[2,5,9,12],[3,4,7,11],[2,3,9,13],[4,5,6,9]];
export function one(seed){let q=seed*48271%2147483647||1;const r=()=>(q=q*48271%2147483647)/2147483647;for(let i=0;i<4;i++)r();const f0=46+24*r(),B=.00001+.00009*r()*r(),L=LOVE[Math.floor(r()*LOVE.length)],c1=300+500*r(),c2=1100+1500*r();const f=H.map(h=>+(f0*h*Math.sqrt(1+B*h*h)).toFixed(2)),a=H.map((h,i)=>{const x=f[i],g=c=>Math.exp(-((Math.log2(x/c)/.45)**2));return h**-.72*(L.includes(h)?1.5:.62+.3*r())*(1+1.5*g(c1)+2.2*g(c2))*(i?1:.75)}),s=Math.sqrt(a.reduce((m,v)=>m+v*v,0));return{f,a:a.map(v=>+(v/s*.9).toFixed(4))}}
