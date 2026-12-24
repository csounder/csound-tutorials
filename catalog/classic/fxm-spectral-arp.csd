<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-spectral-arp.csd: An Arpeggio inside the Voice
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

          instr     1
asig      diskin2   "fox.wav", 1, 0, 1          ; the live input
idepth    =         p4

fsig      pvsanal   asig, 1024, 256, 1024, 1    ; analyse it
kbin      oscili    0.1, 0.5, 1                 ; ftable 1 in the 0-1 range
ftps      pvsarp    fsig, kbin+0.01, idepth, 2  ; arpeggiate it (range 220.5 - 2425.5)
atps      pvsynth   ftps                        ; synthesise it

          outall    atps
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1  ; sine wave

i 1 0 10 0.9
i 1 + 10 0.5
e
</CsScore>
</CsoundSynthesizer>
