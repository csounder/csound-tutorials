<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-03i01-traditional-syntax.csd: One Swell, Written Line by Line
; Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kFade     linseg    0, p3/2, 1, p3/2, 0
kSlide    expseg    400, p3/2, 800, p3/2, 600
aTone     poscil    kFade, kSlide
          outall    aTone*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 5
</CsScore>
</CsoundSynthesizer>
