<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-wgpluck2a.csd: A Better String
; Unknown author. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

aout      wgpluck2  .1, 20000, 100, .1, p4
          outall    aout/32768
          endin
</CsInstruments>
<CsScore>
i 1 0 6 .01
i 1 + 6 .1
i 1 + 5 .5
i 1 + 4 .8
i 1 + 3 .9
i 1 + 2 .99
</CsScore>
</CsoundSynthesizer>
