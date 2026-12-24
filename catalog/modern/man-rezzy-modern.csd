<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-rezzy-modern.csd: Rezzy
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  saw:a = vco2(0.3, 110)         // sawtooth
  kcf:k = line:k(1760, p3, 220)  // vary cut-off frequency from 220 to 1280 Hz
  kres:k = p4                    // vary resonance too
  ares:a = rezzy(saw, kcf, kres)
  sig:a = balance(ares, saw)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
i 1 0 4 10
i 1 + 4 30
i 1 + 4 120  // lots of resonance
e
</CsScore>
</CsoundSynthesizer>
