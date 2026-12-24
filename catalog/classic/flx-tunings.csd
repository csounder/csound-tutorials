<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; flx-tunings.csd: Pythagorean, Just, Mean-Tone, Equal
; Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     Pythagorean
giScale[] fillarray 1, 9/8, 81/64, 4/3, 3/2
          schedule("LetPlay",0,0)
          endin

          instr     Meantone
giScale[] fillarray 1, 10/9, 5/4, 4/3, 3/2
          schedule("LetPlay",0,0)
          endin

          instr     Quatertone
giScale[] fillarray 1, 2^(1/24), 2^(2/24), 2^(3/24), 2^(4/24)
          schedule("LetPlay",0,0)
          endin

          instr     Partials
giScale[] fillarray 1, 2, 3, 4, 5
          schedule("LetPlay",0,0)
          endin

          instr     LetPlay
indx      =         0
          while indx < 5 do
          schedule("Play",indx,2,giScale[indx])
indx      +=        1
          od
          endin

          instr     Play
iFreq     =         mtof:i(60) * p4
aSnd      vco2      .2, iFreq, 8
aOut      linen     aSnd, .1, p3, p3/2
          outs      aOut*3.4, aOut*3.4
          endin
</CsInstruments>
<CsScore>
i "Pythagorean" 0  10
i "Meantone"    10 10
i "Quatertone"  20 10
i "Partials"    30 10
</CsScore>
</CsoundSynthesizer>
