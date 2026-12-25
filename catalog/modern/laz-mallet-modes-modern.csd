<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-mallet-modes-modern.csd: A Mallet Hits an Object
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode hit(hard:i, frq1:i, iq1:i, frq2:i, iq2:i):a
  shock:a = mpulse(3, 0)  // initial impulse
  // modes of beater-object interaction
  exc1:a = mode(shock, frq1, iq1)
  exc2:a = mode(shock, frq2, iq2)
  exc:a = hard * (exc1 + exc2) / 2
  // "Contact" condition : when aexc reaches 0,
  // the excitator looses contact with the
  // resonator, and stops influencing it
  exc = limit:a(exc, 0, 3 * hard)
  xout exc
endop

opcode ring(exc:a, frq1:i, iq1:i, frq2:i, iq2:i):a
  res1:a = mode(exc, frq1, iq1)
  res2:a = mode(exc, frq2, iq2)
  res:a = (res1 + res2) / 2
  xout exc + res
endop

instr 1
  strike:a = hit(p4, 80, 8, 180, 3)
  aout:a = ring(strike, p5, 60, p5 * p6, 53)
  outall aout * 0.5
endin
</CsInstruments>
<CsScore>
i 1 0.00 2 .1 440 1.432
i 1 0.35 2 .1 330 1.432
i 1 0.70 2 .1 550 1.432
i 1 1.05 2 .1 440 1.432
i 1 1.40 2 .1 660 2.76
i 1 1.75 2 .1 495 2.76
i 1 2.10 2 .1 440 2.76
i 1 2.45 2 .1 330 2.76
i 1 2.80 2 .1 220 5.4
i 1 3.15 2 .1 330 5.4
i 1 3.50 2 .1 440 5.4
i 1 3.85 2 .1 220 5.4
e
</CsScore>
</CsoundSynthesizer>
