<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-diskin2.csd: Diskin2
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

ktrans    linseg    1, 5, 2, 10, -2
a1        diskin2   "beats.wav", ktrans, 0, 1, 0, 32
          outs      a1*.86, a1*.86

          endin
</CsInstruments>
<CsScore>
i 1 0 15
e
</CsScore>
</CsoundSynthesizer>
