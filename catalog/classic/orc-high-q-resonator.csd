<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; orc-high-q-resonator.csd: High Q Resonator
; Joel Ross. From The Csound Catalog: Orchestras That Waited for a Score. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    highQreson, a, akk
ain, kTao, kfco xin
          setksmps  1
aout      init      0
ax        init      0                      ;
ay        init      0                      ;

ktheta    =         (2*3.1415927*kfco)/sr  ;
kr1       =         exp(-1/(kTao*sr))      ;
kx1       =         cos(ktheta) * kr1
ky1       =         sin(ktheta) * kr1

ax_       =         ax                     ;
ax        =         (kx1 * ax ) - (ky1 * ay) + ain
ay        =         (ky1 * ax_) + (kx1 * ay)
aout      =         ax                     ;

          xout      aout
          endop

gaverb    init      0

          instr     highQResonator
ap        mpulse    .5, 0
a1        highQreson ap, .25, p4
          outs      a1, a1
          endin

          instr     dustyResonator
ap        dust      .1, 30
a1        highQreson ap, .15, p4
          outs      a1, a1
          endin

          instr     oscillator
ap        mpulse    .5, 0
kenv      madsr     .1, .2, .6, .4
a1        highQreson ap, 1e6, p4
a1        *=        kenv
          outs      a1, a1
          endin

          instr     resonatorBank1
ap        mpulse    .5, 0
kampenv   madsr     .01, .2, .6, .4
kenv      init      1
iDecayTime init      1
a1        highQreson ap, iDecayTime, p4*1*kenv
a2        highQreson ap, iDecayTime*.8, p4*3*kenv
a3        highQreson ap, iDecayTime*.4, p4*5*kenv
a4        highQreson ap, iDecayTime*.3, p4*7*kenv
a5        highQreson ap, iDecayTime*.2, p4*9*kenv
a6        highQreson ap, iDecayTime*.1, p4*11*kenv
aout      =         (a1+a2+a3+a4+a5+a6) * kampenv * (.1667)
gaverb    +=        aout * .3
          outs      aout, aout
          endin

          instr     resonatorBank2
ap        noise     0.005, 0
kampenv   madsr     .01, .2, .6, .4
kenv      init      1
iDecayTime init      1
a1        highQreson ap, iDecayTime, p4*1*kenv
a2        highQreson ap, iDecayTime*.8, p4*3*kenv
a3        highQreson ap, iDecayTime*.5, p4*5*kenv
a4        highQreson ap, iDecayTime*.4, p4*7*kenv
a5        highQreson ap, iDecayTime*.3, p4*9*kenv
a6        highQreson ap, iDecayTime*.2, p4*11*kenv
aout      =         (a1+a2+a3+a4+a5+a6) * kampenv * (.1667)
gaverb    +=        aout * .3
          outs      aout, aout
          endin

          instr     harmonicArp
avco      vco2      .01, 50
avco      moogladder2 avco, 3000, .1
kenv      linseg    1.3, p3, 2
kampenv   madsr     4, .1, 1, .4
iDecayTime init      .02
a1        highQreson avco, iDecayTime, p4*1*kenv
a2        highQreson avco, iDecayTime, p4*2*kenv
a3        highQreson avco, iDecayTime, p4*3*kenv
a4        highQreson avco, iDecayTime, p4*4*kenv
a5        highQreson avco, iDecayTime, p4*5*kenv
a6        highQreson avco, iDecayTime, p4*6*kenv
aout      =         (a1+a2+a3+a4+a5+a6) * kampenv * .3
aout      tanh      aout
gaverb    +=        aout*.3
          outs      aout, aout
          endin

          instr     reverb
adel      init      0
ain       =         gaverb
aleftout, arightout reverbsc  ain, ain, .91, 12000
          outs      aleftout, arightout
gaverb    =         0
          endin
</CsInstruments>
<CsScore>
; the author's three sections, one after the other

; it's basically a damped resonator
i "highQResonator" 0 1 220

; putting some 'dust' through it
i "dustyResonator" 2 2 300

; with a large time-constant it becomes an oscillator
i "oscillator" 4 3 440

; It works for a modal synthesis type use
i "resonatorBank1" 8  5 50
i "resonatorBank1" 10 5 100
i "resonatorBank1" 12 5 150

; and some slightly more interesting effects...
i "resonatorBank2" 18 5  50
i "resonatorBank2" 20 5  125
i "harmonicArp"    22 12 100
i "resonatorBank2" 25 5  50
i "resonatorBank2" 28 5  180
i "reverb"         0  40
e
</CsScore>
</CsoundSynthesizer>
