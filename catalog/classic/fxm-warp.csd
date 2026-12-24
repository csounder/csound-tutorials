<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-warp.csd: A Larger Head, a Smaller Head
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

kscal     =         p4
asig      soundin   "fox.wav"                 ; get the signal in
fsig      pvsanal   asig, 1024, 256, 1024, 1  ; analyse it
ftps      pvswarp   fsig, kscal, 0            ; warp it
atps      pvsynth   ftps                      ; synthesise it
          outs      atps*.56, atps*.56

          endin
</CsInstruments>
<CsScore>
i 1 0 3 1
i 1 + 3 1.5
i 1 + 3 3
i 1 + 3 .25
e
</CsScore>
</CsoundSynthesizer>
