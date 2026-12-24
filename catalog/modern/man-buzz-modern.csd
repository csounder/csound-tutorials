<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-buzz-modern.csd: Buzz
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1

  cps:k = 110
  ifn:i = 1

  knh:k = line:k(p4, p3, p5)
  sig:a = buzz(1, cps, knh, ifn)
  outs sig * 0.85, sig * 0.85
endin
</CsInstruments>
<CsScore>
// sine wave.

i 1 0 3 20 20
i 1 + 3 3  3
i 1 + 3 10 1
e
</CsScore>
</CsoundSynthesizer>
