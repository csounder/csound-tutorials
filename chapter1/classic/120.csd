<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 120.csd - Simple Chorusing
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     120                  ; SIMPLE CHORUSING
idur      =         p3
iamp      =         ampdbfs(p4)
ifrq      =         cpspch(p5)
ifun      =         p6
iatk      =         p7
irel      =         p8
iatkfun   =         p9
kenv      envlpx    iamp, iatk, idur, irel, iatkfun, .7, .01
asig3     oscil     kenv, ifrq*.99, ifun
asig2     oscil     kenv, ifrq*1.01, ifun
asig1     oscil     kenv, ifrq, ifun
amix      =         asig1+asig2+asig3
          outall    amix
          display   kenv, idur
          endin

</CsInstruments>
<CsScore>
f2   0  4096  10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .062 ; sawtooth, first 16 harmonics
f9   0  513   5 .001 128 .8 128 .6 256 1                                       ; attack for envlpx
f10  0  513   5 .01 64 1 64 .5 64 .99 64 .6 64 .98 64 .7 64 .97 32 .8 32 1     ; fluttering attack for envlpx

; ins  strt  dur  dBFS  frq   wave  atk  rel  atkfn
i 120  0     2    -17   6.09  2     .5   1    9
i 120  2     2    -14   6.08  2     .5   1    10
i 120  4     2    -13   6.06  2     .5   1    9
i 120  6     2    -8    6.04  2     .5   1    10
i 120  8     5    -15   5.09  2     .5   1    9
i 120  8.2   5    -16   6.04  2     .5   1    10
i 120  8.4   5    -20   7.01  2     .5   1    9
i 120  8.6   5    -22   8.09  2     .5   1    10

</CsScore>
</CsoundSynthesizer>
