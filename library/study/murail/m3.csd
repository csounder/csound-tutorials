<CsoundSynthesizer>
; From a bell to brass: two thirds of the way
; Study Room Murail, Dr.B's Csound Instrument Library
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

instr 4                              ; a spectrum between two others. p9 and p10 the tables, p11 and p12 the place between them, at the beginning and at the end
kt     line p4, p3, p4+p3
ku     = min(1, kt/p8)
ke     = min(1, kt*(4+60*(1-p11)*table(24, p9)+60*p11*table(24, p10)))*min(1, max(0, (p8-kt)*1.6))
a1     Bank 0, k(p7), p9, p10, p11+(p12-p11)*ku, kt
a1     = a1*interp(ke)*.17
aL     = a1*sqrt(1-p6)*1.41
aR     = a1*sqrt(p6)*1.41
gaL    = gaL+aL*p5
gaR    = gaR+aR*p5
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.85, 7000
       outs tanh((gaL+awL*0.25)*0.8), tanh((gaR+awR*0.25)*0.8)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 4 0 5 0 0.76 .5 110 5 701 700 0.667 0.667
i 90 0 7
e
</CsScore>
</CsoundSynthesizer>
