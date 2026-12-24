<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-randc.csd: Random Curves
; Menno Knevel. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; by Menno Knevel - 2024

          instr     1              ; same values every time

krnd      randc     100, 10
aout      oscili    0.8, 440+krnd  ; & listen
          outs      aout, aout

          endin

          instr     2              ; different values every time

krnd      randc     100, 10, 10    ; seed from system clock
aout      oscili    0.8, 440+krnd  ; & listen
          outs      aout, aout

          endin
</CsInstruments>
<CsScore>
i 1 0 3
i 2 4 3
e
</CsScore>
</CsoundSynthesizer>
