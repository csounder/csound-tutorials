<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-pvswarp.csd: Warp the Formants
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

kscal     =         p4
kshift    =         p5
asig      soundin   "fox.wav"                 ; get the signal in
fsig      pvsanal   asig, 1024, 256, 1024, 1  ; analyse it
ftps      pvswarp   fsig, kscal, kshift       ; warp it
atps      pvsynth   ftps                      ; synthesise it
          outs      atps/2, atps/2

          endin
</CsInstruments>
<CsScore>
; change scale
i 1 0 3 1
i 1 + . 1.5
i 1 + . 3
i 1 + . .25
; change shift
i 1 + . 1 0
i 1 + . . 300
i 1 + . . 0
i 1 + . . -300
e
</CsScore>
</CsoundSynthesizer>
