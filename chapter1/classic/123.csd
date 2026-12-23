<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 123.csd - Amplitude Modulation
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     123                  ; AMPLITUDE MODULATION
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
kenv      envlpx    iamp, iatk, idur, irel, iatkfun, .7, .01
klfo      oscil     imodpth, imodfrq, imodfun
asig      oscil     klfo, ifrq, ifun
          outall    asig*kenv
          endin

</CsInstruments>
<CsScore>
f2   0  4096  10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .062 ; sawtooth, first 16 harmonics
f9   0  513   5 .001 128 .8 128 .6 256 1                                       ; attack for envlpx
f16  0  513   7 0 256 1 256 0                                                  ; triangle, for AM
f17  0  513   7 0 10 1 246 1 10 0 246 0                                        ; square, for AM
f18  0  513   7 0 10 1 502 0                                                   ; single ramp, for AM

; ins  strt  dur  dBFS  frq   wave  atk  rel  atkfn  modpth  modfrq  modfn
i 123  0     2    -10   8.09  2     .01  .01  9      1       4       16
i 123  3     2    -10   8.07  2     .01  .01  9      1       4       17
i 123  6     10   -10   8.05  2     .01  .01  9      1       3       16
i 123  8     8    -10   8.00  2     .01  .01  9      1       4       18
i 123  10    6    -10   7.09  2     .01  .01  9      1       5       17
i 123  12    4    -10   6.05  2     .01  .01  9      1       2       18

</CsScore>
</CsoundSynthesizer>
