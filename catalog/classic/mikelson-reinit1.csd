<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-reinit1.csd: Arpeggio with reinit
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1

istep     init      0
ifqc      init      cpspch(p5)
kfqc      init      ifqc*(istep+1)/4

loop:

kampenv   linseg    0, .01, p4, .08, p4, .01, 0

          timout    0, .1, next1
istep     =         frac((istep + 1)/8)*8
kfqc      =         ifqc*(istep+1)/4
          reinit    loop

next1:

aout      oscil     kampenv, kfqc, 1
          outall    aout

          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1 .5 .2 .1

i 1 0 2 .61 8.00
</CsScore>
</CsoundSynthesizer>
