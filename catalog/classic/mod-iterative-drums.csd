<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-iterative-drums.csd: A Drum That Never Stops
; Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1999  ; the end
          event_i   "e", 0, 45
          endin

          instr     1
          outall    (expon(1, p3, 0.001)*rand(p4))*4.1
          schedule(1, 0.1, 0.3, 0.2)
          endin

          schedule(1,0,0.3,0.2)
</CsInstruments>
<CsScore>
i 1999 0 45  ; stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
