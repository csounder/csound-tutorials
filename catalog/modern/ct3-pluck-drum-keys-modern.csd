<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-pluck-drum-keys-modern.csd: Three Plucks and Noise
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 256, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 8, 0.00, 273, 0.620, 702, 0.860, 1508, 0.870, 676, 0.620, 351, -0.010, 286, -0.760, 300, 0.00)
Tab3@global:i = ftgen(3, 0, 128, 5, 1, 128, 8)  // for veloc to non-linear amp

instr 1

  iamp:i = 0.0415 * p5 / 127                  // convert velocity to amp, remap to table
  irand:i = 0.5 * p5 / 127                    // fluctuation
  frnd:i = cpsmidinn(p4)                      // convert MIDI note number to Hz
  frnd1:i = frnd + irand
  frnd2:i = frnd1 * 2
  frnd3:i = frnd1 * 3

  cps:i = 261.6                               // constant pitch
  band:i = frnd1 / 10
  kamp:k = linenr:k(iamp, 0.001, 0.5, 0.001)  // gate

  sig:a = pluck(kamp, cps, cps, 2, 3, 0.5)    // method 3, drum

  flt1:a = reson(sig, frnd2, band)
  flt2:a = reson(flt1, frnd2, band * 1.2)
  flt3:a = reson(flt2, frnd3, band * 2.1)
  bal:a = balance(flt3, sig)
  outall bal

endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
