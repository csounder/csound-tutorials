<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-futile-2.csd: Futile Movement: Endless Scale
; Iain McCurdy. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giSine    ftgen     0, 0, 4097, 10, 1
giOctFn   ftgen     0, 0, 1024, -20, 6, 1, 1

          instr     1
aAmp      linsegr   0, 0.01, 1, 0.01, 0
iOctCnt   =         7
iBasFrq   =         220
kBrite    =         0
iTone     =         p4
a1        hsboscil  0.2, iTone, kBrite, iBasFrq, giSine, giOctFn, iOctCnt
          outall    (a1*aAmp)*5
          endin
</CsInstruments>
<CsScore>
; tone
i 1 0 0.5 0
i 1 + 0.5 0.083333
i 1 + 0.5 0.166667
i 1 + 0.5 0.25
i 1 + 0.5 0.333333
i 1 + 0.5 0.416667
i 1 + 0.5 0.5
i 1 + 0.5 0.583333
i 1 + 0.5 0.666667
i 1 + 0.5 0.75
i 1 + 0.5 0.833333
i 1 + 0.5 0.916667
s
</CsScore>
</CsoundSynthesizer>
