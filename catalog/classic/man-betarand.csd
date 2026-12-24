<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-betarand.csd: Random: Beta
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

          instr     1                  ; every run time same values

kbeta     betarand  100, 1, 1
aout      oscili    0.8, 440+kbeta, 1  ; & listen
          outs      aout, aout
          endin

          instr     2                  ; every run time different values

          seed      0
kbeta     betarand  100, 1, 1
aout      oscili    0.8, 440+kbeta, 1  ; & listen
          outs      aout, aout
          endin
</CsInstruments>
<CsScore>
; sine wave
f 1 0 16384 10 1

i 1 0 2
i 2 3 2
e
</CsScore>
</CsoundSynthesizer>
