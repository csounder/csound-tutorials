<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-phrase-1-modern.csd: Phrase Loops 1: a Phrase in the Score
// Jim Aiken. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(0, 0, 4096, 10, 1)

// a sine wave with a plucked envelope:
instr 1

  dur:i = p3
  iamp:i = p4
  frq:i = cps2pch(p5, 12)

  kamp:k = line:k(iamp, dur, 0)
  sig:a = oscili:a(kamp, frq, gSine)

  outs sig * 3.4, sig * 3.4
endin
</CsInstruments>
<CsScore>
t 0 120

i 1 0 1 0.25 9.00
i 1 +
i 1 + . .    9.04
i 1 +
i 1 + . .    9.07
i 1 +
i 1 + 2 .    9.04
s
</CsScore>
</CsoundSynthesizer>
