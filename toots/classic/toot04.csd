<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; toot04.csd - Chorusing
; from An Instrument Design TOOTorial by Dr. Richard Boulanger
; CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr 4
iamp      =         ampdbfs(p4)              ; convert dBFS to linear amp
iscale    =         iamp * .333              ; scale the amp at initialization
inote     =         cpspch(p5)               ; convert octave.pitch-class to cps

k1        linen     iscale, p6, p3, p7       ; p4=amp

a3        oscil     k1, inote*.996, 1        ; p5=freq
a2        oscil     k1, inote*1.004, 1       ; p6=attack time
a1        oscil     k1, inote, 1             ; p7=release time

          outall    a1+a2+a3
          endin

</CsInstruments>
<CsScore>
f1   0    4096 10   1                        ; sine wave

;ins strt dur  dBFS freq      attack    release
i4   0    1    -15  8.04      0.1       0.7
i4   1    1    -20  8.02      0.07      0.6
i4   2    1    -15  8.00      0.05      0.5
i4   3    1    -20  8.02      0.05      0.4
i4   4    1    -5   8.04      0.1       0.5
i4   5    1    -10  8.04      0.05      0.5
i4   6    2    -0.5 8.04      0.03      1

e

</CsScore>
</CsoundSynthesizer>
