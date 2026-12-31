<CsoundSynthesizer>
; It goes home. Study Room Ambient Music, Dr.B's Csound Instrument Library. Dr.B & Dr.C
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
gaL init 0
gaR init 0
gkRoom init .5
gkVol init 1
gkFar init 0.45
gkEcho init 0.25
gkTime init 3.4
gkBack init 0.45
gkShim init 0.1
gkTape init 0.15
gkBlur init 0
giSine ftgen 0, 0, 8192, 10, 1
giFelt ftgen 0, 0, 8192, 10, 1, .42, .16, .09, .03, .02       ; a string under felt
giWire ftgen 0, 0, 8192, 10, .5, .5, .45, .3, .28, .2, .12, .1, .06, .05
giCol1 ftgen 501, 0, 8192, 10, 1, .22, .07, .02                                       ; five colors, from dark to light: a flute in the distance
giCol2 ftgen 502, 0, 8192, 10, 1, .05, .42, .03, .22, .02, .1, .01, .05              ; a clarinet
giCol3 ftgen 503, 0, 8192, 10, 1, .6, .42, .3, .2, .14, .1, .07, .05, .035            ; strings
giCol4 ftgen 504, 0, 8192, 10, .8, .5, .3, .5, .42, .3, .12, .06, .05, .06, .04        ; voices: ah
giCol5 ftgen 505, 0, 8192, 10, .8, .1, .3, .02, .05, .26, .02, .02, .16, .01, .02, .1  ; glass
giReed ftgen 0, 0, 8192, 10, 1, .3, .33, .12, .1, .05, .05

instr 1                              ; a piano that stands far away. p8 0 felt, 1 electric, 2 the tape at half speed, p9 how hard it is struck
ihalf  = (p8 == 2 ? 2 : 1)
isoft  = limit(p9, .02, 1)
idec   = limit(ihalf*7*(262/p7)^.45, 1.2, 30)
kt     line p4, p3, p4+p3
kenv   = exp(-kt*3/idec)
aenv   = interp(kenv)*linseg:a(0, (p4 > .01 ? .02 : .004*ihalf+.012*(1-isoft)), 1, 1, 1)*linsegr:a(1, .9, 0)
kbr    = isoft*exp(-kt*9/idec)                    ; the bright part dies away first
irnd   = frac(p7*7.31)
if p8 == 1 then
 a1    foscili 1, p7, 1, 1, kbr*1.5+.12, giSine
 a2    poscil kbr*.16, p7*7.01, giSine
 a3    poscil .5, p7*1.0011, giSine, irnd
 asig  = (a1*.62+a2+a3*.4)*(1+.10*poscil:k(1, 3.1))
else
 a1    poscil .55, p7, giFelt
 a2    poscil .42, p7*(1+.0009/ihalf), giFelt, irnd     ; no piano has only one string for one key
 a3    poscil kbr*.55, p7*1.0004, giWire, irnd*.5
 asig  = a1+a2+a3
 if p4 < .01 then
  ath  butterlp rand:a(1), 420/ihalf+500*isoft
  asig = asig+ath*expsegr:a(1, .05*ihalf, .001, .1, .001)*.5*isoft
 endif
endif
asig   butterlp asig, limit(p7*(2.2+9*isoft)/ihalf+500, 200, 11000)
asig   = asig*aenv*p5*(.35+.65*isoft)*.42*(220/max(110, p7))^.22
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 3                              ; a slow synthesizer on an old tape. p8 whole length, p9 swell, p10 fade, p11 the color, 0 to 1
kt     line p4, p3, p4+p3
klev   = min(1, max(0, kt/p9))*min(1, max(0, (p8-kt)/p10))
klev   = klev*klev*(3-2*klev)
kd1    = 1+jspline(.0028, .07, .3)
kd2    = 1.0042+jspline(.0028, .07, .3)
a1     poscil .5, p7*kd1, giWire
a2     poscil .5, p7*kd2, giReed, .3
a3     poscil .45, p7*.5*kd1, giSine
kcf    = p7*(1.4+p11*7)*(.6+.5*klev)*(1+jspline(.35, .04, .15))+130
asig   moogladder a1+a2+a3, limit(kcf, 90, 9000), .18
asig   = asig*interp(klev)*p5*linsegr:a(1, 1, 0)*.5
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin

opcode Octave, a, a                               ; two reading heads that take turns: everything comes out an octave higher
 ain   xin
 iw    = .11
 aph   phasor -1/iw
 aph2  = frac(aph+.5)
 a0    delayr iw+.05
 a1    deltapi aph*iw+.002
 a2    deltapi aph2*iw+.002
       delayw ain
       xout a1*sin(3.14159265*aph)^2+a2*sin(3.14159265*aph2)^2
endop
instr 90                             ; the treatments: tape, long echo, harmonizer, plate, and out
kwow   = (jspline(.0016, .3, 1.1)+.0009*poscil:k(1, .55))*gkTape
abuL   delayr .05
aL     deltapi interp(limit(.012+kwow*2, .001, .04))
       delayw gaL
abuR   delayr .05
aR     deltapi interp(limit(.012+kwow*2, .001, .04))
       delayw gaR
aL     tone aL, 15000-12200*sqrt(gkTape)
aR     tone aR, 15000-12200*sqrt(gkTape)
fL     pvsanal aL, 2048, 512, 2048, 1             ; blur: the spectrum remembers what was there a moment ago
fR     pvsanal aR, 2048, 512, 2048, 1
kbl    limit gkBlur, 0, 1
fbL    pvsblur fL, .01+1.35*kbl, 1.5
fbR    pvsblur fR, .01+1.35*kbl, 1.5
abL    pvsynth fbL
abR    pvsynth fbR
kb1    port sin(limit(kbl*3, 0, 1)*1.5708), .1
kb0    port cos(limit(kbl*3, 0, 1)*1.5708), .1
aL     = aL*kb0+abL*kb1
aR     = aR*kb0+abR*kb1
aeL    init 0
aeR    init 0
ktime  port gkTime, .8, i(gkTime)
adl    delayr 9.1                    ; two tape machines: what goes in on the left comes back on the right
aeL    deltapi interp(limit(ktime+kwow*3, .02, 9))
       delayw aL*.9+tone:a(aeR, 3800)*gkBack
