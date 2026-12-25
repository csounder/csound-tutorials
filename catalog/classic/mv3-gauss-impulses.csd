<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-gauss-impulses.csd: Gaussian Impulses that Multiply
; Peiman Khosravi. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

gaInput   init      0

          instr     1
kcps      =         2000
kdev      =         .2

aenv      expon     1, p3, .0000001
kenv      downsamp  aenv
ares      gausstrig .5, kcps*kenv, kdev
gaInput   =         ares*aenv

          endin

          instr     2
kdur      gaussi    .5, 1, 5
kdur      =         (kdur+.2)*2

ktrig     metro     15000
          schedkwhen ktrig, 0.001, 100, 1, 0, kdur

kfreq     randomi   100, 20000, 8
kres      randomi   .1, .9, .1
asig      moogladder gaInput, kfreq, kres
          outall    asig*2.6
          endin
</CsInstruments>
<CsScore>
i 2 0 36
</CsScore>
</CsoundSynthesizer>
