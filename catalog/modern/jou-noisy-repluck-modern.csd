<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-noisy-repluck-modern.csd: Android String
// Brian Redfern. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // sine wave.

instr 1

  plk:i = 0.75
  amp:k = 0.8
  cps:i = p6 + rnd(100)
  refl:k = p4 + rnd(0.5)
  pick:k = p5 + rnd(0.9)

  xcite:a = oscil:a(1, 1, 1)
  sig:a = repluck(plk, amp, cps, pick, refl, xcite)
  sig = dcblock2(sig)  // get rid of DC offset
  outs sig, sig

endin
</CsInstruments>
<CsScore>
t 0 110
i 1 0 1    0.95 0.75 441  // sounds heavier (=p5)
i 1 + 1    <    821
i 1 + 1    <    661
i 1 + 1    <    567
i 1 + 0.25 0.6  991
s
e
</CsScore>
</CsoundSynthesizer>
