<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-distort-modern.csd: Plucked Strings Through an Amplifier
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// distort1.orc
// Initialize the global variables.

gdist@global:a init 0

instr 1
  amp:i = p4
  fqc:i = cpspch(p5)
  sig:a = pluck(amp, fqc, fqc, 0, 1)
  gdist = gdist + sig
endin

instr 50
  pre:k init p4
  post:k init p5
  shap1:k init p6
  shap2:k init p7
  aout:a = distort1(gdist, pre, post, shap1, shap2)

  outs aout / 32768, aout / 32768

  gdist = 0
endin

// distort1.orc
</CsInstruments>
<CsScore>
// distort1.sco
//  Sta Dur Amp   Pitch
i 1 0.0 3.0 10000 6.00
i 1 0.5 2.5 10000 7.00
i 1 1.0 2.0 10000 7.07
i 1 1.5 1.5 10000 8.00

//   Sta Dur PreGain PostGain Shape1 Shape2
i 50 0   3   2       1        0      0
e
// distort1.sco
</CsScore>
</CsoundSynthesizer>
