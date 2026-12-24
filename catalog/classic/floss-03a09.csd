<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-03a09.csd: Why Slow Envelopes Click
; Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         128
nchnls    =         2
0dbfs     =         1

; example by joachim heintz

          instr     1  ; envelope at k-time
aSine     oscils    .5, 800, 0
kEnv      transeg   0, .1, 5, 1, .1, -5, 0
aOut      =         aSine * kEnv
          outs      aOut, aOut
          endin

          instr     2  ; envelope at a-time
aSine     oscils    .5, 800, 0
aEnv      transeg   0, .1, 5, 1, .1, -5, 0
aOut      =         aSine * aEnv
          outs      aOut, aOut
          endin
</CsInstruments>
<CsScore>
r 5  ; repeat the following line 5 times
i 1 0 1
s  ; end of section
r 5
i 2 0 1
e
</CsScore>
</CsoundSynthesizer>
