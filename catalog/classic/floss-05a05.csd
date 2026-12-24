<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-05a05.csd: linseg Stops, line Goes On
; Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Example by Iain McCurdy

giSine    ftgen     0, 0, 2^12, 10, 1  ; a sine wave

          instr     1                  ; linseg envelope
aCps      linseg    300, 1, 600        ; linseg holds its last value
aSig      poscil    0.2, aCps, giSine
          outall    aSig*4.2
          endin

          instr     2                  ; line envelope
aCps      line      300, 1, 600        ; line continues its trajectory
aSig      poscil    0.2, aCps, giSine
          outall    aSig*4.2
          endin
</CsInstruments>
<CsScore>
i 1 0 5  ; linseg envelope
i 2 6 5  ; line envelope e
</CsScore>
</CsoundSynthesizer>
