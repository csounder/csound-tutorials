<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-lpf18-modern.csd: Three Poles and Some Dirt
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// Initialize the global variables.

// Instrument #1.
instr 1
  // Generate a sine waveform.
  // Note that its amplitude (kamp) ranges from 0 to 1.
  amp:k init 1
  cps:k init 440
  knh:k init 3
  ifn:i = 1
  sine:a = buzz(amp, cps, knh, ifn)

  // Filter the sine waveform.
  // Vary the cutoff frequency (kfco) from 300 to 3,000 Hz.
  fco:k = line:k(300, p3, 3000)
  res:k init 0.8
  dist:k = p4
  vol:i = p5
  aout:a = lpf18(sine, fco, res, dist)

  outall aout * vol
endin
</CsInstruments>
<CsScore>
// Table #1, a sine wave.

// different distortion and volumes to compensate
i 1 0   4 0.2 .916
i 1 4.5 4 0.9 .824
e
</CsScore>
</CsoundSynthesizer>
