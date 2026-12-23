<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 142.csd - Equal-Power LFO Panner
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvb     init      0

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
f2   0  4096  10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .062 ; sawtooth, first 16 harmonics
f9   0  513   5 .001 128 .8 128 .6 256 1                                       ; attack for envlpx
f17  0  513   7 0 10 1 246 1 10 0 246 0                                        ; square, for AM

; ins  strt  dur  rvbtim  hfroll
i 199  0     18   2       .8

; ins  strt  dur  dBFS  frq   wave  atk  rel  atkfn  modpth  modfrq  modfn  panfrq  rvbsnd
i 142  0     6    -10   8.09  2     .01  .01  9      1       4       17     1       .3
i 142  6     6    -20   7.09  2     .01  .01  9      1       8       17     .5      .2
i 142  12    6    -20   7.09  2     .01  .01  9      1       12      17     .25     .1

</CsScore>
</CsoundSynthesizer>
