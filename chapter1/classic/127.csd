<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 127.csd - FM and Pluck with Delayed Vibrato
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     127                  ; FM AND PLUCK WITH DELAYED VIBRATO
idur      =         p3
iamp      =         ampdbfs(p4)
ifrq      =         cpspch(p5)
iatk      =         p6
irel      =         p7
ivibdel   =         p8
ivibdpt   =         p9
ivibfrq   =         p10
imdfrq1   =         cpspch(p11)
imdfrq2   =         cpspch(p12)
imdndx1   =         p13
imdndx2   =         p14
kenv      linen     iamp, iatk, idur, irel
kvibenv   linseg    0, ivibdel, 1, idur-ivibdel, .3
klfo      oscil     kvibenv*ivibdpt, ivibfrq, 1
kmodfrq   line      imdfrq1, p3, imdfrq2
kmodndx   linseg    imdndx1, p3/2, imdndx2, p3/2, imdndx1
amod      oscil     kmodndx*ifrq, kmodfrq, 1
aplk      pluck     iamp, ifrq+klfo, ifrq, 0, 1
asig      oscil     kenv, ifrq+klfo+amod, 1
amix      =         asig+aplk
          outall    amix
          endin

</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                             ; sine wave

; ins  strt  dur    dBFS  frq   atk  rel  vibdel  vibdep  vibfrq  modfr1  modfr2  indx1  indx2
i 127  0     3.1    -14   7.09  .01  .3   1.2     6       5       7.10    7.09    10     4
i 127  3     3.1    -14   6.04  .1   .4   2.2     4       7       6.04    8.03    2      12
i 127  6     3.1    -14   5.09  .31  .5   3       5       7       10.09   5.09    7      3
i 127  9     14     -20   5.09  2    5    7       10      36      4.02    12.03   40     20
i 127  9.06  13.94  -20   6.09  1    5    9       14      56      4.03    12.02   30     10
i 127  9.1   13.9   -20   7.09  .5   5    11      18      86      4.04    12.01   15     30

</CsScore>
</CsoundSynthesizer>
