<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-live-flute-modern.csd: A Flute for the Keyboard
// Brian Redfern. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// Initialize the global variables.

// Instrument #1.
instr 1
  koct:i = 8                          // 4 octave range
  fratio:k init 1 + (koct - (1)) * 0  // controller 1, 1 to ikoct
  ifn:i = 1
  i1:i = cpsmidinn(p4)
  vel:i = p5
  amp:k = vel * 0.00565
  freq:k = i1 * fratio
  jet:k = rnd(0.5)
  att:i = 0.1
  detk:i = 0.1
  ngain:k = rnd(0.05)
  vibf:k = fratio
  vamp:k = 0.05

  env:k = linsegr:k(0, 0.001, vel / 128, 3, 0)
  a1:a = wgflute(amp, freq, jet, att, detk, ngain, vibf, vamp, ifn)

  outs a1 * env, a1 * env
endin
</CsInstruments>
<CsScore>
// Table #1, a sine wave.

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
