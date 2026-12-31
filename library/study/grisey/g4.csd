<CsoundSynthesizer>
; A low tone unfolds, the partials are very far away
; Study Room Grisey, Dr.B's Csound Instrument Library
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

gaL    init 0
gaR    init 0
giSine ftgen 0, 0, 16384, 10, 1
gi0    ftgen 700, 0, 25, -2, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, .6, .75, .9, 1, .85, .7, .5, .4, .28, .2, .14, .1, 0
gi1    ftgen 701, 0, 25, -2, .5, 1, 1.2, 1.5, 2, 2.52, 2.67, 3, 4, 5.33, 6.1, 8, .8, 1, .8, .5, .9, .5, .4, .45, .4, .25, .2, .15, .55
gi2    ftgen 702, 0, 25, -2, 1, 3, 5, 7, 9, 11, 2, 13, 15, 4, 17, 19, 1, .7, .5, .35, .25, .2, .05, .12, .08, .04, .05, .03, 0
gi3    ftgen 703, 0, 25, -2, 1, 1.52, 1.94, 2.41, 2.98, 3.47, 4.16, 4.83, 5.51, 6.3, 7.22, 8.37, .9, .7, .8, .6, .7, .5, .55, .4, .4, .3, .25, .2, .25
gi4    ftgen 704, 0, 25, -2, 1, 2, 3, 4, 5, 6, 7, 8, 14, 15, 16, 17, 1, .8, .55, .35, .12, .06, .04, .03, .2, .28, .24, .14, 0
gi5    ftgen 705, 0, 25, -2, 1, 1.5, 2, 2.25, 3, 3.37, 4.5, 5.06, 6.75, 7.59, 9, 10.1, 1, .8, .6, .6, .45, .4, .3, .25, .2, .15, .1, .08, 0
opcode Bank, a, ikiikk
 ino_, kf, ia, ib, kpo, kt xin
 ir1   table ino_, ia
 ir2   table ino_, ib
 il1   table ino_+12, ia
 il2   table ino_+12, ib
 id1   table 24, ia
 id2   table 24, ib
 krt   = ir1*(ir2/ir1)^kpo
 kdc   = (id1+(id2-id1)*kpo)*(.5+ino_*.16)
 kl    = (il1+(il2-il1)*kpo)*exp(-kt*kdc)
 kl    = kl*(1+.12*sin(kt*(2.1+ino_*.7)+ino_))
 a1    oscili kl*(kf*krt > 13000 ? 0 : 1), min(kf*krt, 13000), giSine
 if ino_ < 11 then
  a2   Bank ino_+1, kf, ia, ib, kpo, kt
  a1   = a1+a2
 endif
       xout a1
endop
opcode Axis, a, kk
 khz, kax xin
 an    rand 1, 2
 kw    = (1-kax)^2.2
 ab1   butterbp an, khz, 4+khz*2.4*kw
 ab2   butterbp an, khz*2, 5+khz*2.6*kw
 ab3   butterbp an, khz*3.02, 6+khz*3*kw
 ab4   butterbp an, khz*5, 9+khz*4*kw
 kno   = 2.6/sqrt(1+khz*kw*.05+.02*khz)
 anoi  = (ab1+ab2*.6+ab3*.5+ab4*.35)*kno
 kvi   oscili .004*kax, 5.1, giSine
 a1    vco2 .55, khz*(1+kvi), 10
 a1    butterlp a1, 300+khz*(1.5+3*kax)
 ks    = limit(kax*1.7-.55, 0, 1)
       xout anoi*(1-ks*.93)+a1*ks
endop

instr 1                              ; a low brass tone. The louder, the brighter
kt     line p4, p3, p4+p3
ke     = min(1, kt*14)*min(1, max(0, (p8-kt)*3))*(.45+.55*exp(-kt*1.1))
a1     vco2 .6, p7*(1-.012*exp(-kt*18)), 0
a1     butterlp a1, 160+3400*ke*ke
a1     butterlp a1, 300+5200*ke
a1     = a1*interp(ke)*1.1
aL     = a1*sqrt(1-p6)*1.41
aR     = a1*sqrt(p6)*1.41
gaL    = gaL+aL*p5
gaR    = gaR+aR*p5
endin

instr 2                              ; a player of the ensemble. p9 which one: 0 flute, 1 clarinet, 2 string, 3 horn, 4 string harmonic. p10 seconds to come
kt     line p4, p3, p4+p3
ke     = min(1, kt/p10)*min(1, max(0, (p8-kt)/(.25+p8*.25)))
ke     = ke*ke*(3-2*ke)
kvi    oscili .0035*min(1, kt), 4.6+rnd(1), giSine
kf     = p7*(1+kvi)
if p9 == 0 then
 a1    oscili .7, kf, giSine
 a2    oscili .14, kf*2, giSine
 an    rand .3, 2
 an    butterbp an, kf, 30+kf*.1
 a1    = a1+a2+an
elseif p9 == 1 then
 a1    vco2 .6, kf, 10
 a1    butterlp a1, kf*2.6+200
elseif p9 == 2 then
 a1    vco2 .6, kf, 0
 a2    vco2 .4, kf*1.0021, 0
 a1    butterlp a1+a2, kf*2.2+500
elseif p9 == 3 then
 a1    vco2 .8, kf, 12
 a1    butterlp a1, 250+kf*3*ke
else
 a1    oscili .6, kf, giSine
 an    rand .5, 2
 an    butterbp an, kf, 20+kf*.03
 a1    = a1+an
endif
a1     = a1*interp(ke)*.62
aL     = a1*sqrt(1-p6)*1.41
aR     = a1*sqrt(p6)*1.41
gaL    = gaL+aL*p5
gaR    = gaR+aR*p5
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.88, 7000
       outs tanh((gaL+awL*0.3)*0.9), tanh((gaR+awR*0.3)*0.9)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 0 3 0 .5 .5 41.203 3
i 2 0.250 7.750 0 0.139 0.120 88.514 7.750 3 0.25
i 2 0.526 7.474 0 0.168 0.410 154.510 7.474 2 0.31
i 2 0.747 7.253 0 0.188 0.701 195.649 7.253 1 0.38
i 2 0.952 7.048 0 0.198 0.231 277.234 7.048 3 0.44
i 2 1.146 6.854 0 0.168 0.521 321.516 6.854 2 0.51
i 2 1.334 6.666 0 0.139 0.812 394.763 6.666 1 0.57
i 2 1.515 6.485 0 0.119 0.342 468.505 6.485 2 0.64
i 2 1.692 6.308 0 0.109 0.632 507.553 6.308 0 0.70
i 2 1.866 6.134 0 0.089 0.163 624.044 6.134 2 0.76
i 2 2.036 5.964 0 0.083 0.453 632.278 5.964 0 0.83
i 2 2.203 5.797 0 0.061 0.743 786.585 5.797 1 0.89
i 2 2.368 5.632 0 0.050 0.274 969.149 5.632 4 0.96
i 2 2.531 5.469 0 0.043 0.564 1153.998 5.469 0 1.02
i 2 2.691 5.309 0 0.032 0.854 1418.942 5.309 4 1.09
i 90 0 9.5
e
</CsScore>
</CsoundSynthesizer>
