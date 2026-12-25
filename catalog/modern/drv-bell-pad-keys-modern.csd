<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-bell-pad-keys-modern.csd: Bell Pad
// Jonathan Bailey. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)

// Initialize the global variables.

// global reverb var
grvb@global:a init 0

// two foscil bell sound++
instr 1
  // init midi params
  amp:i = 0.061 * p5 / 127
  cps:i = cpsmidinn(p4)
  ifn:i = 1

  // init my control values

  // control params for a midi env generator (madsr)
  atk:i = 1.05748     // controller 32, 0.1 to 2.0
  dec:i = 1.05748     // controller 33, 0.1 to 2.0
  sus:i = 0.503937    // controller 5, 0.0 to 1.0
  rel:i = 0.503937    // controller 6, 0.0 to 1.0

  ipan:i = 0.503937   // controller 71, 0.0 to 1.0
  panlfo:i = 5.03937  // controller 74, 0.0 to 10.0
  pitchlfo:i = 5.82677 // controller 52, 0.0 to 10.0
  verb:i = 0.582677   // controller 83, 0.0 to 1.0

  // lforate midic7
  // create a midi asdr envelope
  // syntax: kres madsr iatt, idec, islev, irel [, idel] [, ireltim]
  env:k = madsr:k(atk, dec, sus, rel)

  // add a little vibrato to my bell after a few seconds
  // kvibenv expon 0.001, 3, 1.0  (not really working but sounds cool, kind of like expon AM)
  // need to use a midi envelope here
  vib:k = oscil:k(1, pitchlfo, 1)

  // clangorous kind of bell sound
  // syntax: ares foscil xamp, kcps, xcar, xmod, kndx, ifn [, iphs]
  bell1:a = foscil(env * amp, cps + vib, 1, 2.15, 2, ifn)
  bell2:a = foscil(env * amp, cps, 1, 3.25, 2, ifn)

  // pan control 0.0 is hard left, 1.0 is hard right
  sig:a = bell1 + bell2
  outs sig * (1 - ipan), sig * ipan
  grvb = grvb + (sig * verb)

endin

// stealing dr b's reverb
instr 199
  dur:i = p3
  rvbtim:i = p4
  hiatn:i = p5
  rvb:a = nreverb(grvb, rvbtim, hiatn)
  outs rvb, rvb
  grvb = 0
endin
</CsInstruments>
<CsScore>
i 199 0 14 1.3 .1  // turn on my reverb for that hour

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
