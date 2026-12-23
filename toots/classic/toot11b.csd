<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; toot11b.csd - The + sign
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
i11  0    1    0    200            ; with +
i .  +    .    .    300
i .  .    .    .    500
s
f0   1                   ; one second of silence
s
;ins strt dur  dBFS freq
i11  0    1    0    200            ; written out
i11  1    1    0    300
i11  2    1    0    500

</CsScore>
</CsoundSynthesizer>
