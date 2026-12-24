<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04a01-modern.csd: Eight Partials, in Tune and Out
// Andrés Cabrera. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by AndrÃÂ©s Cabrera

gSine@global:i = ftgen(0, 0, 2^10, 10, 1)

instr 1                    // harmonic additive synthesis
  // receive general pitch and volume from the score
  basefrq:i = cpspch(p4)   // convert pitch values to frequency
  baseamp:i = ampdbfs(p5)  // convert dB to amplitude
  // create 8 harmonic partials
  Osc1:a = poscil:a(baseamp, basefrq, gSine)
  Osc2:a = poscil:a(baseamp / 2, basefrq * 2, gSine)
  Osc3:a = poscil:a(baseamp / 3, basefrq * 3, gSine)
  Osc4:a = poscil:a(baseamp / 4, basefrq * 4, gSine)
  Osc5:a = poscil:a(baseamp / 5, basefrq * 5, gSine)
  Osc6:a = poscil:a(baseamp / 6, basefrq * 6, gSine)
  Osc7:a = poscil:a(baseamp / 7, basefrq * 7, gSine)
  Osc8:a = poscil:a(baseamp / 8, basefrq * 8, gSine)
  // apply simple envelope
  env:k = linen:k(1, p3 / 4, p3, p3 / 4)
  // add partials and write to output
  aOut:a = Osc1 + Osc2 + Osc3 + Osc4 + Osc5 + Osc6 + Osc7 + Osc8
  outs (aOut * env) * 0.62, (aOut * env) * 0.62
endin

instr 2                    // inharmonic additive synthesis
  basefrq:i = cpspch(p4)
  baseamp:i = ampdbfs(p5)
  // create 8 inharmonic partials
  Osc1:a = poscil:a(baseamp, basefrq, gSine)
  Osc2:a = poscil:a(baseamp / 2, basefrq * 1.02, gSine)
  Osc3:a = poscil:a(baseamp / 3, basefrq * 1.1, gSine)
  Osc4:a = poscil:a(baseamp / 4, basefrq * 1.23, gSine)
  Osc5:a = poscil:a(baseamp / 5, basefrq * 1.26, gSine)
  Osc6:a = poscil:a(baseamp / 6, basefrq * 1.31, gSine)
  Osc7:a = poscil:a(baseamp / 7, basefrq * 1.39, gSine)
  Osc8:a = poscil:a(baseamp / 8, basefrq * 1.41, gSine)
  env:k = linen:k(1, p3 / 4, p3, p3 / 4)
  aOut:a = Osc1 + Osc2 + Osc3 + Osc4 + Osc5 + Osc6 + Osc7 + Osc8
  outs (aOut * env) * 0.62, (aOut * env) * 0.62
endin
</CsInstruments>
<CsScore>
//           pch       amp
i 1 0 5  8.00 -10
i 1 3 5  9.00 -14
i 1 5 8  9.02 -12
i 1 6 9  7.01 -12
i 1 7 10 6.00 -10
s
i 2 0 5  8.00 -10
i 2 3 5  9.00 -14
i 2 5 8  9.02 -12
i 2 6 9  7.01 -12
i 2 7 10 6.00 -10
</CsScore>
</CsoundSynthesizer>
