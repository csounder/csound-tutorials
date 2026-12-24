<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-quad.csd: Four Speakers
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     101
kgate     expon     6000, p3, .001
a1        oscil     kgate, cpspch(p4), 1
a2        oscil     kgate, cpspch(p5), 1
a3        oscil     kgate, cpspch(p6), 1
a4        oscil     kgate, cpspch(p7), 1
          outq      (a1*p8)/4256, (a2*p9)/4256, (a3*p10)/4256, (a4*p11)/4256
          endin
</CsInstruments>
<CsScore>
; Function 1 uses the GEN10 subroutine to compute a sine wave
f 1 0 4096 10 1 0 1 1 0 0 1 1 1 0 0 0 1 1 1 1 0 0 0 0 1

; inst start duration
i 101 0 1 8.00 8.02 8.04 8.05 .6 0  0  0
i 101 + . 8.00 8.02 8.04 8.05 0  .6 0  0
i 101 + . 8.00 8.02 8.04 8.05 0  0  .6 0
i 101 + . 8.00 8.02 8.04 8.05 0  0  0  .6
s

s
i 101 0 2 8.00 8.02 8.04 8.05 .6 .6 .6 .6
s

s
i 101 0 1 8.00 8.02 8.04 8.05 0  0  0  .6
i 101 + . 8.00 8.02 8.04 8.05 0  0  .6 0
i 101 + . 8.00 8.02 8.04 8.05 0  .6 0  0
i 101 + . 8.00 8.02 8.04 8.05 .6 0  0  0
s

s
i 101 0 2 8.00 8.02 8.04 8.05 .6 .6 .6 .6
</CsScore>
</CsoundSynthesizer>
