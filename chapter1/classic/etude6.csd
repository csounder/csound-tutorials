<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; etude6.csd - Reverb and Panning
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gacmb     init      0
garvb     init      0

          instr     137                  ; GLOBAL COMB/VERB LOSCIL
idur      =         p3
iamp      =         ampdbfs(p4)
ifrq      =         cpspch(p5)
ifun      =         p6
iatk      =         p7
irel      =         p8
irvbsnd   =         p9
icmbsnd   =         p10
kenv      linen     iamp, iatk, idur, irel
asig      loscil    kenv, ifrq, ifun, 440
          outall    asig
garvb     =         garvb+(asig*irvbsnd)
gacmb     =         gacmb+(asig*icmbsnd)
          endin

          instr     198                  ; GLOBAL ECHO
idur      =         p3
itime     =         p4
iloop     =         p5
kenv      linen     1, .01, idur, .01
acomb     comb      gacmb, itime, iloop, 0
          outall    acomb*kenv
          endin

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

          instr     139                  ; FILTERED NOISE WITH RANDOM PAN AND REVERB SEND
idur      =         p3
iamp      =         p4
inoise      =         p5
iatk      =         p6
irel      =         p7
icut1     =         p8
icut2     =         p9
irvbsnd   linrand   .25
ipan      betarand  1, 1, 1
kenv      linen     iamp, iatk, idur, irel
kcut      expon     icut1, idur, icut2
anoise    rand      inoise
afilt4    tone      anoise, kcut
afilt3    tone      afilt4, kcut
afilt2    tone      afilt3, kcut
afilt1    tone      afilt2, kcut
asig      =         afilt1*kenv
          out       asig*ipan, asig*(1-ipan)
garvb     =         garvb+(asig*irvbsnd)
          endin

          instr     140                  ; DUAL MONO - PLUCK + BUZZ
idur      =         p3
iamp      =         ampdbfs(p4)
ifrq      =         cpspch(p5)
iatkl     =         p6
irell     =         p7
ihrm1r    =         p8
ihrm2r    =         p9
irvbsnd   =         p10
kenvl     linen     1, .001, idur, .1
kenvr     linen     iamp, iatkl, idur, irell
khrmr     line      ihrm1r, idur, ihrm2r
asigl     pluck     iamp*kenvl, ifrq, ifrq, 2, 1
asigr     buzz      kenvr, ifrq, khrmr+1, 1
          out       asigl, asigr
garvb     =         garvb+((asigl+asigr)*irvbsnd)
          endin

          instr     141                  ; AMPLITUDE MODULATION LFO PANNER
idur      =         p3
iamp      =         ampdbfs(p4)
ifrq      =         cpspch(p5)
ifun      =         p6
iatk      =         p7
irel      =         p8
iatkfun   =         p9
imodpth   =         p10
imodfrq   =         p11
imodfun   =         p12
ipanfrq   =         p13
irvbsnd   =         p14
kenv      envlpx    iamp, iatk, idur, irel, iatkfun, .7, .01
kpan      oscil     .5, ipanfrq, 1
klfo      oscil     imodpth, imodfrq, imodfun
asig      oscil     klfo*kenv, ifrq, ifun
kpanlfo   =         kpan+.5
          out       asig*kpanlfo, asig*(1-kpanlfo)
garvb     =         garvb+(asig*irvbsnd)
          endin

          instr     142                  ; AMPLITUDE MODULATION EQUAL-POWER PANNER
idur      =         p3
iamp      =         ampdbfs(p4)
ifrq      =         cpspch(p5)
ifun      =         p6
iatk      =         p7
irel      =         p8
iatkfun   =         p9
imodpth   =         p10
imodfrq   =         p11
imodfun   =         p12
ipanfrq   =         p13
irvbsnd   =         p14
kenv      envlpx    iamp, iatk, idur, irel, iatkfun, .7, .01
kpan      oscil     .5, ipanfrq, 1
klfo      oscil     imodpth, imodfrq, imodfun
asig      oscil     klfo*kenv, ifrq, ifun
kpanlfo   =         kpan+.5
          out       asig*sqrt(kpanlfo), asig*sqrt(1-kpanlfo)
garvb     =         garvb+(asig*irvbsnd)
          endin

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

          instr     200                  ; RUNS LAST AND EMPTIES THE ECHO BUS
gacmb     =         0
          endin

