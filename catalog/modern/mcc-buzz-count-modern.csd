<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-buzz-count-modern.csd: Buzz: Choose the Number of Harmonics
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsine@global:i = ftgen(0, 0, 4096, 10, 1)      // function table that stores a single cycle of a sine wave
gExp1@global:i = ftgen(0, 0, 129, -25, 0, 1.0, 128, 5000.0) // table for exp slider

instr 10                                       // gui
  gamp@global:k init 0.492                     // Amplitude, 0 to 1
  freq:k init 0.568                            // Oscillator frequency, 0 to 1
  gfreq@global:k = tablei:k(freq, gExp1, 1)

  gharm@global:k init 1                        // No of harmonics, 1 to 80
endin

instr 1                                        // MIDI input instrument
  cps:i = cpsmidinn(p4)                        // read cycles per second value from MIDI input
  iamp:i = 1 * p5 / 127                        // read in a note velocity value from the MIDI input
  kamp:k = iamp * gamp

  // pitch bend
  SemitoneBendRange:i = 2                      // pitch bend range in semitones
  imin:i = 0                                   // equilibrium position
  imax:i = SemitoneBendRange * 0.0833333       // MAX PITCH DISPLACEMENT (IN oct FORMAT)
  bend:k init 0                                // PITCH BEND VARIABLE (IN oct FORMAT)
  oct:k = octcps(cps)
  freq:k = cpsoct(oct + bend)

  // output opcode amplitude | frequency | no.of harmonics | function_table
  sig:a = buzz(kamp, freq, int(gharm), gsine)
  env:a = linsegr:a(0, 0.01, 1, 0.01, 0)       // anti-click envelope
  outs (sig * env) * 0.48, (sig * env) * 0.48  // send audio output to the speakers
endin

instr 2                                        // buzz instrument
  // output opcode amplitude | frequency | no.of harmonics | function_table
  sig:a = buzz(gamp, gfreq, int(gharm), gsine)
  env:a = linsegr:a(0, 0.01, 1, 0.01, 0)       // anti-click envelope
  outs (sig * env) * 0.48, (sig * env) * 0.48  // send audio output to the speakers
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 10 0.0 14  // GUI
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

i 2 0 12
</CsScore>
</CsoundSynthesizer>
