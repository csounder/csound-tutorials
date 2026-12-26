<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-buzz-synth-modern.csd: Buzz Synthesizer
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 10, 1)

// Initialize the global variables.

// Author: Giorgio Zucco (2012)

instr 1

  // channel
  detune:k init 0   // Detune, -1 to 1
  semi:k init -24   // Semitones, -24 to 12
  cut:k init 400    // Cutoff, 60 to 2000
  harm:k init 1     // Harmonic, 1 to 20
  spread:k init 0.5 // Spread, 0 to 1
  att:i = 0.5       // ADSR amplitude: Attack, 0.01 to 3
  dec:i = 0.5       // ADSR amplitude: Decay, 0 to 1
  sus:i = 0.8       // ADSR amplitude: Sustain, 0 to 1
  rel:i = 0.2       // ADSR amplitude: Release, 0.01 to 3
  lfoamp:k init 0   // LFO: Amplitude, 0 to 100
  lforate:k init 0  // LFO: Rate, 0 to 20
  lfoamp2:k init 0  // LFO filter: Amplitude, 0 to 1000
  lforate2:k init 0 // LFO filter: Rate, 0 to 10
  // midi
  midinn:i = p4
  amp:i = 1 * p5 / 127
  bend:k init 0     // pitch bend
  freq1:k = cpsmidinn(midinn + bend + int(semi))
  freq2:k = cpsmidinn(midinn + bend + int(semi) + detune)
  // lfo
  klfo:k = poscil:k(lfoamp, lforate, 1)
  sig1:a = buzz(amp, (freq1 + klfo), int(harm), 1)
  sig2:a = buzz(amp, (freq2 + klfo), int(harm), 1)
  // filter
  lfofilter:k = lfo:k(lfoamp2, lforate2, 3)
  out1:a = fofilter(sig1, cut + lfofilter, 0.007, 0.04)
  out2:a = fofilter(sig2, cut + lfofilter, 0.007, 0.04)
  out1x:a = balance(out1, sig1)
  out2x:a = balance(out2, sig2)

  // master
  aL:a = clip(out1x, 0, 0dbfs)
  aR:a = clip(out2x, 0, 0dbfs)

  outL:a = ((aL * spread) + (aR * (1 - spread))) * 0.5
  outR:a = ((aL * (1 - spread)) + (aR * spread)) * 0.5

  kadsr:k = mxadsr:k(att, dec, sus, rel)

  outs (outL * kadsr) * 0.71, (outR * kadsr) * 0.71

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
