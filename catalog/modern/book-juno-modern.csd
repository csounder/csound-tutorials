<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-juno-modern.csd: Juno
// Michael Pocino. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab3@global:i = ftgen(3, 0, 1024, 7, -1, 1024, 1)
Tab4@global:i = ftgen(4, 0, 1024, 7, -1, 512, -1, 0, 1, 512, 1)

// my shot at a simulated analog synth, largely based on my Juno
// but with more quantitative editing of parameters (and more flexible
// ones in some cases).

// The envelope is sort of cheesy, and the resonance seems a little weird
// but other than that I think it's pretty cool.

// idetune really helped fatten it up, but I might want to slap some chorus
// on the end too. And idetune only works if you're using the sub oscillator.

instr 1

  lforate:i = 5.1   // LFO speed in Hz
  lfodelay:i = 0    // time before LFO starts, in seconds
  lfopitch:i = 0    // effect LFO has on pitch (from 0 to 1)
  sawlvl:i = 0.75   // level of sawtooth waveform
  sublvl:i = 0.5    // level of sub waveform
  detune:i = 0.005  // how much to detune sub from sawtooth
  noislvl:i = 0     // level of random noise generator
  hpffrq:i = 0      // cutoff of global high pass filter
  vcffrq:i = 600    // cutoff of global low pass filter
  res:i = 0         // resonance level (needs to be really low like 0.001)
  envflt:i = 100    // max change in LPF cutoff by envelope
  lfoflt:i = 50     // max change in LPF cutoff by LFO
  kbdflt:i = 0.1    // relative change in LPF cutoff to pitch
  attack:i = 0.2    // attack length compared to note duration
  decay:i = 0.1     // decay length compared to note duration
  sustain:i = 0.8   // sustain level (1 is full strength)
  irelease:i = 0.2  // release length compared to note duration
  steady:i = 1 - (attack + decay + irelease) // length of sustain level

  // the oscillators

  lfoenv:k = linseg:k(0, lfodelay / 2, 0, lfodelay / 2, 1, 1, 1)
  klfo:k = oscil:k(1, lforate, 1)
  saw:a = oscili:a(sawlvl, p5 * (1 + klfo * lfopitch), 3)
  sub:a = oscil:a(sublvl, p5 / 2 * (1 + detune) * (1 + klfo * lfopitch), 4)
  anoise:a = rand:a(noislvl)

  waves:a = saw + sub + anoise

  // the envelope

  env:k = linseg:k(0, p3 * attack, 1, p3 * decay, sustain, p3 * steady, sustain, p3 * irelease, 0)

  // the filters

  hpfed:a = atone(waves, hpffrq)

  lpfcut:k = vcffrq + p5 * kbdflt + envflt * env + lfoflt * klfo

  lpfed:a = tone(hpfed, lpfcut)
  resond:a = reson(hpfed * res, lpfcut, lpfcut / 10)

  flted:a = lpfed + resond

  aout:a = p4 * env * flted

  outall aout

endin
</CsInstruments>
<CsScore>
i 1 0 2 .244 440
i 1 3 6 .244 220
i 1 4 5 .244 330

e
</CsScore>
</CsoundSynthesizer>
