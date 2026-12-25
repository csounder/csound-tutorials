<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-fm-random-pan-modern.csd: FM that Jumps from Side to Side
// Shradha Ganesh and Richard Boulanger. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

grvb@global:a init 0

// turn default MIDI routing off

// route note events on channel 1 to instr 1

// Define MIDI controllers

instr 1

  cps:i = cpsmidinn(p4)
  amp:i = 1 * p5 / 127

  ipan:i = rnd(1)

  kgain:k init 0.5      // controller 21, 0 to 1

  carRatio:k init 5.5   // controller 22, 1 to 10
  modRatio:k init 5.5   // controller 23, 1 to 10

  modIndex:k init 15.5  // controller 24, 1 to 30
  modIndex = port(modIndex, 0.01) // smoothing the controller

  atk:i = 0.505         // controller 25, .01 to 1
  lfodepth:k init 4     // controller 26, 1 to 7

  lforate:k init 5.05   // controller 27, .1 to 10

  rev:k init 0.25       // controller 28, 0 to .5

  klfo:k = lfo:k(5, lforate, 1)

  mgate:k = linsegr:k(0, atk, 1, 1, 0)
  sig:a = foscil(amp * mgate * kgain, cps, int(carRatio), int(modRatio), modIndex + klfo, 1)

  outs (sig * ipan) * 0.34, (sig * (1 - ipan)) * 0.34

  grvb = grvb + (sig * rev)

endin

instr 2

  rev:a = nreverb(grvb, 2.1, 0.1)
  outs rev * 0.34, rev * 0.34
  grvb = 0

endin
</CsInstruments>
<CsScore>
i 2 0 14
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
</CsScore>
</CsoundSynthesizer>
