<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-randi.csd: Random Lines
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; same values every time

krnd      randi     100, 10
aout      oscili    0.8, 440+krnd, 1  ; & listen
          outs      aout, aout

          endin

          instr     2                 ; different values every time

krnd      randi     100, 10, 10       ; seed from system clock
aout      oscili    0.8, 440+krnd, 1  ; & listen
          outs      aout, aout

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1  ; sine wave.

i 1 0 1
i 2 2 1
e
</CsScore>
</CsoundSynthesizer>
