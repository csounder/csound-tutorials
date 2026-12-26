<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-scantable-synth-modern.csd: Scantable Synthesizer
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab50@global:i = ftgen(50, 0, 128, 7, 0, 30, 0, 2, 1, 2, 0, 30, 0, 30, 0, 2, -1, 2, 0, 30, 0)
Tab51@global:i = ftgen(51, 0, 128, 7, 0, 30, 0, 2, 1, 2, 0, 30, 0)
Tab52@global:i = ftgen(52, 0, 128, 10, 1, 0, 1, 0, 1)
Tab53@global:i = ftgen(53, 0, 128, 10, 1, .9, .8, .7, .6, .5, .4, .3, .2)
Tab54@global:i = ftgen(54, 0, 128, 10, 1, 0, 2, 1, 0, 0, 1, 0, 2, 1)
Tab55@global:i = ftgen(55, 0, 128, 10, 1, 1, 0, 1, 2, 1, 0, 1, 2, 1, 0)
Tab56@global:i = ftgen(56, 0, 128, 7, 0, 128, 0)
Tab57@global:i = ftgen(57, 0, 128, 7, 0, 64, 1, 64, 0)
Tab58@global:i = ftgen(58, 0, 128, 10, 1, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 1, 0, 1, 0, 1, 0, 1)
Tab59@global:i = ftgen(59, 0, 128, 7, 0, 32, 1, 32, 0, 32, 1, 32, 0)

// Initialize the global variables.

// Author: Giorgio Zucco (2012)

// scantable

gtemp@global:i = ftgen(2000, 0, 128, -7, 1, 128, 1)

gtemp = ftgen(3000, 0, 128, -7, 0, 64, 100, 64, 0)

gtemp = ftgen(4000, 0, 128, -7, 1, 128, 1)

gtemp = ftgen(5000, 0, 128, -7, 0, 128, 0)

gtemp = ftgen(29, 0, 4096, 10, 1)

instr 1

  // channel
  condfn:k init 50
  semi1:k init -12   // Semitones, -24 to 12
  detune:k init 0    // Detune, -2 to 2
  cut:k init 4500    // Cutoff, 60 to 22000
  reso:k = chnget:k("reso")
  spread:k init 0.5  // Spread, 0 to 1
  att:i = 0.5        // ADSR amplitude: Attack, 0.01 to 3
  dec:i = 0.5        // ADSR amplitude: Decay, 0 to 1
  sus:i = 0.8        // ADSR amplitude: Sustain, 0 to 1
  rel:i = 0.2        // ADSR amplitude: Release, 0.01 to 3
  lfoamp:k init 0    // LFO: Amplitude, 0 to 20
  lforate:k init 0   // LFO: Rate, 0.1 to 20
  lfoamp2:k init 0   // LFO filter: Amplitude, 0 to 2000
  lforate2:k init 0  // LFO filter: Rate, 0 to 20
  // midi
  midinn:i = p4
  amp:i = 1 * p5 / 127
  bend:k init 0      // pitch bend
  // lfo
  klfo:k = lfo:k(lfoamp, lforate, 2)
  freq1:k = cpsmidinn(midinn + bend + int(semi1)) + klfo // controllo midi
  freq2:k = cpsmidinn(midinn + bend + detune + int(semi1)) + klfo

  condfn init 50     // Initial, 50 to 59
  trig:k = changed(condfn)
  if trig=1 then
  reinit play
  endif
play:

  sig1:a = scantable(amp, freq1, i(condfn), 2000, 3000, 4000, 5000)
  sig2:a = scantable(amp, freq2, i(condfn), 2000, 3000, 4000, 5000)

  // filter
  lfofilter:k = lfo:k(lfoamp2, lforate2, 3)
  filt1:a = clfilt(sig1, cut + lfofilter, 0, 8)
  filt2:a = clfilt(sig2, cut + lfofilter, 0, 8)
  // master
  aL:a = clip(filt1, 0, 0dbfs)
  aR:a = clip(filt2, 0, 0dbfs)

  outL:a = ((aL * spread) + (aR * (1 - spread))) * 0.5
  outR:a = ((aL * (1 - spread)) + (aR * spread)) * 0.5

  kadsr:k = madsr:k(att, dec, sus, rel)

  outs (outL * kadsr) * 2.8, (outR * kadsr) * 2.8

endin
</CsInstruments>
<CsScore>
// Initial Condition/State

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
