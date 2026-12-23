<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 138.csd - Sweeping FM with Vibrato and Panning
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvb     init      0

          instr     138                  ; SWEEPING FM WITH VIBRATO & DISCRETE PAN
idur      =         p3
iamp      =         ampdbfs(p4)
ifrq      =         cpspch(p5)
ifc       =         p6
ifm       =         p7
iatk      =         p8
irel      =         p9
indx1     =         p10
indx2     =         p11
indxtim   =         p12
ilfodep   =         p13
ilfofrq   =         p14
ipan      =         p15
irvbsnd   =         p16
kampenv   expseg    .00001, iatk, iamp, idur/9, iamp*.6, idur-(iatk+irel+idur/9), iamp*.7, irel, .00001
klfo      oscil     ilfodep, ilfofrq, 1
kindex    expon     indx1, indxtim, indx2
asig      foscil    kampenv, ifrq+klfo, ifc, ifm, kindex, 1
          out       asig*ipan, asig*(1-ipan)
garvb     =         garvb+(asig*irvbsnd)
          endin

          instr     199                  ; GLOBAL REVERB
irvbtim   =         p4
ihiatn    =         p5
arvb      nreverb   garvb, irvbtim, ihiatn
          outall    arvb
garvb     =         0
          endin

</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                             ; sine wave

; ins  strt  dur  rvbtim  hfroll
i 199  0     22   1.3     .1

; ins  strt  dur  dBFS  frq   fc  fm  atk  rel  indx1  indx2  indxt  lfodep  lfofrq  pan  rvbsnd
i 138  0     2    -10   8.09  1   2   .01  .2   20     4      .5     7       5       1    .1
i 138  2     2    -10   .     2   1   .    .    10     1      .8     .       6       0    .2
i 138  5     .2   -10   .     1   2   .    .1   30     .      .01    9       4       1    .1
i 138  +     .    -11   .     2   1   .    .    <      <      <      <       <       <    <
i 138  +     .    -12   .     1   3   .    .    .      .      .      .       .       .    .
i 138  +     .    -13   .     3   1   .    .    .      .      .      .       .       .    .
i 138  +     .    -14   .     1   4   .    .    .      .      .      .       .       .    .
i 138  +     .    -15   .     4   1   .    .    .      .      .      .       .       .    .
i 138  +     .    -16   .     1   5   .    .    .      .      .      .       .       .    .
i 138  +     .    -17   .     5   1   .    .    .      .      .      .       .       .    .
i 138  +     .    -18   .     1   6   .    .    .      .      .      .       .       .    .
i 138  +     1    -19   .     6   1   .    .    10     3      .2     4       10      0    .04
i 138  +     .2   -19   .     6   1   .    .    <      <      <      <       <       <    <
i 138  +     .    -18   .     1   6   .    .    .      .      .      .       .       .    .
i 138  +     .    -17   .     5   1   .    .    .      .      .      .       .       .    .
i 138  +     .    -16   .     1   5   .    .    .      .      .      .       .       .    .
i 138  +     .    -15   .     4   1   .    .    .      .      .      .       .       .    .
i 138  +     .    -14   .     1   4   .    .    .      .      .      .       .       .    .
i 138  +     .    -13   .     3   1   .    .    .      .      .      .       .       .    .
i 138  +     .    -12   .     1   3   .    .    .      .      .      .       .       .    .
i 138  +     .    -11   .     2   1   .    .    .      .      .      .       .       .    .
i 138  +     .2   -10   .     1   2   .    .1   30     1      .01    9       4       1    .1
i 138  +     2    -10   .     2   1   .    .2   10     4      .8     7       6       1    .2
i 138  2.5   4    -10   .     1   2   .    .    20     4      .5     .       5       0    .1

</CsScore>
</CsoundSynthesizer>
