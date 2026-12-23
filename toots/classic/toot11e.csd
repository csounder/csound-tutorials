<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; toot11e.csd - Tempo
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
;ins strt dur  dBFS freq
i11  0    .5   0    200            ; durations cut in half
i .  +    .    <    <
i .  .    .    <    400
i .  .    .    <    <
i .  .    2    -20  200
s
f0   1                   ; one second of silence
s
t    0    120                     ; double time via tempo
;ins strt dur  dBFS freq
i11  0    1    0    200
i .  +    .    <    <
i .  .    .    <    400
i .  .    .    <    <
i .  .    4    -20  200

</CsScore>
</CsoundSynthesizer>
