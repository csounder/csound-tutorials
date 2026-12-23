<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 137.csd - Global Reverb and Echo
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
f5   0  0     1 "hellorcb.aif" 0 0 0                                           ; speaking voice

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

</CsScore>
</CsoundSynthesizer>
