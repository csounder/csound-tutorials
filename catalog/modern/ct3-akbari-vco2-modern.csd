<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-akbari-vco2-modern.csd: Pulse Width on the Keyboard
// David Akbari. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 16384, 10, 1, .5, .333333, .25, .2, .166667, .142857, .125, .111111, .1, .090909, .083333, .076923)  // Saw
Tab3@global:i = ftgen(3, 0, 16384, 10, 1, 0, .333333, 0, .2, 0, .142857, 0, .111111, 0, .090909, 0, .076923)  // Square
Tab4@global:i = ftgen(4, 0, 16384, 11, 1)  // Cosine

instr 1

  // init

  amp:k init 0.0031     // controller 7, 0 to 127
  cps:k = cpsmidinn(p4)
  env:k = mxadsr:k(0.1, 0.2, 0.8, 0.4)
  kpw:k init 0.0107717  // controller 1, .01 to .99
  klf:k init 0.299213   // controller 12, 0 to 19
  klfo:k = oscil:k(0.5, klf, 1)

  // synth
  sig:a = vco2(amp * 80, cps, 2, kpw)
  klfo = klfo + 0.5
  outs (sig * env) * klfo, (sig * env) * (1 - klfo)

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
