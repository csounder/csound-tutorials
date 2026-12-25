<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-speech-comb-modern.csd: A Voice in a Pipe
// Unknown author. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

instr 7
  dur:i = p3
  amp:i = p4
  igain:i = p5
  loopt:i = p6
  env:k = linen:k(amp, 0.01, dur, 0.01)
  ain:a = diskin:a("hamlet.aif", 1.1)
  acomb:a = comb(ain * env, igain, loopt, 0)
  outall ain + acomb
endin
</CsInstruments>
<CsScore>
i 7 0 30 .5 10 .5
</CsScore>
</CsoundSynthesizer>
