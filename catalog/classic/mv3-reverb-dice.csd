<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-reverb-dice.csd: A Room that Changes Its Size
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.12.5_randomverb

gasig1    init      0
gasig2    init      0

          instr     1

a1, a2    diskin2   "drums_loop.aif", 1, 0, 1

          outs      a1*.77, a2*.77

          vincr     gasig1, a1
          vincr     gasig2, a2

          endin

          instr     2         ; reverb

ksize     randomi   0, 1, 2
kfilt     randomi   100, (sr)/2, 10

aL, aR    reverbsc  gasig1, gasig2, ksize, kfilt

kpan      randomi   0, 1, 10  ; random pan
a1, a2    pan2      (aL+aR)*.7, kpan

          outs      a1*.77, a2*.77

          clear     gasig1, gasig2

          endin
</CsInstruments>
<CsScore>
i 1 0 36
i 2 0 36
</CsScore>
</CsoundSynthesizer>
