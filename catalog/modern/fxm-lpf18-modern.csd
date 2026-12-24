<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-lpf18-modern.csd: A Filter with Distortion Inside
// Kevin Conder. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// lpf18.orc

// Instrument #1.
instr 1
  // Note that its amplitude (kamp) ranges from 0 to 1.
  amp:k init 1
  cps:k init 440
  knh:k init 3
  ifn:i = 1
  abuzz:a = buzz(amp, cps, knh, ifn)

  // Vary the cutoff frequency (kfco) from 300 to 3,000 Hz.
  fco:k = line:k(300, p3, 3000)
  res:k init 0.8
  dist:k init 0.3
  aout:a = lpf18(abuzz, fco, res, dist)

  outall aout * 0.916
endin

// lpf18.orc
</CsInstruments>
<CsScore>
// lpf18.sco
// Written by Kevin Conder, with help from Iain Duncan
// Table #1, a sine wave.

// Play Instrument #1 for four seconds.
i 1 0 4
e
// lpf18.sco
</CsScore>
</CsoundSynthesizer>
