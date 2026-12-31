<CsoundSynthesizer>
; Two bands, an ear test
; Made with The Unanswered Csound, Dr.B's Csound Instrument Library
; Two bands: Yankee Doodle and A march by this page. After ideas of Charles Ives. No note of his is in it.
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

gkRoom init 0.2
gkVol  init 1
gaL    init 0
gaR    init 0

gaFar  init 0
giBuzz ftgen 297, 0, 16384, 11, 1

; every tone: p4 key, p5 loudness, p6 left and right, p7 how bright (far away is dark), p8 how much of the room, p9 which sound, p10 for the answers: impatience
opcode Send, 0, aiii                 ; a sound goes to its place
asig, ipan, icut, iwet xin
asig   butterhp asig, 35
asig   butterlp asig, icut
aL, aR pan2 asig*(1-iwet*.55), ipan
gaL    = gaL+aL
gaR    = gaR+aR
gaFar  = gaFar+asig*iwet
endop

instr 1                              ; the ones who never change
icps   = cpsmidinn(p4)
aenv   linsegr 0, 1.4, 1, 1, 1, 2.6, 0
aenv   = aenv*linseg:a(1, max(p3-2, .1), 1, 2, .15)
if p9 == 0 then                      ; strings with mutes: four of each, never quite together
 k1    jitter .004, .2, .7
 k2    jitter .004, .2, .7
 a1    vco2 .1, icps*(1+k1)
 a2    vco2 .1, icps*(1.0021+k2)
 a3    vco2 .1, icps*(.9976-k1)
 asig  butterlp a1+a2+a3, 500+icps*2.2
elseif p9 == 1 then                  ; glass
 asig  = oscili:a(.17, icps)+oscili:a(.05, icps*2.004)+oscili:a(.05, icps*5.41)*oscili:a(1, .23, -1, .3)+oscili:a(.02, icps*8.93)*oscili:a(1, .31)
elseif p9 == 2 then                  ; a choir without words
 kv    jitter .006, 3, 6
 asrc  gbuzz .5, icps*(1+kv), int(5000/icps), 1, .82, 297
 asig  = (reson(asrc, 420, 70, 1)*.5+reson(asrc, 1050, 100, 1)*.24+reson(asrc, 2600, 160, 1)*.1)*5.5
elseif p9 == 3 then                  ; a far organ
 asig  = oscili:a(.12, icps)+oscili:a(.07, icps*2)+oscili:a(.05, icps*3)+oscili:a(.03, icps*4)+oscili:a(.015, icps*6)
else                                 ; wind that has a pitch
 an    pinkish 1
 asig  = reson(an, icps, icps*.006, 2)*.22+reson(an, icps*2, icps*.01, 2)*.07
endif
       Send asig*aenv*p5*.62, p6, p7, p8
endin

instr 2                              ; the one who asks
icps   = cpsmidinn(p4)
kvib   = linseg:k(0, .35, 0, .4, 1)*oscili:k(.006, 5.1)
if p9 == 0 then                      ; a trumpet
 kidx  linsegr .6, .05, 4.2, .2, 2.7, max(p3-.3, .1), 2.4, .12, .4
 asig  foscili .32, icps*(1+kvib), 1, 1, kidx*(.5+p5)
 aenv  linsegr 0, .035, 1, .12, .8, .14, 0
elseif p9 == 1 then                  ; a low string
 a1    vco2 .3, icps*.5*(1+kvib)
 asig  = butterlp(a1, 1400)+reson(a1, 380, 60, 1)*.2
 aenv  linsegr 0, .12, 1, .2, 0
elseif p9 == 2 then                  ; a bell
 asig  = oscili:a(.22, icps)+oscili:a(.14, icps*2.76)*expon:a(1, 1.2, .1)+oscili:a(.1, icps*5.4)*expon:a(1, .5, .01)+oscili:a(.12, icps*.5)
 aenv  linsegr 1, p3, .5, 1.6, 0
