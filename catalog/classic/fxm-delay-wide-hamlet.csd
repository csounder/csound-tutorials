<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-delay-wide-hamlet.csd: Mono to Wide Stereo
; Pete Goodeve. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gSfname   =         "sp_hamlet.aif"

          instr     1
a1        diskin    gSfname
adelt     =         10
kamt      =         0.3
adel      vdelayx   a1, adelt*0.001, 0.1, 4
aL        =         a1+(adel*kamt)
aR        =         a1-(adel*kamt)
          outs      aL, aR
          endin

          instr     2
a1        diskin    gSfname
          outs      a1, a1
          endin
</CsInstruments>
<CsScore>
i 1 0  9
i 2 10 9
</CsScore>
</CsoundSynthesizer>
