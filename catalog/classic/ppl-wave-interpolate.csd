<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ppl-wave-interpolate.csd: From One Wave to Another
; Joachim Heintz. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giPoint   =         0
giTriWave ftgen     0, 0, 8192, 7, 1, giPoint, -1, (8192 - giPoint), 1

          instr     1
iAmpl     =         ampdbfs(p4)
iFreq     =         p5
aOut      poscil    iAmpl, iFreq, giTriWave
          outs      aOut, aOut
          endin

          instr     2
iPoint    =         4000
iTriWave  ftgen     0, 0, 8192, 7, 1, iPoint, -1, (8192 - iPoint), 1
          tableicopy giTriWave, iTriWave
          endin
</CsInstruments>
<CsScore>
i 1 0 4 -1 300
i 2 2 0
</CsScore>
</CsoundSynthesizer>
