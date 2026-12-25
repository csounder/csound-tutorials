<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-gauss-fly.csd: A Gaussian Fly
; Unknown author. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

          seed      0

kRandifreq1 linseg    15, 7, 15, 10, .2
kRandifreq2 linseg    4.5, 7, 2.9, 10, .2
kshift    linseg    300, 7, 300, 10, 300, 2, 1
aenv      linseg    0, .1, 1, 19.2, 1, .05, 0

kfreq     gaussi    .2, 1, kRandifreq1
kfreq     =         ((kfreq+.2)*300)+kshift

ares      gausstrig .2, kfreq, .03

irange    =         .5
kpan      gaussi    irange, 1, kRandifreq2
kpan      =         ((kpan+irange)+(irange/3.83))*.5

irange2   =         .5
again     gaussi    irange2, .5, kRandifreq2
again     =         (again+irange2)+(irange2/3.83)
aout1, aout2 pan2      ares*again*aenv, kpan, 1

          outs      aout1*6.5, aout2*6.5

          endin
</CsInstruments>
<CsScore>
i 1 0 20
</CsScore>
</CsoundSynthesizer>
