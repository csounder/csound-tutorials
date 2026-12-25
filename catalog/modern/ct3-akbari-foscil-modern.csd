<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-akbari-foscil-modern.csd: FM with Three Knobs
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
  velo:i = 10 + p5 * (127 - (10)) / 127
  // init
  amp:i = 0.488 * p5 / 127
  cps:k = cpsmidinn(p4)
  km:k init 1.07087    // controller 12, 1 to 10
  kc:k init 1.77953    // controller 13, 1 to 100
  ndx:k init 1.29921   // controller 14, 1 to 20
  env:k = madsr:k(0.1, 1, 0.000001, 0.2)
  klf:k init 0.299213  // controller 15, 0 to 19
  // synth
  a1:a = foscil(amp, cps, int(km), int(kc), ndx, 1)
  khp:k = velo * 80
  lp1:a = tone(a1, khp)
  lp2:a = tone(lp1, khp)
  lp3:a = tone(lp2, khp)
  lp4:a = tone(lp3, khp)
  lp5:a = tone(lp4, khp)
  lp6:a = tone(lp5, khp)
  klfo:k = oscil:k(0.5, klf, 1)
  kpan:k = klfo + 0.5
  outs (lp6 * env) * kpan, (lp6 * env) * (1 - kpan)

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
