<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-noise-loop-modern.csd: Tuned Noise in a Loop
// René Nyffenegger. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  freq:i = cpspch(p5)
  ampl:i = p4

  env:k = expseg:k(0.0001, 0.01, ampl, p3 - 0.01, 0.0001)
  arand:a = rand:a(env)
  sig:a = reson(arand, freq, freq / 25, 1)
  sigb:a = balance(sig, arand)
  outall sigb / 32768
endin
</CsInstruments>
<CsScore>
i 1 0 4 9000 9.00
i 1 1 4 9000 9.02
i 1 2 4 9000 9.04
i 1 3 4 9000 9.05
</CsScore>
</CsoundSynthesizer>
