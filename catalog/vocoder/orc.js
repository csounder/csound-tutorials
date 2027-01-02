/* The Talking Patch Bay: a channel vocoder whose cables one can pull out. Dr.B & Dr.C, January 2027 */
export const INIT=(S,t)=>`gaMod  init 0                         ; the voice: it only moves the mouth
gaCar  init 0                         ; the sound that shall speak
giVoc  ftgen 1, 0, 0, -1, "voice.wav", 0, 0, 1
giCab  ftgen 50, 0, 64, -2, ${t.cab.join(',')}     ; the cables: which ear moves this mouth? -1 = none
giLev  ftgen 51, 0, 64, -2, ${t.lev.join(',')}     ; how loud is each mouth
giPan  ftgen 52, 0, 64, -2, ${t.pan.join(',')}     ; where does it stand
giEar  ftgen 53, 0, 64, 2, 0          ; what the ears hear at this moment
gkAtt  init ${S.att}
gkRel  init ${S.rel}
gkRes  init ${S.res}
gkShf  init ${S.shf}
gkDrv  init ${S.drv}
gkSib  init ${S.sib}
gkDry  init ${S.dry}
gkCho  init ${S.cho}
gkWid  init ${S.wid}
gkSpin init ${S.spin}
gkHold init ${S.hold}
`;
export const VOC=`; one ear and one mouth. The opcode calls itself, until there are enough of them
opcode Band, aa, aaiii
aMod, aCar, ib, iN, ity xin
aL     = 0
aR     = 0
if ib < iN-1 then
 aL, aR Band aMod, aCar, ib+1, iN, ity
endif
ilo    = 110
ihi    = 7600
iq     = (ihi/ilo)^(1/(iN-1))         ; each band is so much higher than the one below
ifc    = ilo*iq^ib
ibw    = ifc*(iq-1/iq)*.5
; ---- the ear
ae     butterbp aMod, ifc, ibw
ae     butterbp ae, ifc, ibw
ae     follow2 ae, .0005+gkAtt*gkAtt*.25, .004+gkRel*gkRel*2
ke     downsamp ae
kold   tab ib, 53
       tabw (gkHold > .5 ? kold : ke), ib, 53
; ---- the cable
kfrom  tab ib, 50
kv     tab max(0, kfrom), 53
kv     = (kfrom < 0 ? 0 : kv)
klev   tab ib, 51
kv     portk kv*klev, .003
; ---- the mouth
kf     limit ifc*gkShf, 30, 15000
kq     = 1/(iq-1/iq)*2*(1+gkRes*gkRes*14)           ; narrower than its neighbors: it begins to sing
if ity == 0 then                      ; clean
 ao    butterbp aCar, kf, kf/kq
 ao    butterbp ao, kf, kf/kq
 ao    = ao*(1+gkRes*2.5)
elseif ity == 1 then                  ; warm: every band is a little overloaded
 al, ao, ah zdf_2pole_mode tanh(aCar*2.2), kf, kq*.7
 al, ao, ah zdf_2pole_mode tanh(ao*1.6), kf, kq*.5
 ao    = ao*.15*(1-gkRes*.6)
elseif ity == 2 then                  ; ladders: each mouth is a ladder filter that is about to whistle
 ao    moogladder aCar*.8, kf, .5+gkRes*.44
 ao    butterhp ao, kf*.72
 ao    butterhp ao, kf*.72
 ao    = ao*(2.5-gkRes*1.4)
elseif ity == 3 then                  ; rough: two filters that break up
 ao    K35_lpf aCar*1.5, interp(kf*1.12), 1+gkRes*6.5, 1, 2.5
 ao    K35_hpf ao, interp(kf*.84), 1+gkRes*4, 1, 2.5
 ao    = ao*.1
elseif ity == 4 then                  ; bells: each mouth rings on
 ao    mode aCar, kf, 12+gkRes*gkRes*260
 ao    = ao/(12+gkRes*gkRes*40)*.24
else                                  ; no filters at all, only sines
 ao    poscil .085, kf, -1, rnd(1)
 kcar  rms aCar, 20
 ao    = ao*interp(limit(kcar*6, 0, 1))
endif
aout   = ao*interp(kv)*(1+ib/iN*1.6)
; ---- the place
kp     tab ib, 52
kw     = (kp-.5)*gkWid
kang   lfo 1, gkSpin*gkSpin*3
kang2  lfo 1, gkSpin*gkSpin*3, 0
kp     = .5+kw*(gkSpin > .01 ? kang : 1)
aL     = aL+aout*sqrt(limit(1-kp, 0, 1))*1.41
aR     = aR+aout*sqrt(limit(kp, 0, 1))*1.41
       xout aL, aR
endop

instr 1                              ; pull a cable: p4 which table, p5 which mouth, p6 the new value
       tabw_i p6, p5, p4
endin

instr 3                              ; the voice. p4 where it begins, p5 its speed
apos   line p4, p3, p4+p3*p5
av     tablei apos*sr, 1, 0, 0, 0
gaMod  = gaMod+av*linseg:a(0, .005, 1, max(p3-.01, .001), 1, .005, 0)
endin`;
/* what shall speak */
export const CAR={
saw:['Many saws, a little out of tune',`instr 5                              ; what shall speak: saws. p4 key, p5 loudness
icps   = cpsmidinn(p4)
a1     vco2 .3, icps*1.003
a2     vco2 .3, icps*.9965
a3     vco2 .22, icps*.5
gaCar  = gaCar+(a1+a2+a3)*p5*linsegr:a(0, .02, 1, .08, 0)
endin`],
pulse:['Narrow pulses, like an old robot',`instr 5                              ; what shall speak: pulses. p4 key, p5 loudness
icps   = cpsmidinn(p4)
kw     = .12+.06*lfo:k(1, .4)
a1     vco2 .4, icps, 2, kw
a2     vco2 .25, icps*2.002, 2, .2
gaCar  = gaCar+(a1+a2)*p5*linsegr:a(0, .005, 1, .05, 0)
endin`],
choir:['A string machine',`instr 5                              ; what shall speak: strings. p4 key, p5 loudness
icps   = cpsmidinn(p4)
k1     lfo .006, .61
k2     lfo .006, .73
k3     lfo .005, 6.1
a1     vco2 .25, icps*(1+k1+k3*.4)
a2     vco2 .25, icps*(1-k2)
a3     vco2 .2, icps*2*(1+k2+k3*.3)
gaCar  = gaCar+(a1+a2+a3)*p5*linsegr:a(0, .25, 1, .4, 0)
endin`],
glass:['Glass: one sine modulates another',`instr 5                              ; what shall speak: glass. p4 key, p5 loudness
icps   = cpsmidinn(p4)
aix    = 4+2*lfo:a(1, .17)
am     poscil icps*3.01*aix, icps*3.01
a1     poscil .5, icps+am
a2     poscil .3, icps*2.003+am*.4
gaCar  = gaCar+(a1+a2)*p5*linsegr:a(0, .01, 1, .3, 0)
endin`],
noise:['Only air: a whisper',`instr 5                              ; what shall speak: air. p4 key, p5 loudness
a1     rand .5, 2, 1
gaCar  = gaCar+a1*p5*linsegr:a(0, .01, 1, .1, 0)*(p4 == p6 ? 1.6 : 0)
endin`],
file:['Another sound: a beat, a river, a crowd',`instr 5                              ; what shall speak: a recorded sound, around and around. p4 key, p5 loudness
if p4 != p6 goto end
a1     loscil3 1, 1, 2, 1, 1
gaCar  = gaCar+a1*1.5*linsegr:a(0, .01, 1, .1, 0)
end:
endin`]};
export const MAIN=`instr 10                             ; p4 how many bands, p5 which filters
aMod   butterhp gaMod, 90
aCar   = tanh(gaCar*(.5+gkDrv*gkDrv*7))/(.6+gkDrv*.9)
ahiss  rand .0025, 2, 1
aL, aR Band aMod*4, aCar+ahiss, 0, p4, p5
ig     = 2.3*min(1, (p4/16)^.7)
aL     = aL*ig
aR     = aR*ig
; ---- s, t, k and f: no chord can say them. So a little of the voice itself comes through
asib   butterhp gaMod, 5200
asib   butterhp asib, 5200
aL     = aL+asib*gkSib*1.3+gaMod*gkDry
aR     = aR+asib*gkSib*1.3+gaMod*gkDry
; ---- three copies that wander: a chorus
if gkCho > .01 then
 al1   lfo .0022, .31
 al2   lfo .0025, .43
 aC1   vdelay3 aL, 14+1000*al1, 60
 aC2   vdelay3 aR, 19+1000*al2, 60
 aC3   vdelay3 (aL+aR)*.5, 25-1000*al1, 60
 aL    = aL*(1-gkCho*.3)+(aC1+aC3*.7)*gkCho*.7
 aR    = aR*(1-gkCho*.3)+(aC2+aC3*.7)*gkCho*.7
endif
; ---- a hand on the fader: what is much too loud is turned down
krms   rms aL+aR, 6
kgr    = 1/(1+max(0, krms-.28)*2.6)
aend   linsegr 0, .02, 1, .15, 0
aend   = aend*interp(kgr)
gaL    = gaL+aL*aend
gaR    = gaR+aR*aend
gaMod  = 0
gaCar  = 0
endin`;

/* only on the page: the chord of the score stops, because somebody plays */
export const HUSH=`instr 2
 turnoff2 5, 4, 1     ; only the written notes (5), not the hands (5.048 …)
endin`;
