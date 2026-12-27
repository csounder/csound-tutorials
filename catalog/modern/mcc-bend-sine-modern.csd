<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-bend-sine-modern.csd: The Pitch Wheel
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 129, 10, 1)  // SINE WAVE

instr 1                                                   // simple sine tone synthesizer with pitch bend
  oct:i = octmidinn(p4)
  amp:i = 0.2 * p5 / 127

  // pitch bend information is read
  SemitoneBendRange:k init 12                             // BendRange, 1 to 24
  imin:i = 0                                              // equilibrium position
  imax:i = i(SemitoneBendRange) * 0.0833333               // MAX PITCH DISPLACEMENT (IN oct FORMAT)
  bend:k = linseg:k(0, 1, 0, 1, imax, 1, 0, 1, -imax, 1, 0) // the wheel goes up, then down. With a MIDI keyboard: kbend pchbend imin, imax

  // initial_level | attack_time | attack_level | decay_time | sustain_level |  release_time | release_level
  env:a = linsegr:a(0, (0.01), 1, (0.1), 0.5, (0.2), 0)

  // output opcode amplitude |     frequency      | function_table
  sig:a = oscili:a(amp * env, cpsoct(oct + bend), 1)
  outs sig * 2.2, sig * 2.2                               // send audio output of oscillator to the speakers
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
