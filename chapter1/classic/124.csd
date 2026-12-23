<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 124.csd - Sweeping Amplitude Modulation
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     124                  ; SWEEPING AMPLITUDE MODULATION
idur      =         p3
iamp      =         ampdbfs(p4)
ifrq      =         cpspch(p5)
ifun      =         p6
iatk      =         p7
irel      =         p8
iatkfun   =         p9
imodp1    =         p10
imodp2    =         p11
imodfr1   =         p12
imodfr2   =         p13
imodfun   =         p14
kenv      envlpx    iamp, iatk, idur, irel, iatkfun, .7, .01
kmodpth   expon     imodp1, idur, imodp2
kmodfrq   line      cpspch(imodfr1), idur, cpspch(imodfr2)
alfo      oscil     kmodpth, kmodfrq, imodfun
asig      oscil     alfo, ifrq, ifun
          outall    asig*kenv
          endin

</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                             ; sine wave
f10  0  513   5 .01 64 1 64 .5 64 .99 64 .6 64 .98 64 .7 64 .97 32 .8 32 1     ; fluttering attack for envlpx

; ins  strt  dur  dBFS  frq   wave  atk  rel  atkfn  modp1  modp2  modfr1  modfr2  modfn
i 124  0     .6   -20   8.09  1     .01  .01  10     10     1      9.00    8.09    1
i 124  1     .5   -20   8.07  1     .01  .01  10     10     5      5.00    7.07    1
i 124  2     .4   -20   7.05  1     .02  .02  10     10     8      12.05   6.04    1
i 124  3     .7   -20   6.00  1     .03  .03  10     5      10     4.00    14.00   1

</CsScore>
</CsoundSynthesizer>
