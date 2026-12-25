<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-wavefolder-modern.csd: Fold a Sine
// Bill Alves. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 10
  // wavefolding instrument
  // p4=amp, p5=pch, p6='amount' of folding
  // folding increases in triangular envelope over life of note
  freq:i = cpspch(p5)
  amp:i = p4
  menv:k = linseg:k(1, p3 / 2, 1 / p6, p3 / 2, 1)
  aenv:k = linseg:k(0, 0.1, amp, p3 - 0.2, amp, 0.1, 0)
  sig:a = oscil:a(1, freq)
  aout:a = mirror:a(sig, -1 * menv, menv)
  outall aout * aenv / menv
endin
</CsInstruments>
<CsScore>
i 10 0 10 0.5 8.00 10
</CsScore>
</CsoundSynthesizer>
