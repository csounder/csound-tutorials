<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-gendyx.csd: Gendy with Curves
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

aout      gendyx    0.7, 1, 1, 1, 1, 20, 1000, 0.5, 0.5, 4, 0.13
          outs      aout, aout

          endin
</CsInstruments>
<CsScore>
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
