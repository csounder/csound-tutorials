<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 125.csd - Amplitude Modulated Sample
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     125                  ; AMPLITUDE MODULATED SAMPLE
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
asig      loscil    alfo, ifrq, ifun, 440
          outall    asig*kenv
          endin

</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                             ; sine wave
f5   0  0     1 "hellorcb.aif" 0 0 0                                           ; speaking voice
f10  0  513   5 .01 64 1 64 .5 64 .99 64 .6 64 .98 64 .7 64 .97 32 .8 32 1     ; fluttering attack for envlpx

; ins  strt  dur  dBFS  frq   sample  atk  rel  atkfn  modp1  modp2  modfr1  modfr2  modfn
i 125  0     9.7  -20   8.09  5       .01  .01  10     10     1      1.09    10.09   1
i 125  10    9.7  -20   8.09  5       .01  .01  10     1      10     10.09   1.09    1

</CsScore>
</CsoundSynthesizer>
