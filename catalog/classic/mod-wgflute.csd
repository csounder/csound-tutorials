<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-wgflute.csd: One Flute Note
; Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

kamp      =         .95
kfreq     =         440
kjet      =         0.32
iatt      =         0.1
idetk     =         0.1
kngain    =         0.15
kvibf     =         5.925
kvamp     =         0.05
ifn       =         1

a1        wgflute   kamp, kfreq, kjet, iatt, idetk, kngain, kvibf, kvamp, ifn
          outall    a1

          endin
</CsInstruments>
<CsScore>
; Table #1, a sine wave.
f 1 0 16384 10 1

; Play Instrument #1 for two seconds.
i 1 0 2
e
</CsScore>
</CsoundSynthesizer>