elseif p9 == 3 then                  ; a voice
 asrc  gbuzz .6, icps*(1+kvib*1.6), int(8000/icps), 1, .86, 297
 asig  = (reson(asrc, 660, 80, 1)*.42+reson(asrc, 1120, 90, 1)*.3+reson(asrc, 2750, 130, 1)*.18+reson(asrc, 3300, 170, 1)*.1)*8
 aenv  linsegr 0, .09, 1, .18, 0
else                                 ; a tone out of an old radio
 asig  = tanh((oscili:a(.6, icps*(1+kvib))+oscili:a(.4, icps*2.01)+rand:a(.05))*3)*.34
 asig  butterbp asig, 1500, 1700
 aenv  linsegr 0, .02, 1, .05, 0
endif
       Send asig*aenv*p5*.95, p6, p7, p8
endin

instr 3                              ; the ones who answer
icps   = cpsmidinn(p4)
iu     = p10
kvib   = oscili:k(.004+.012*iu, 5+2*iu)*linseg:k(0, .2, 1)
if p9 == 0 then                      ; flutes. With impatience they get breath and teeth
 an    = butterbp(rand:a(1), icps*2, icps*.5)*(.05+.3*iu)
 asig  = oscili:a(.24, icps*(1+kvib))+oscili:a(.06+.1*iu, icps*2*(1+kvib))+oscili:a(.02+.09*iu, icps*3)+an*.24
 asig  = tanh(asig*(1+2.2*iu))/(1+iu)
 aenv  linsegr 0, .05-.035*iu, 1, .07, 0
elseif p9 == 1 then                  ; reeds
 a1    vco2 .2, icps*(1+kvib), 2, .5-.32*iu
 asig  butterlp a1, 900+5200*iu
 aenv  linsegr 0, .03, 1, .06, 0
elseif p9 == 2 then                  ; birds
 kf    expsegr icps*1.5, max(p3*.4, .02), icps*(2+iu), max(p3*.6, .02), icps*1.2, .04, icps
 asig  oscili .24, kf*(1+oscili:k(.03+.1*iu, 18+30*iu))
 aenv  linsegr 0, .015, 1, .04, 0
elseif p9 == 3 then                  ; sparks
 asig  = pluck(.9, icps, icps, 0, 1)+oscili:a(.3, icps*3.01)*expon:a(1, .25, .01)
 aenv  linsegr 1, .3, 0
else                                 ; people who talk
 asrc  = vco2(.4, icps*.5*(1+oscili:k(.05+.08*iu, 3.1+iu*4)))+rand:a(.05+.1*iu)
 kf    jspline 1, 4+5*iu, 9+9*iu
 asig  = (reson(asrc, 520+260*kf, 80, 1)*.5+reson(asrc, 1500+650*kf, 120, 1)*.3+reson(asrc, 2600, 200, 1)*.12)*4.2
 aenv  linsegr 0, .02, 1, .05, 0
endif
       Send asig*aenv*p5*.8, p6, p7, p8
endin

instr 4                              ; a player in a band. p9: 0 a cornet, 1 a tuba, 2 a drum (p4 = 1 the big one, 0 the small one)
if p9 == 2 then
 if p4 > .5 then
  asig = oscili:a(.42, expon:k(110, .12, 48))*expon:a(1, .22, .004)
 else
  an   rand .5
  asig = butterhp(an, 1400)*expon:a(1, .13, .003)+oscili:a(.2, 190)*expon:a(1, .07, .004)
 endif
 aenv  linsegr 1, .02, 0
else
 icps  = cpsmidinn(p4)
 kidx  linsegr .5, .03, (p9 == 0 ? 3.6 : 2), .12, (p9 == 0 ? 2.2 : 1.2), .05, .2
 a1    foscili .22, icps*(1+oscili:k(.003, 5.6)), 1, 1, kidx
 a2    foscili .16, icps*1.006, 1, 1, kidx*.9
 asig  = a1+a2
 aenv  linsegr 0, .02, 1, .1, .75, .05, 0
