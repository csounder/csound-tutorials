<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-zfractalnoise.csd: Fractal Noise
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

kbeta     linseg    0, p3/4, 2, p3/4, 0, p3*0.1, 2, p3*0.15, 0
          seed      20120124
aout      fractalnoise 0.05, kbeta
          outs      aout, aout

          endin
</CsInstruments>
<CsScore>
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
