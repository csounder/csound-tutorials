<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-repluck-modern.csd: A String Shaken by a Sound
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // sine wave.

instr 1

  plk:i = 0.75
  amp:k = 0.8
  cps:i = 110
  refl:k = p4
  pick:k = p5

  xcite:a = oscil:a(1, 1, 1)
  sig:a = repluck(plk, amp, cps, pick, refl, xcite)
  sig = dcblock2(sig)  // get rid of DC offset
  outs sig, sig

endin
</CsInstruments>
<CsScore>
s
i 1 0 1  0.95 0.75  // sounds heavier (=p5)
i 1 + 1  <
i 1 + 1  <
i 1 + 1  <
i 1 + 10 0.6

s
i 1 0 1  0.95 0.15  // sounds softer (=p5)
i 1 + 1  <
i 1 + 1  <
i 1 + 1  <
i 1 + 10 0.6
e
</CsScore>
</CsoundSynthesizer>
