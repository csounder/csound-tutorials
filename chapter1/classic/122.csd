<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 122.csd - Simple Spectral Fusion
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     122                  ; SIMPLE SPECTRAL FUSION
idur      =         p3
iamp      =         ampdbfs(p4)
ifrq      =         cpspch(p5)
ifun      =         p6
iatk      =         p7
irel      =         p8
iatkfun   =         p9
index1    =         p10
index2    =         p11
kenv      envlpx    iamp, iatk, idur, irel, iatkfun, .7, .01
kmodswp   expon     index1, idur, index2
kbuzswp   expon     20, idur, 1
asig3     foscil    kenv, ifrq, 1, 1, kmodswp, ifun
asig2     buzz      kenv, ifrq*.99, kbuzswp+1, ifun
asig1     pluck     iamp, ifrq*.5, ifrq, 0, 1
amix      =         asig1+asig2+asig3
          outall    amix
          dispfft   amix, .25, 1024
          endin

</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                             ; sine wave
f9   0  513   5 .001 128 .8 128 .6 256 1                                       ; attack for envlpx
f10  0  513   5 .01 64 1 64 .5 64 .99 64 .6 64 .98 64 .7 64 .97 32 .8 32 1     ; fluttering attack for envlpx

; ins  strt  dur  dBFS  frq   wave  atk  rel  atkfn  indx1  indx2
i 122  0     4    -20   7.09  1     .01  .2   10     1      30
i 122  4.5   5    -20   7.00  1     1    .1   9      10     60
i 122  10    10   -20   5.09  1     3    2    10     60     3
i 122  13    7    -24   7.04  1     .5   1    9      3      100

</CsScore>
</CsoundSynthesizer>
