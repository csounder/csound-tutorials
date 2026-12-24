<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-amdf.csd: A Sine Sings with the Voice
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     3                   ; Method 3 (from pitchamdf.csd)
ain       diskin2   "fox.wav", 1, 0, 1  ; the live input
ain       dcblock   ain
asig      tone      ain, 1000
kcps, kamp pitchamdf asig, 150, 500, 200
kamp2     =         kamp
; Synthesize
aout      oscil     kamp2, kcps, 1
aenv      linen     1, .01, p3, .246
aout      =         aout*aenv
          outs      aout, aout
          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1
; p1 p2 p3
; i# strt dur
i 3 0 20
</CsScore>
</CsoundSynthesizer>
