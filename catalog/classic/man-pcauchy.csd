<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-pcauchy.csd: Random: Cauchy, Positive Side
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                   ; every run time same values

kalpha    pcauchy   1000
aout      oscili    0.8, 440+kalpha, 1  ; & listen
          outs      aout, aout
          endin

          instr     2                   ; every run time different values

          seed      0
kalpha    pcauchy   1000
aout      oscili    0.8, 440+kalpha, 1  ; & listen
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
