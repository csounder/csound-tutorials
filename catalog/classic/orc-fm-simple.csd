<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; orc-fm-simple.csd: FM as a Reference
; Øyvind Brandtsegg. From The Csound Catalog: Orchestras That Waited for a Score. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FM feedback instrument, regular oscillator
; Oeyvind Brandtsegg 2024

          instr     1

iamp      =         ampdbfs(p4)
icps      =         p5
imodindex_start =         p6
imodindex_end =         p7
kmodindex line      imodindex_start, p3, imodindex_end
ifmfq     =         p8

; FM
amod      oscili    kmodindex*ifmfq, ifmfq
acar      oscili    1, icps+amod

; audio out
          outall    acar*iamp
          endin
</CsInstruments>
<CsScore>
; score written for this library
;   amplitude (dB), carrier, index from, to, modulator
i 1 0         2.6   -9       400   0     2   400
i 1 2.5       2.6   -9       400   0     5   200
i 1 5         2.6   -9       200   6     0   301
i 1 7.5       2.6   -9       150   1     8   150
i 1 10        2.6   -9       400   0     3   567
i 1 12.5      2.6   -9       100   10    0   100
e
</CsScore>
</CsoundSynthesizer>
