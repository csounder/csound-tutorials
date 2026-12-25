<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-snare-nyf-modern.csd: Snare from Two Drums and Noise
// René Nyffenegger. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 2
  cps0:i = 147
  amp:i = p4 * 0.7

  cps1:i = 2.0 * cps0

  cps:k = port(cps0, 0.007, cps1)
  cpsx:k = cps * 1.5

  fmd:k = port(0.0, 0.01, 0.7)
  env1:a = expon:a(1.0, 0.03, 0.5)
  kenv2:k = port(1.0, 0.008, 0.0)
  aenv2:a = interp(kenv2)
  env3:a = expon:a(1.0, 0.025, 0.5)

  a_:a = oscili:a(1.0, cps, 1)
  a1:a = oscili:a(1.0, cps * (1.0 + a_ * fmd), 1)
  a_ = oscili:a(1.0, cpsx, 1)
  a2:a = oscili:a(1.0, cpsx * (1.0 + a_ * fmd), 1)

  a3:a = unirand:a(2.0)
  a3 = a3 - 1.0
  a3 = butterbp(a3, 5000, 7500)
  a3 = a3 * aenv2

  sig:a = a1 + a2 * env3 + a3 * 1.0
  sig = sig * env1

  outs sig * amp, sig * amp
endin
</CsInstruments>
<CsScore>
i 2 0.5 1 .641
i 2 1.5 1 .641
i 2 2.5 1 .641
i 2 3.5 1 .641

i 2 + 1 .641
i 2 + 1 .641
i 2 + 1 .641
i 2 + 1 .641
i 2 + 1 .641
</CsScore>
</CsoundSynthesizer>