adr    delayr 9.1
aeR    deltapi interp(limit(ktime*1.0002+kwow*3, .02, 9))
       delayw aR*.9+tone:a(aeL, 3800)*gkBack
aeL    dcblock2 aeL
aeR    dcblock2 aeR
kfar   = limit(gkFar, 0, 1)
kin    = .30+.55*kfar
arL    = (aL+aeL*gkEcho)*kin
arR    = (aR+aeR*gkEcho)*kin
awL, awR reverbsc arL, arR, .80+.155*kfar, 8500-3600*kfar          ; the plate
asL    Octave butterlp:a(awL, 3600)*gkShim*.8     ; the harmonizer stands behind the plate and has a small plate of its own. Nothing goes back, so that it can never run away
asR    Octave butterlp:a(awR, 3600)*gkShim*.8
asL2, asR2 reverbsc asL*.35, asR*.35, .90, 5200
awL    = awL+asL2
awR    = awR+asR2
kdry   = cos(kfar*1.22)
kdk    = 14000*(1-kfar)^2+1300
aoL    = tone:a(aL, kdk)*kdry+aeL*gkEcho*(1-.4*kfar)+awL*(.22+.7*kfar)*(gkRoom*2)
aoR    = tone:a(aR, kdk)*kdry+aeR*gkEcho*(1-.4*kfar)+awR*(.22+.7*kfar)*(gkRoom*2)
aoL    dcblock2 aoL*gkVol*.85
aoR    dcblock2 aoR*gkVol*.85
kloud  rms (abs(aoL)+abs(aoR))*.5, 2          ; a careful hand at the volume: if it ever gets too loud, it turns it down
ksafe  port min(1, .16/max(.0001, kloud)), .15, 1
       outs tanh(aoL*ksafe), tanh(aoR*ksafe)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 3 0 4.6 0 0.4 0.3 110.000 4.6 1 4 .35
i 3 0.05 4.6 0 0.4 0.7 164.814 4.6 1 4 .35
i 3 0.1 4.6 0 0.4 0.42 277.183 4.6 1 4 .35
i 3 0.15 4.6 0 0.4 0.6 329.628 4.6 1 4 .35
i 3 3.5 4.6 0 0.4 0.3 146.832 4.6 1 4 .35
i 3 3.55 4.6 0 0.4 0.7 220.000 4.6 1 4 .35
i 3 3.6 4.6 0 0.4 0.42 293.665 4.6 1 4 .35
i 3 3.65 4.6 0 0.4 0.6 369.994 4.6 1 4 .35
i 3 7 4.6 0 0.4 0.3 164.814 4.6 1 4 .35
i 3 7.05 4.6 0 0.4 0.7 207.652 4.6 1 4 .35
i 3 7.1 4.6 0 0.4 0.42 293.665 4.6 1 4 .35
i 3 7.15 4.6 0 0.4 0.6 415.305 4.6 1 4 .35
i 3 10.5 4.6 0 0.4 0.3 110.000 4.6 1 4 .35
i 3 10.55 4.6 0 0.4 0.7 220.000 4.6 1 4 .35
i 3 10.6 4.6 0 0.4 0.42 277.183 4.6 1 4 .35
i 3 10.65 4.6 0 0.4 0.6 329.628 4.6 1 4 .35
i 3 14 4.6 0 0.4 0.3 146.832 4.6 1 4 .35
i 3 14.05 4.6 0 0.4 0.7 220.000 4.6 1 4 .35
i 3 14.1 4.6 0 0.4 0.42 293.665 4.6 1 4 .35
i 3 14.15 4.6 0 0.4 0.6 369.994 4.6 1 4 .35
i 3 17.5 4.6 0 0.4 0.3 164.814 4.6 1 4 .35
i 3 17.55 4.6 0 0.4 0.7 207.652 4.6 1 4 .35
i 3 17.6 4.6 0 0.4 0.42 293.665 4.6 1 4 .35
i 3 17.65 4.6 0 0.4 0.6 493.883 4.6 1 4 .35
i 3 21 4.6 0 0.4 0.3 110.000 4.6 1 4 .35
i 3 21.05 4.6 0 0.4 0.7 220.000 4.6 1 4 .35
i 3 21.1 4.6 0 0.4 0.42 277.183 4.6 1 4 .35
i 3 21.15 4.6 0 0.4 0.6 440.000 4.6 1 4 .35
i 1 1.7 10 0 0.5 0.3 369.994 1 0.3
i 1 3.5 10 0 0.5 0.67 440.000 1 0.3
i 1 5.2 10 0 0.5 0.374 493.883 1 0.3
i 1 7 10 0 0.5 0.374 493.883 1 0.3
i 1 8.7 10 0 0.5 0.411 415.305 1 0.3
i 1 10.5 10 0 0.5 0.67 440.000 1 0.3
i 1 14 10 0 0.5 0.3 369.994 1 0.3
i 1 15.7 10 0 0.5 0.67 440.000 1 0.3
i 1 17.5 10 0 0.5 0.374 493.883 1 0.3
i 1 19.2 10 0 0.5 0.411 415.305 1 0.3
i 1 21 10 0 0.5 0.67 440.000 1 0.3
i 90 0 31
e
</CsScore>
</CsoundSynthesizer>
