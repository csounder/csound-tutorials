<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-two-loops.csd: Two Ways to Write a Loop
; Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0                           ; makes the random choice each time different

          instr     100                         ; Oscillator
          setksmps  1
irand     random    0, p4
kEnv      madsr     0.1, 0.1, 0.9, 0.1
a1        oscils    0.1, 440*(2^(irand/12)), 0  ; Sine-Osc, producing random freqs between 440 and 1760 hz
          outs      a1*kEnv, a1*kEnv
          endin

; The "if" method..
          instr     1
          setksmps  1
iIndex    =         0                           ; index
iLimit    =         p4
loop1:                                          ; label
          event_i   "i", 100, 0, 1, iLimit      ; this generates a scoreline from the instrument..
iIndex    =         iIndex+1
          if (iIndex < 5) igoto loop1
          endin

; Using loop_lt..
          instr     2
          setksmps  1
iIndex    =         0                           ; index
iLimit    =         p4
loop2:                                          ; label
          event_i   "i", 100, 0, 1, iLimit      ; this generates a scoreline from the instrument..
          loop_lt   iIndex, 1, 5, loop2
          endin
</CsInstruments>
<CsScore>
i 1 0 2 24
i 2 3 2 24
i 2 5 2 12
i 2 7 2 2
e
</CsScore>
</CsoundSynthesizer>