</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                             ; sine wave
f2   0  4096  10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .062 ; sawtooth, first 16 harmonics
f5   0  0     1 "hellorcb.aif" 0 0 0                                           ; speaking voice
f9   0  513   5 .001 128 .8 128 .6 256 1                                       ; attack for envlpx
f17  0  513   7 0 10 1 246 1 10 0 246 0                                        ; square, for AM

; instr 137: Global Reverb and Echo
; ins  strt  dur  rvbtim  hfroll
i 199  0     3    2.6     .1
i 199  3     9    8.6     .9
i 199  12    2    1.6     .5
i 199  46    6    4.6     .8

; ins  strt  dur  time  loop
i 198  15    10   10    .25
i 198  25    10   10    .56
i 198  35    5    5     .1
i 198  40    2.1  1     .01
i 198  42.2  3    3     .02
i 198  46    6    10    .8
i 198  46    6    10    .3
i 198  46    6    10    .5

; ins  strt  dur   dBFS  frq    sample  atk  rel  rvbsnd  cmbsnd
i 137  0     .4    -20   8.09   5       .01  .01  .3      0
i 137  3     .4    -20   8.085  5       .01  .01  .6      0
i 137  12    .4    -20   8.095  5       .01  .01  .1      0
i 137  15    .4    -20   8.08   5       .01  .01  0       .2
i 137  25    .4    -20   8.10   5       .01  .01  0       .4
i 137  35    .4    -20   8.10   5       .01  .01  0       .3
i 137  40    2.1   -10   8.105  5       .01  .01  0       .4
i 137  42.2  2.36  -10   8.085  5       .01  .01  0       .7
i 137  46    2.1   -20   8.09   5       .01  .01  .3      .6
i 137  47    2.1   -20   8.09   5       .01  .01  .5      .6

; empties the echo bus
i 200  0    52
s
f0 1
s
; instr 138: Sweeping FM with Vibrato and Panning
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
s
f0 1
s
; instr 139: Filtered Noise with Random Panning
; ins  strt  dur  rvbtim  hfroll
i 199  0     18   2.1     .8

; ins  strt  dur  amp  noise  atk  rel  cut1   cut2
i 139  0     .15  1    0.6    .01  .01  10000  50
i 139  +     .    <    .      .    .    <
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .5   .      .    .    100
i 139  .     .    <    .      .    .    <
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     3    1    .      .    .    10000
s
f0 1
s
; instr 140: Dual Mono: Pluck and Buzz
; ins  strt  dur   rvbtim  hfroll
i 199  0     11.1  1.1     .1

; ins  strt  dur  dBFS  frq   atk  rel  harm1  harm2  rvbsnd
i 140  0     1    -10   6.09  .01  .2   20     3      .2
i 140  +     .    -20   6.08  .01  .2   10     1      .1
i 140  .     .    -25   6.07  .01  .2   40     6      .2
i 140  .     .    -30   6.06  .01  .2   15     8      .1
i 140  .     .    -25   6.07  .01  .2   9      3      .2
i 140  .     .    -20   6.08  .01  .2   12     2      .1
i 140  .     .    -15   6.09  .01  .2   16     3      .2
i 140  .     1.5  -10   5.09  .01  .2   50     10     .4
s
f0 1
s
; instr 141: Amplitude Modulation LFO Panner
; ins  strt  dur  rvbtim  hfroll
i 199  0     18   2       .8

; ins  strt  dur  dBFS  frq   wave  atk  rel  atkfn  modpth  modfrq  modfn  panfrq  rvbsnd
i 141  0     6    -10   8.09  2     .01  .01  9      1       4       17     1       .3
i 141  6     6    -20   7.09  2     .01  .01  9      1       8       17     .5      .2
i 141  12    6    -20   7.09  2     .01  .01  9      1       12      17     .25     .1
s
f0 1
s
; instr 142: Equal-Power LFO Panner
; ins  strt  dur  rvbtim  hfroll
i 199  0     18   2       .8

; ins  strt  dur  dBFS  frq   wave  atk  rel  atkfn  modpth  modfrq  modfn  panfrq  rvbsnd
i 142  0     6    -10   8.09  2     .01  .01  9      1       4       17     1       .3
i 142  6     6    -20   7.09  2     .01  .01  9      1       8       17     .5      .2
i 142  12    6    -20   7.09  2     .01  .01  9      1       12      17     .25     .1
s
f0 1
s
; instr 143: Bending Strings with Envelope Panning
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
