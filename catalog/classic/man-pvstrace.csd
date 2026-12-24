<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-pvstrace.csd: The Loudest Bins
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

kn        =         p4
asig      diskin2   "beats.wav", 1
fsig      pvsanal   asig, 1024, 256, 1024, 1  ; analyse it
ftps      pvstrace  fsig, kn                  ; keep kn bins
atps      pvsynth   ftps                      ; synthesise it
          outs      atps, atps

          endin
</CsInstruments>
<CsScore>
i 1 0 2 5
i 1 + 2 10
i 1 + 2 20
i 1 + 2 40
i 1 + 2 80
i 1 + 2 160
e
</CsScore>
</CsoundSynthesizer>
