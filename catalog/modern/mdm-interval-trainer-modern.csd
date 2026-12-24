<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-interval-trainer-modern.csd: Interval Trainer
// Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr intervalTester
  cps:k = p4
  k1:k = linen:k(1, 0.2, p3, 0.3)
  a1:a = oscili:a(0.854, p4, 1)
  outall a1 * k1
endin
</CsInstruments>
<CsScore>
i "intervalTester" 2 2 261.625565
i "intervalTester" 4 2 493.883301
</CsScore>
</CsoundSynthesizer>
