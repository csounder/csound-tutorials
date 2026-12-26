<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-supersaw-synth-modern.csd: Hypersaw Synthesizer
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// Initialize the global variables.

// Author: Giorgio Zucco (2012)

// UDO Hipersaw
opcode Hipersaw2(amp:k, cps:k, detune:k, func:i):a

  rnd1:k = poscil:k(detune, 0.1, func)
  rnd2:k = poscil:k(detune, 0.2, func)
  rnd3:k = poscil:k(detune, 0.3, func)
  rnd4:k = poscil:k(detune, 0.4, func)
  rnd5:k = poscil:k(detune, 0.5, func)
  rnd6:k = poscil:k(detune, 0.6, func)
  rnd7:k = poscil:k(detune, 0.7, func)
  rnd8:k = poscil:k(detune, 0.8, func)

  a1:a = vco2(amp, cps, 0)
  a2:a = vco2(amp, cps + detune, 0)
  a3:a = vco2(amp, cps + (detune + rnd1) * 0.1, 0)
  a4:a = vco2(amp, cps + (detune + rnd2) * 0.1, 0)
  a5:a = vco2(amp, cps + (detune + rnd3) * 0.1, 0)
  a6:a = vco2(amp, cps + (detune + rnd4) * 0.1, 0)
  a7:a = vco2(amp, cps + (detune + rnd5) * 0.1, 0)
  a8:a = vco2(amp, cps + (detune + rnd6) * 0.1, 0)
  a9:a = vco2(amp, cps + (detune + rnd7) * 0.1, 0)
  a10:a = vco2(amp, cps + (detune + rnd8) * 0.1, 0)

  asum:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)

  xout asum * 0.3    // write output

endop

instr 1

  // channel
  drive:k init 0.5   // Detune, 0 to 1
  semi1:k init -12   // Semitones, -24 to 12
  cut:k init 12000   // Cutoff, 60 to 22000
  reso:k init 0.2    // Resonance, 0.1 to 0.99
  spread:k init 0.5  // Spread, 0 to 1
  att:i = 0.5        // ADSR amplitude: Attack, 0.01 to 3
  dec:i = 0.5        // ADSR amplitude: Decay, 0 to 1
  sus:i = 0.8        // ADSR amplitude: Sustain, 0 to 1
  rel:i = 0.2        // ADSR amplitude: Release, 0.01 to 3
  lfoamp:k init 0    // LFO: Amplitude, 0 to 100
  lforate:k init 0   // LFO: Rate, 0 to 20
  lfoamp2:k init 0   // LFO filter: Amplitude, 0 to 1000
  lforate2:k init 0  // LFO filter: Rate, 0 to 10
  // midi
  midinn:i = p4
  amp:i = 1 * p5 / 127
  bend:k init 0      // pitch bend
  freq:k = cpsmidinn(midinn + bend + int(semi1)) // controllo midi

  // lfo
  klfo:k = poscil:k(lfoamp, lforate, 1)
  // hipersaw waveform
  sig1:a = Hipersaw2(amp, (freq + klfo), drive * 8, 1)
  sig2:a = Hipersaw2(amp, (freq + klfo), (1 - drive * 8), 1)

  // filter
  lfofilter:k = lfo:k(lfoamp2, lforate2, 3)
  out1:a = moogladder(sig1, cut + lfofilter, reso)
  out2:a = moogladder(sig2, cut + lfofilter, reso)
  // aout1 balance amoog1,asig1
  // aout2 balance amoog2,asig2

  // master
  aL:a = clip(out1, 0, 0.9)
  aR:a = clip(out2, 0, 0.9)

  outL:a = ((aL * spread) + (aR * (1 - spread))) * 0.5
  outR:a = ((aL * (1 - spread)) + (aR * spread)) * 0.5

  kadsr:k = mxadsr:k(att, dec, sus, rel)

  outs outL * kadsr, outR * kadsr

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
