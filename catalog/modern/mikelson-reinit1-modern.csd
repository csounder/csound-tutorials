<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-reinit1-modern.csd: Arpeggio with reinit
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1, .5, .2, .1)

instr 1

  step:i = 0
  ifqc:i = cpspch(p5)
  kfqc:k init ifqc * (step + 1) / 4

loop:

  ampenv:k = linseg:k(0, 0.01, p4, 0.08, p4, 0.01, 0)

  timout 0, 0.1, next1
  step = frac((step + 1) / 8) * 8
  kfqc = ifqc * (step + 1) / 4
  reinit loop

next1:

  aout:a = oscil:a(ampenv, kfqc, 1)
  outall aout

endin
</CsInstruments>
<CsScore>
i 1 0 2 .61 8.00
</CsScore>
</CsoundSynthesizer>
