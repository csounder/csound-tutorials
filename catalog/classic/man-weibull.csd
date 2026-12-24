<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-weibull.csd: Random: Weibull
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; every run time same values

ktri      weibull   100, 1
aout      oscili    0.8, 440+ktri, 1  ; & listen
          outs      aout, aout
          endin

          instr     2                 ; every run time different values

          seed      0
ktri      weibull   100, 1
aout      oscili    0.8, 440+ktri, 1  ; & listen
          outs      aout, aout
          endin

          instr     3                 ; every run time different values

          seed      0
ktri      weibull   100, 10           ; closer to ksigma..
aout      oscili    0.8, 440+ktri, 1  ; & listen
          outs      aout, aout
          endin
</CsInstruments>
<CsScore>
; sine wave
f 1 0 16384 10 1

i 1 0 2
i 2 3 2
i 3 6 2
e
</CsScore>
</CsoundSynthesizer>
