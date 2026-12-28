<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-drc-alto-flute.csd: Dr.C: Alto Flute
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
iFreq     =         cpsmidinn(p4)
iAmp      =         p5
; alto flute: one fixed jet for every note keeps the bore in its first mode
kEnv      =         linsegr(0, 0.15, 1, 0.25, 0.85, 0.35, 0)
iJet      =         0.26
aSig      =         wgflute(iAmp, iFreq, iJet, 0.1, 0.1, 0.1, 4.8, 0.05, giSine, 50) * kEnv
; soft band-passed breath bed that follows the note envelope
aBreath   =         butterbp(noise(1, 0), iFreq * 2, iFreq) * kEnv * iAmp * 0.12
; soft chiff at the attack
aChiff    =         butterbp(noise(1, 0), iFreq * 3, iFreq * 1.5) * linseg(1, 0.18, 0) * iAmp * 0.12
; rolling off the highs gives the dark, hollow color
aTone     =         butterlp(aSig + aBreath + aChiff, iFreq * 5 + 800)
aTone     =         dcblock2(aTone)
iPan      =         0.4 + 0.2 * limit((p4 - 55) / 24, 0, 1)
aL        =         aTone * cos(iPan * 1.5708)
aR        =         aTone * sin(iPan * 1.5708)
gaRvbL    +=        aL * 0.45
gaRvbR    +=        aR * 0.45
          outs      aL*2.6, aR*2.6
          endin

          instr     99
aWetL, aWetR reverbsc  gaRvbL, gaRvbR, 0.88, 6500
          outs      (aWetL * 0.35)*2.6, (aWetR * 0.35)*2.6
gaRvbL    =         0
gaRvbR    =         0
          endin
</CsInstruments>
<CsScore>
i 99 0     21
i 1  0.00  1.40 55 0.26
i 1  1.40  1.00 59 0.26
i 1  2.40  1.00 62 0.26
i 1  3.40  1.80 67 0.27
i 1  5.20  1.00 66 0.25
i 1  6.20  1.00 64 0.25
i 1  7.20  2.00 62 0.26
i 1  9.20  1.00 59 0.25
i 1  10.20 1.00 62 0.25
i 1  11.20 1.40 64 0.26
i 1  12.60 2.60 67 0.27
i 1  15.20 3.50 55 0.24
i 1  15.20 3.50 62 0.20
i 1  15.20 3.50 67 0.18
i 1  15.20 3.50 71 0.15
</CsScore>
</CsoundSynthesizer>
