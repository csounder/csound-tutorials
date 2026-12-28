<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-drc-metal-plate.csd: Dr.C: A Bowed Metal Plate Goes out of Tune
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

giSine    ftgen     0, 0, 4096, 10, 1
gaRvbL    init      0
gaRvbR    init      0

          instr     1
iDrcNote  =         p4
iDrcVel   =         1*p5/127
iF        =         cpsmidinn(iDrcNote)
iAmp      =         iDrcVel
; slow bow swell, fixed-time release
kEnv      =         linsegr(0, 1.5, 1, 1, 0.8, 3, 0)
; detune grows over ten seconds, plus a slow wobble
kDet      =         linseg(0, 10, 1)
kWob      =         randi(0.0015, 0.6)
a1        =         oscili(0.5, iF * (1 + kWob))
a2        =         oscili(0.35, iF * 2.32 * (1 + kDet * 0.004 + kWob))
a3        =         oscili(0.25, iF * 3.67 * (1 + kDet * 0.009 - kWob))
a4        =         oscili(0.18, iF * 4.98 * (1 + kDet * 0.015 + kWob))
a5        =         oscili(0.12, iF * 6.41 * (1 - kDet * 0.02))
; bow friction noise around the second mode
aN        =         butterbp(rand(0.6), iF * 2.32, iF * 0.3) * 0.15
aSig      =         (a1 + a2 + a3 + a4 + a5 + aN) * kEnv * iAmp * 0.5
aSig      =         dcblock2(aSig)
gaRvbL    +=        aSig * 0.5
gaRvbR    +=        aSig * 0.5
          outs      aSig*.75, aSig*.75
          endin

          instr     99
aL, aR    reverbsc  gaRvbL, gaRvbR, 0.9, 9000
          outs      (aL * 0.35)*.75, (aR * 0.35)*.75
          clear     gaRvbL, gaRvbR
          endin
</CsInstruments>
<CsScore>
i 99 0 20

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
