<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-wgclar.csd: One Clarinet Note
; Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

kamp      init      .95
kfreq     =         440
kstiff    =         -0.3
iatt      =         0.1
idetk     =         0.1
kngain    =         0.2
kvibf     =         5.735
kvamp     =         0.1
ifn       =         1

a1        wgclar    kamp, kfreq, kstiff, iatt, idetk, kngain, kvibf, kvamp, ifn
          outall    a1

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1  ; GEN10

i 1 0 1
e
</CsScore>
</CsoundSynthesizer>
