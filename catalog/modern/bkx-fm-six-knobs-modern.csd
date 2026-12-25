<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-fm-six-knobs-modern.csd: FM with Six Knobs
// Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

// turn default MIDI routing off

// route note events on channel 1 to instr 1

// Define MIDI controllers

// Initialize MIDI controllers

instr 1

  cps:i = cpsmidinn(p4)
  amp:i = 1 * p5 / 127

  kgain:k init 0.5      // controller 21, 0 to 1
  carRatio:k init 5.5   // controller 22, 1 to 10
  modRatio:k init 5.25  // controller 23, .5 to 10
  modIndex:k = 15.5     // controller 24, 1 to 30
  modIndex = port(modIndex, 0.01) // smoothing the controller
  atk:i = 0.2505        // controller 25, .001 to .5
  rel:i = 1.0005        // controller 26, .001 to 2

  sig:a = foscil(amp, cps, carRatio, modRatio, modIndex, 1)

  mgate:k = mxadsr:k(atk, 0.001, 0.7, rel)

  outs (sig * mgate * kgain) * 0.79, (sig * mgate * kgain) * 0.79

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
