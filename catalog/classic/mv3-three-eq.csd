<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-three-eq.csd: Boost Three Bands
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.6.13_eqfil

          instr     1   ; suono originale

a1, a2    diskin2   "loop2.wav", 1, 0, 1
          outs      a1*.7, a1*.7

          endin

          instr     2   ; suono equalizzato

a1, a2    diskin2   "loop2.wav", 1, 0, 1

kcf       =         p4  ; frequenza centrale
kbw       =         p5  ; notch banda
kgain     =         p6  ; notch gain

aeq       eqfil     a1, kcf, kbw, kgain
          outs      aeq*.7, aeq*.7

          endin
</CsInstruments>
<CsScore>
i 1 0 4  ; suono originale
s
i 2 0 4 200 200 3
s
i 2 0 4 600 100 6
s
i 2 0 4 1200 2000 3
s
i 2 0 4 100 50 4
s
</CsScore>
</CsoundSynthesizer>
