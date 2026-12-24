<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-formant-warp.csd: Octave Up, Mouth Down
; Victor Lazzarini. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1999                ; the end
          event_i   "e", 0, 36
          endin

          instr     1
isiz      =         2048
as        diskin2   "fox.wav", 1, 0, 1  ; the live input
fs1       =         pvsanal(dcblock2(as), isiz, isiz/8, isiz, 1)
fs2       =         pvscale(pvswarp(fs1, 0.6, 0), 2)
a2        pvsynth   fs2
          outs      a2
          endin

          schedule(1,0,20)
</CsInstruments>
<CsScore>
i 1999 0 36  ; stops after 36 seconds
</CsScore>
</CsoundSynthesizer>
