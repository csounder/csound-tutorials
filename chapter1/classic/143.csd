<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 143.csd - Bending Strings with Envelope Panning
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvb     init      0

          instr     143                  ; BENDING STRINGS WITH ENVELOPE PAN
idur      =         p3
iamp      =         ampdbfs(p4)
ifrq1     =         cpspch(p5)
ifrq2     =         cpspch(p6)
itim1     =         p7
itim2     =         p8
ipnv1     =         p9
ipnv2     =         p10
irvbsnd   =         p11
kenv      linen     iamp, .01, idur, .01
kfrq      linseg    ifrq1, itim1, ifrq2, itim2, ifrq1
kpaneg    expseg    ipnv1, itim1, ipnv2, itim2, ipnv1
asig      pluck     kenv, kfrq, ifrq1, 0, 1
kpan      limit     kpaneg, 0, 1
          out       asig*sqrt(kpan), asig*sqrt(1-kpan)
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
; ins  strt  dur  rvbtim  hfroll
i 199  0     12   1       .3

; ins  strt  dur  dBFS  frq1   frq2   tim1  tim2  pan1  pan2  rvbsnd
i 143  0     1.2  -10   8.09   8.04   .3    .9    1     .01   .01
i 143  1     1.1  -8    8.08   9.03   .4    .7    .01   1     .02
i 143  2     1.3  -6    8.10   9.06   1     .3    1     .4    .03
i 143  3     .9   -12   8.10   10.03  .89   .01   .2    1     .04
i 143  3.5   1    -19   7.09   7.06   .02   .78   .9    .3    .05
i 143  4.01  .7   -19   7.092  7.075  .5    .2    .2    1     .06
i 143  4.5   .6   -14   9.08   8.01   .2    .4    .01   .8    .07
i 143  5     .5   -6    8.00   8.07   .04   .46   .7    .5    .08
i 143  5.2   .8   -5    7.01   10.11  .1    .7    1     .01   .09
i 143  5.9   .3   -15   9.11   5.11   .05   .25   .1    .7    .1

</CsScore>
</CsoundSynthesizer>
