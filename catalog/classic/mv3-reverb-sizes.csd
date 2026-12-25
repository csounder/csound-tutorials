<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-reverb-sizes.csd: Three Sizes of Reverb
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.12.4_reverbsc

gasig1    init      0
gasig2    init      0

          instr     1

a1, a2    diskin2   "drums_loop.aif", 1, 0, 1

          outs      a1*.31, a2*.31

          vincr     gasig1, a1
          vincr     gasig2, a2

          endin

          instr     2  ; reverb

aL, aR    reverbsc  gasig1, gasig2, p4, p5

          outs      aL*.31, aR*.31

          clear     gasig1, gasig2

          endin
</CsInstruments>
<CsScore>
; p4 = room size
; p5 = filtro  frequenze alte

i 1 0 4
i 2 0 4 .6 12000  ; small "live" room
s
i 1 0 4
i 2 0 4 .8 12000  ; small hall
s
i 1 0 4
i 2 0 4 .9 12000  ; large hall
s
i 1 0 4
i 2 0 4 1 12000  ; infinite
s
</CsScore>
</CsoundSynthesizer>
