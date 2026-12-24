<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-wgpluck-bright.csd: A Brighter wgpluck
; Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

icps      =         220
iamp      =         20000
kpick     =         0.5
iplk      =         0
idamp     =         30
ifilt     =         10

axcite    oscil     1, 1, 1
apluck    wgpluck   icps, iamp, kpick, iplk, idamp, ifilt, axcite
          outall    apluck/14895

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1  ; GEN10

i 1 0 2
e
</CsScore>
</CsoundSynthesizer>
