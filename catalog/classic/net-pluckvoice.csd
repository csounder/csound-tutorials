<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-pluckvoice.csd: A String That Is Spoken To
; Unknown author. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
; ar       repluck   iplk, xam, icps, kpick, krefl, axcite
a1        diskin    "hellorcb.aif", 1
a1        =         a1*32768
asig      repluck   p6, p4, cpspch(p5), p7, p8, a1
          outall    asig/41478
          endin
</CsInstruments>
<CsScore>
i 1 0 6 5000 3.00 .1 .1 .5
s
i 1 0 5 4000 4.00 .1 .1 .5
i 1 1 5 4000 6.07 .2 .4 .3
i 1 2 5 4000 5.09 .5 .3 .1
i 1 3 5 4000 7.11 .4 .8 .2
s

i 1 0 5 4000 5.00 .1 .1 .5
i 1 1 5 4000 7.09 .2 .4 .3
i 1 2 4 4000 6.04 .5 .3 .1
i 1 3 4 4000 8.07 .4 .8 .2
</CsScore>
</CsoundSynthesizer>