endif
       Send asig*aenv*p5*2.1, p6, p7, p8
endin

instr 89                             ; the far room: what is far away reaches you mostly from here
aL, aR reverbsc gaFar, gaFar, .9, 5200
gaL    = gaL+aL*.6
gaR    = gaR+aR*.6
gaFar  = 0
endin

instr 90                             ; the room, and out
awL, awR reverbsc gaL, gaR, 0.84, 8000
       outs tanh((gaL+awL*gkRoom)*gkVol*.8), tanh((gaR+awR*gkRoom)*gkVol*.8)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
; the first band stands on the left, the second one on the right
i 4 0.3 0.5 60 0.34 .22 7000 .25 0 0
i 4 0.3 0.333 36 0.3 .22 7000 .25 1 0
i 4 0.3 0.22 1 0.2 .22 7000 .25 2 0
i 4 0.306 0.489 55 0.34 .22 7000 .25 0 0
i 4 0.856 0.5 60 0.34 .22 7000 .25 0 0
i 4 0.856 0.22 0 0.2 .22 7000 .25 2 0
i 4 0.862 0.489 55 0.34 .22 7000 .25 0 0
i 4 1.411 0.5 62 0.34 .22 7000 .25 0 0
i 4 1.411 0.333 31 0.3 .22 7000 .25 1 0
i 4 1.411 0.22 1 0.2 .22 7000 .25 2 0
i 4 1.417 0.489 59 0.34 .22 7000 .25 0 0
i 4 1.967 0.5 64 0.34 .22 7000 .25 0 0
i 4 1.967 0.22 0 0.2 .22 7000 .25 2 0
i 4 1.973 0.489 61 0.34 .22 7000 .25 0 0
i 4 2.244 0.12 0 0.2 .22 7000 .25 2 0
i 4 2.522 0.5 60 0.34 .22 7000 .25 0 0
i 4 2.522 0.333 36 0.3 .22 7000 .25 1 0
i 4 2.522 0.22 1 0.2 .22 7000 .25 2 0
i 4 2.528 0.489 55 0.34 .22 7000 .25 0 0
i 4 3.078 0.5 64 0.34 .22 7000 .25 0 0
i 4 3.078 0.22 0 0.2 .22 7000 .25 2 0
i 4 3.084 0.489 61 0.34 .22 7000 .25 0 0
i 4 3.633 0.5 62 0.34 .22 7000 .25 0 0
i 4 3.633 0.333 31 0.3 .22 7000 .25 1 0
i 4 3.633 0.22 1 0.2 .22 7000 .25 2 0
i 4 3.639 0.489 59 0.34 .22 7000 .25 0 0
i 4 4.189 0.5 55 0.34 .22 7000 .25 0 0
i 4 4.189 0.22 0 0.2 .22 7000 .25 2 0
i 4 4.195 0.489 52 0.34 .22 7000 .25 0 0
i 4 4.467 0.12 0 0.2 .22 7000 .25 2 0
i 4 4.744 0.5 60 0.34 .22 7000 .25 0 0
i 4 4.744 0.333 36 0.3 .22 7000 .25 1 0
i 4 4.744 0.22 1 0.2 .22 7000 .25 2 0
i 4 4.75 0.489 55 0.34 .22 7000 .25 0 0
i 4 5.3 0.5 60 0.34 .22 7000 .25 0 0
i 4 5.3 0.22 0 0.2 .22 7000 .25 2 0
i 4 5.306 0.489 55 0.34 .22 7000 .25 0 0
i 4 5.856 0.5 62 0.34 .22 7000 .25 0 0
i 4 5.856 0.333 31 0.3 .22 7000 .25 1 0
i 4 5.856 0.22 1 0.2 .22 7000 .25 2 0
i 4 5.862 0.489 59 0.34 .22 7000 .25 0 0
i 4 6.411 0.5 64 0.34 .22 7000 .25 0 0
i 4 6.411 0.22 0 0.2 .22 7000 .25 2 0
i 4 6.417 0.489 61 0.34 .22 7000 .25 0 0
i 4 6.689 0.12 0 0.2 .22 7000 .25 2 0
i 4 6.967 1 60 0.34 .22 7000 .25 0 0
i 4 6.967 0.333 36 0.3 .22 7000 .25 1 0
i 4 6.967 0.22 1 0.2 .22 7000 .25 2 0
i 4 6.973 0.978 55 0.34 .22 7000 .25 0 0
i 4 7.522 0.22 0 0.2 .22 7000 .25 2 0
i 4 8.078 1 59 0.34 .22 7000 .25 0 0
i 4 8.078 0.333 31 0.3 .22 7000 .25 1 0
i 4 8.078 0.22 1 0.2 .22 7000 .25 2 0
i 4 8.084 0.978 56 0.34 .22 7000 .25 0 0
i 4 8.633 0.22 0 0.2 .22 7000 .25 2 0
i 4 8.911 0.12 0 0.2 .22 7000 .25 2 0
i 4 9.189 0.5 60 0.34 .22 7000 .25 0 0
i 4 9.189 0.333 36 0.3 .22 7000 .25 1 0
i 4 9.189 0.22 1 0.2 .22 7000 .25 2 0
i 4 9.195 0.489 55 0.34 .22 7000 .25 0 0
i 4 9.744 0.5 60 0.34 .22 7000 .25 0 0
i 4 9.744 0.22 0 0.2 .22 7000 .25 2 0
i 4 9.75 0.489 55 0.34 .22 7000 .25 0 0
i 4 10.3 0.5 62 0.34 .22 7000 .25 0 0
i 4 10.3 0.333 31 0.3 .22 7000 .25 1 0
i 4 10.3 0.22 1 0.2 .22 7000 .25 2 0
i 4 10.306 0.489 59 0.34 .22 7000 .25 0 0
i 4 10.856 0.5 64 0.34 .22 7000 .25 0 0
i 4 10.856 0.22 0 0.2 .22 7000 .25 2 0
i 4 10.862 0.489 61 0.34 .22 7000 .25 0 0
i 4 0.3 0.75 64 0.34 .78 7000 .25 0 0
i 4 0.3 0.333 40 0.3 .78 7000 .25 1 0
i 4 0.3 0.22 1 0.2 .78 7000 .25 2 0
i 4 0.306 0.733 59 0.34 .78 7000 .25 0 0
i 4 0.856 0.22 0 0.2 .78 7000 .25 2 0
i 4 1.133 0.25 68 0.34 .78 7000 .25 0 0
i 4 1.139 0.244 65 0.34 .78 7000 .25 0 0
i 4 1.411 0.5 71 0.34 .78 7000 .25 0 0
i 4 1.411 0.333 35 0.3 .78 7000 .25 1 0
i 4 1.411 0.22 1 0.2 .78 7000 .25 2 0
i 4 1.417 0.489 68 0.34 .78 7000 .25 0 0
i 4 1.967 0.5 71 0.34 .78 7000 .25 0 0
i 4 1.967 0.22 0 0.2 .78 7000 .25 2 0
i 4 1.973 0.489 68 0.34 .78 7000 .25 0 0
i 4 2.244 0.12 0 0.2 .78 7000 .25 2 0
i 4 2.522 0.75 73 0.34 .78 7000 .25 0 0
i 4 2.522 0.333 40 0.3 .78 7000 .25 1 0
i 4 2.522 0.22 1 0.2 .78 7000 .25 2 0
i 4 2.528 0.733 70 0.34 .78 7000 .25 0 0
i 4 3.078 0.22 0 0.2 .78 7000 .25 2 0
i 4 3.356 0.25 71 0.34 .78 7000 .25 0 0
i 4 3.362 0.244 68 0.34 .78 7000 .25 0 0
i 4 3.633 1 68 0.34 .78 7000 .25 0 0
i 4 3.633 0.333 35 0.3 .78 7000 .25 1 0
i 4 3.633 0.22 1 0.2 .78 7000 .25 2 0
i 4 3.639 0.978 65 0.34 .78 7000 .25 0 0
i 4 4.189 0.22 0 0.2 .78 7000 .25 2 0
i 4 4.467 0.12 0 0.2 .78 7000 .25 2 0
i 4 4.744 0.75 69 0.34 .78 7000 .25 0 0
i 4 4.744 0.333 40 0.3 .78 7000 .25 1 0
i 4 4.744 0.22 1 0.2 .78 7000 .25 2 0
i 4 4.75 0.733 66 0.34 .78 7000 .25 0 0
i 4 5.3 0.22 0 0.2 .78 7000 .25 2 0
i 4 5.578 0.25 68 0.34 .78 7000 .25 0 0
i 4 5.584 0.244 65 0.34 .78 7000 .25 0 0
i 4 5.856 0.5 66 0.34 .78 7000 .25 0 0
i 4 5.856 0.333 35 0.3 .78 7000 .25 1 0
i 4 5.856 0.22 1 0.2 .78 7000 .25 2 0
i 4 5.862 0.489 63 0.34 .78 7000 .25 0 0
i 4 6.411 0.5 68 0.34 .78 7000 .25 0 0
i 4 6.411 0.22 0 0.2 .78 7000 .25 2 0
i 4 6.417 0.489 65 0.34 .78 7000 .25 0 0
i 4 6.689 0.12 0 0.2 .78 7000 .25 2 0
i 4 6.967 1.5 69 0.34 .78 7000 .25 0 0
i 4 6.967 0.333 40 0.3 .78 7000 .25 1 0
i 4 6.967 0.22 1 0.2 .78 7000 .25 2 0
i 4 6.973 1.467 66 0.34 .78 7000 .25 0 0
i 4 7.522 0.22 0 0.2 .78 7000 .25 2 0
i 4 8.078 0.333 35 0.3 .78 7000 .25 1 0
i 4 8.078 0.22 1 0.2 .78 7000 .25 2 0
i 4 8.633 0.5 66 0.34 .78 7000 .25 0 0
i 4 8.633 0.22 0 0.2 .78 7000 .25 2 0
i 4 8.639 0.489 63 0.34 .78 7000 .25 0 0
i 4 8.911 0.12 0 0.2 .78 7000 .25 2 0
i 4 9.189 0.75 64 0.34 .78 7000 .25 0 0
i 4 9.189 0.333 40 0.3 .78 7000 .25 1 0
i 4 9.189 0.22 1 0.2 .78 7000 .25 2 0
i 4 9.195 0.733 59 0.34 .78 7000 .25 0 0
i 4 9.744 0.22 0 0.2 .78 7000 .25 2 0
i 4 10.022 0.25 68 0.34 .78 7000 .25 0 0
i 4 10.028 0.244 65 0.34 .78 7000 .25 0 0
i 4 10.3 0.5 71 0.34 .78 7000 .25 0 0
i 4 10.3 0.333 35 0.3 .78 7000 .25 1 0
i 4 10.3 0.22 1 0.2 .78 7000 .25 2 0
i 4 10.306 0.489 68 0.34 .78 7000 .25 0 0
i 4 10.856 0.5 71 0.34 .78 7000 .25 0 0
i 4 10.856 0.22 0 0.2 .78 7000 .25 2 0
i 4 10.862 0.489 68 0.34 .78 7000 .25 0 0
i 89 0 13
i 90 0 13
e
</CsScore>
</CsoundSynthesizer>
