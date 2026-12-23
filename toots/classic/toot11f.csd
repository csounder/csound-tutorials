<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; toot11f.csd - Time-warping
; from An Instrument Design TOOTorial by Dr. Richard Boulanger
; CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr 11
asig1     pluck     ampdbfs(p4)/2, p5, p5, 0, 1
asig2     pluck     ampdbfs(p4)/2, p5*1.003, p5*1.003, 0, 1
          outall    asig1 + asig2
          endin

</CsInstruments>
<CsScore>
t    0 60   4 400   8 60          ; accelerando, then ritard
;ins strt dur  dBFS freq
i11  0    1    -20  200
i .  +    .    <    500
i .  .    .    0    800
i .  .    .    <    500
i .  .    .    -20  200
i .  .    .    0    1000
i .  .    .    <    600
i .  .    .    -20  200
i .  .    8    0    100

</CsScore>
</CsoundSynthesizer>
