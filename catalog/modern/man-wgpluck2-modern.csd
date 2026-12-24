<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-wgpluck2-modern.csd: Plucked String, Short Version
// Menno Knevel. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// by Menno Knevel 2021

instr 1

  plk:i = p4
  amp:k = 0.7
  cps:i = 220
  pick:k = 0.75
  refl:k = p5

  apluck:a = wgpluck2(plk, amp, cps, pick, refl)
  apluck = dcblock2(apluck)
  outs apluck, apluck

endin
</CsInstruments>
<CsScore>
//          pluck   reflection
i 1 0 1 0 0.9
i 1 + 1 < .
i 1 + 1 < .
i 1 + 1 1 .

i 1 5 5 .75 0.7
i 1 + 5 .05 0.7
e
</CsScore>
</CsoundSynthesizer>
