<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-third-octaves.csd: Workbench: Third-Octave Tones
; Jim Hearon. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kenv      expseg    0.01, p3*.25, 1.0, p3*.5, 1.0, p3*.25, 0.01
kfreq     =         20
kband     =         kfreq * (exp(log(2.0) * (p4)/3.0))
aout      oscili    .854 * kenv, kband, 1
          outall    aout
          endin
</CsInstruments>
<CsScore>
; One period of a sine wave
f 1 0 8192 10 1

i 1 0 5 0
i . + . 1
i . . . 2
i . . . 3
i . . . 4
i . . . 5
i . . . 6
i . . . 7
i . . . 8
i . . . 9
i . . . 10
i . . . 11
i . . . 12
i . . . 13
i . . . 14
i . . . 15
i . . . 16
i . . . 17
i . . . 18
i . . . 19
i . . . 20
i . . . 21
i . . . 22
i . . . 23
i . . . 24
i . . . 25
i . . . 26
i . . . 27
i . . . 28
i . . . 29
i . . . 30
e
</CsScore>
</CsoundSynthesizer>
