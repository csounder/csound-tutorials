<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-one-minute-loop.csd: Record and Loop at Once
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
aMic      diskin2   "fox.wav", 1, 0, 1  ; the live input
asig, krec sndloop   aMic, 1, 1, 0.6, 0.02
          outall    ((aMic*.1)+asig)*.77
          endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>
