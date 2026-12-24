<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cqt-routing.csd: Macros and Routing
; Alex Hofmann. From The Csound Catalog: CsoundQt Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
aSaw      oscili    0.2, 150, 1
          outs      aSaw, aSaw
          endin

          instr     2
aSaw      oscili    0.2, 150, 1
aFiltered lowpass2  aSaw, 200, 5
          outs      aFiltered, aFiltered
          endin

          instr     3
kSinLFO   oscili    50, 3, 2
aSaw      oscili    0.2, 150+kSinLFO, 1
aFiltered lowpass2  aSaw, 200, 5
          outs      aFiltered, aFiltered
          endin

          instr     4
kSinLFO   oscili    50, 3, 2
aSaw      oscili    0.2, 150, 1
aFiltered lowpass2  aSaw, 200+kSinLFO, 5
          outs      aFiltered, aFiltered
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 7 -1 1024 1  ; saw-waveform functiontable
f 2 0 1024 10 1  ; sine-waveform functiontable
;  instr  start  dur
i 1 0 2
i 2 3 2
i 3 6 2
i 4 9 2
e
</CsScore>
</CsoundSynthesizer>
