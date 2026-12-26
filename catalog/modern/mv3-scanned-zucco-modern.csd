<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-scanned-zucco-modern.csd: Scanned Synthesizer for Cabbage
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 10, 1)
Tab2@global:i = ftgen(2, 0, 128, -7, 1, 128, .8)
Tab3@global:i = ftgen(3, 0, 16384, -23, "string-128")
Tab4@global:i = ftgen(4, 0, 128, -7, 0, 64, 6, 64, 0)
Tab5@global:i = ftgen(5, 0, 128, -7, 1, 128, .0001)
Tab6@global:i = ftgen(6, 0, 128, -7, .02, 128, 0)
Tab8@global:i = ftgen(8, 0, 128, -5, .001, 32, 64, 64, 96, 32)
Tab7@global:i = ftgen(7, 0, 128, -7, 0, 128, 128)

// Initialize the global variables.

// Author: Giorgio Zucco (2012)

instr 1

  // channel
  rate:k init 0.01   // Speed, 0.01 to 0.2
  semi1:k init -12   // Semitones, -12 to 12
  cut:k init 12000   // Cutoff, 60 to 22000
  reso:k init 0.2    // Resonance, 0.1 to 0.99
  spread:k init 0.5  // Spread, 0 to 1
  att:i = 0.5        // ADSR amplitude: Attack, 0.01 to 3
  dec:i = 0.5        // ADSR amplitude: Decay, 0 to 1
  sus:i = 0.8        // ADSR amplitude: Sustain, 0 to 1
  rel:i = 0.2        // ADSR amplitude: Release, 0.01 to 3
  lfoamp:k init 0    // LFO: Amplitude, 0 to 4
  lforate:k init 0   // LFO: Rate, 0.1 to 10
  lfoamp2:k init 0   // LFO filter: Amplitude, 0 to 1000
  lforate2:k init 0  // LFO filter: Rate, 0 to 10
  // midi
  midinn:i = p4
  amp:i = 1 * p5 / 127
  bend:k init 0      // pitch bend
  // lfo
  klfo:k = lfo:k(lfoamp, lforate, 2)
  freq:k = cpsmidinn(midinn + bend + int(semi1)) + klfo // controllo midi

  // scanned
  trig:k = changed(rate)
  if trig=1 then
  reinit play
  endif
play:

  // irate = i(krate)
  fnvel:i = 6
  fnmass:i = 2
  fnstif:i = 3
  fnctr:i = 4
  fndamp:i = 5
  mass:k = 2
  stif:k = 0.1
  centr:k = 0.1
  damp:k = -0.01
  left:i = 0.5
  right:i = 0.5
  pos:k = 0
  ky:k = 0
  ain:a = a(0)
  disp:i = 1
  id:i = 2

  scanu 1, 0.01 + i(rate), fnvel, fnmass, fnstif, fnctr, fndamp, mass, stif, centr, damp, left, right, pos, ky, ain, disp, id

  sig1:a = scans(amp, freq, 8, id)
  sig2:a = scans(amp, freq, 7, id)
  // filter
  lfofilter:k = lfo:k(lfoamp2, lforate2, 3)
  moog1:a = moogladder(sig1, cut + lfofilter, reso)
  moog2:a = moogladder(sig2, cut + lfofilter, reso)
  out1:a = balance(moog1, sig1)
  out2:a = balance(moog2, sig2)

  // master
  aL:a = clip(out1, 0, 0.9)
  aR:a = clip(out2, 0, 0.9)

  outL:a = ((aL * spread) + (aR * (1 - spread))) * 0.5
  outR:a = ((aL * (1 - spread)) + (aR * spread)) * 0.5

  kadsr:k = madsr:k(att, dec, sus, rel)

  outs outL * kadsr, outR * kadsr

endin
</CsInstruments>
<CsScore>
// Initial condition
// f1 0 128 7 0 64 1 64 0
// Masses
// Spring matrices
// Centering force
// Damping
// Initial velocity
// Trajectories

// f0 3600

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
