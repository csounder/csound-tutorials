<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-midi-cron-modern.csd: Pluck with Five Kinds of Decay
// David Akbari. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 16384, 10, 1, .5, .333333, .25, .2, .166667, .142857, .125, .111111, .1, .090909, .083333, .076923)  // Saw
Tab3@global:i = ftgen(3, 0, 16384, 10, 1, 0, .333333, 0, .2, 0, .142857, 0, .111111, 0, .090909, 0, .076923)  // Square
Tab4@global:i = ftgen(4, 0, 16384, 11, 1)  // Cosine
Tab5@global:i = ftgen(5, 0, 16384, 21, 6, 1)  // Noise
Tab6@global:i = ftgen(6, 0, 8, -2, 4.02, 5.11, 5.02, 5.04, 5.04, 5.11, 6.04, 5.04)
Tab7@global:i = ftgen(7, 0, 16384, 20, 2, 1)
Tab8@global:i = ftgen(8, 0, 16384, 10, 1, .5, .333333, .25, .2)
Tab9@global:i = ftgen(9, 0, 16384, 10, 1, 0, 0.25, 0.0625, 0, 0.125, 0, 0.03125)  // gnarly bass

instr 1         // bass
  // init
  iamp:i = 10000 * p5 / 127
  kamp:k = 1
  kcps:k = cpsmidinn(p4)
  icps:i = cpsmidinn(p4)
  ifn:i = 0
  kmeth:k init 4.8 // controller 7, 0 to 6
  imeth:i = 1
  // synth
  sig:a = pluck(kamp * iamp, kcps, icps, ifn, imeth)
  outs sig / 234057, sig / 234057
endin

instr 2         // hat
  // init
  amp:i = p5
  frq:i = cpsmidinn(p4)
  drum:i = 1.5  // controller 10, 1 to 2
  ipan:i = 0.5
  if (drum == 1) kgoto closed
  if (drum == 2) kgoto open
  // synth
closed:
  ampenv:k = expseg:k(p4 + 5000, 0.2, 0.01)
  kgoto contin
open:
  ampenv = linseg:k(p4 + 5000, 0.2, 0.01)
  kgoto contin
contin:
  kpan:k = oscil:k(0.5, frq / 12, 1)
  hhat:a = oscil:a(((ampenv + amp) / 2), frq, 5)
  filt2:a = atone(hhat, 8000)
  filt1:a = atone(filt2, 8000)
  kpan = kpan + 0.5
  outs (filt1 + kpan) / 234057, (filt1 + (1 - kpan)) / 234057
endin

instr 3         // snare
  // init
  amp:i = 10000 * p5 / 127
  frq:i = cpsmidinn(p4)
  atk:i = 0.1
  // synth
  ampenv:k = expseg:k(atk, 0.5, 0.001)
  snare:a = oscil:a(ampenv, frq, 5)
  klfo:k = oscil:k(0.5, 0.25, 1)
  klfo = klfo + 0.5
  outs (snare * klfo) / 234057, (snare * (1 - klfo)) / 234057
endin

instr 4         // kick
  // init
  ndx:i = 10000 * p5 / 127
  vel:i = p5
  // synth
  penv:k = expon:k(60, 1, 40)
  ampenv:k = expseg:k(0.001, 0.01, vel, 1, 0.001)
  kick:a = foscil(ampenv, penv, 1, 4, ndx, 1)
  lpf:a = butterlp(kick, 80)
  outs lpf / 234057, lpf / 234057
endin

instr 5         // chord
  // init
  amp:i = 10000 * p5 / 127
  frq:i = cpsmidinn(p4)
  ipan:i = 0.5
  lforate:i = 0.2
  // synth
  kpan:k = oscil:k(0.5, lforate, 1)
  vib:k = oscil:k(0.2, lforate, 1)
  env:k = linen:k(amp, 0.25, 0.75, 0.25)
  chord:a = oscil:a(env, frq, 8)
  chord2:a = oscil:a(env, frq + cpspch(vib), 8)
  chord3:a = oscil:a(env, frq + cpspch(-1 * vib), 8)
  mix:a = chord + chord2 + chord3
  filt:a = butterlp(mix, 1200)
  filt2:a = butterhp(filt, 250)
  kpan = kpan + 0.5
  outs (filt2 * kpan) / 234057, (filt2 * (1 - kpan)) / 234057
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

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 17.6 0.66 48 100
i 3 18.2 0.66 55 80
i 3 18.8 0.66 60 90
i 3 19.4 0.66 63 85
i 3 20   0.66 67 95
i 3 20.6 0.66 72 110
i 3 21.2 0.66 70 90
i 3 21.8 1.32 67 80
i 3 23   3    48 85
i 3 23   3    60 85
i 3 23   3    63 85
i 3 23   3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 5 26.4 0.66 48 100
i 5 27   0.66 55 80
i 5 27.6 0.66 60 90
i 5 28.2 0.66 63 85
i 5 28.8 0.66 67 95
i 5 29.4 0.66 72 110
i 5 30   0.66 70 90
i 5 30.6 1.32 67 80
i 5 31.8 3    48 85
i 5 31.8 3    60 85
i 5 31.8 3    63 85
i 5 31.8 3    67 85
</CsScore>
</CsoundSynthesizer>
