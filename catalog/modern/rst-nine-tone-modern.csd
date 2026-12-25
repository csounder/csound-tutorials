<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-nine-tone-modern.csd: Nine Tones to the Octave
// Kseniia Vasileva. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gEqTmp9@global:i = ftgen(1, 0, 64, -2, 9, 2, 450, 69, 1.00, 1.08, 1.166, 1.259, 1.360, 1.469, 1.587, 1.714, 1.851, 2.000)

instr 1
  seed 0

  cps:i = cpstuni(p4, 1)

  kf2:k init 3179.92    // controller 9, 50 to 8000
  oct:k init 3.75591    // controller 10, 1 to 8
  klfo:k init 0         // controller 11, 0 to 10

  kf:k init 50          // controller 12, 50 to 8000
  res:k init 0.19685    // controller 13, 0 to .5

  att:i = 0.793465      // controller 14, .01 to 2
  rel:i = 0.793465      // controller 15, .01 to 2
  amp:k init 0.0551181  // controller 16, 0 to .1

  gate:k = madsr:k(att, 0.6, 0.8, rel)

  krand:k = randh:k(0.3, klfo)
  vib:k = lfo:k(0.05, 2)

  in1:a = vco2(gate + (vib * 1), cps + 1)
  in2:a = poscil:a(gate, cps)
  in3:a = vco2(gate + vib, cps * oct, 2, krand) // PW osc

  // kf linseg 600, 2, 1000
  // kf  expseg 500, 5, 1800, 5, 1000

  filtlfo:k = lfo:k(200, 1, 5)
  filtlfo2:k = lfo:k(300, 0.5)
  sig1:a = moogladder2(in1, gate + kf + filtlfo + 200, res)
  sig3:a = moogladder2(in3, gate + kf2 + filtlfo2 + 300, 0.1)

  ain:a = (sig1 + sig3 + in2) * amp

  outs ain * 2.5, ain * 2.5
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
