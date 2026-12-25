<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-beats-backward.csd: Beats Backward and Out of Breath
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.8.1_diskin2

          instr     1
a1        diskin2   "beats.wav", -1, 0, 1
          outall    a1*.85
          endin

          instr     2
kspeed    linseg    .1, p3/2, 10, p3/2, .1
a1        diskin2   "beats.wav", kspeed, 0, 1
          outall    a1*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 4
s
i 2 0 4
s
</CsScore>
</CsoundSynthesizer>
