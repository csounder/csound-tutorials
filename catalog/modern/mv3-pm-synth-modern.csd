<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-pm-synth-modern.csd: Phase Modulation Synthesizer
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// Initialize the global variables.

// Author: Giorgio Zucco (2012)

instr 1

  // channel
  modfreq:k init 1                 // Modulation, 0 to 10
  semi1:k init -12                 // Semitones, -24 to 12
  detune:k init 0                  // Detune, -2 to 2
  index:k init 0                   // Index, 0 to 2
  fback:k init 0                   // Feedback, 0 to 0.1
  spread:k init 0.5                // ADSR index modulation: Spread, 0 to 1
  att:i = 0.5                      // ADSR amplitude: Attack, 0.01 to 3
  dec:i = 0.5                      // ADSR amplitude: Decay, 0 to 1
  sus:i = 0.8                      // ADSR amplitude: Sustain, 0 to 1
  rel:i = 0.2                      // ADSR amplitude: Release, 0.01 to 3
  att2:i = 0.5                     // ADSR index modulation: Attack, 0.01 to 3
  dec2:i = 0.5                     // ADSR index modulation: Decay, 0 to 1
  sus2:i = 0.8                     // ADSR index modulation: Sustain, 0 to 1
  rel2:i = 0.2                     // ADSR index modulation: Release, 0.01 to 3
  lfoamp:k = chnget:k("lfoamp")
  lforate:k = chnget:k("lforate")
  lfoamp2:k = chnget:k("lfoamp2")  // lfo x filter
  lforate2:k = chnget:k("lforate2")
  // midi
  midinn:i = p4
  amp:i = 1 * p5 / 127
  bend:k init 0                    // pitch bend
  // lfo
  klfo:k = lfo:k(lfoamp, lforate, 2)
  freq1:k = cpsmidinn(midinn + bend + int(semi1)) + klfo // controllo midi
  freq2:k = cpsmidinn(midinn + bend + detune + int(semi1)) + klfo

  indexenv:k = mxadsr:k(att2, dec2, sus2, rel2)
  mod:a = poscil:a(index * indexenv, modfreq * freq1, 1) // oscillatore modulante
  phase1:a = phasor:a(freq1)       // generatore di frequenza per tablei
  phase2:a = phasor:a(freq2)       // generatore di frequenza per tablei
  carrier1:a init 0                // inizializzo il carrier per il feedback
  carrier2:a init 0
  carrier1 = tablei:a(phase1 + mod + (carrier1 * fback), 1, 1, 0, 1) // car+mod+feedbk
  carrier2 = tablei:a(phase2 + mod + (carrier2 * fback), 1, 1, 0, 1)

  // master
  aL:a = clip(carrier1, 0, 0dbfs)
  aR:a = clip(carrier2, 0, 0dbfs)

  outL:a = ((aL * spread) + (aR * (1 - spread))) * 0.5
  outR:a = ((aL * (1 - spread)) + (aR * spread)) * 0.5

  kadsr:k = mxadsr:k(att, dec, sus, rel)

  outs ((outL * amp) * kadsr) * 0.87, ((outR * amp) * kadsr) * 0.87

endin
</CsInstruments>
<CsScore>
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
