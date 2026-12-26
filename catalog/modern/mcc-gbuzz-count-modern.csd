<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-gbuzz-count-modern.csd: Gbuzz: Where the Stack Starts
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gcos@global:i = ftgen(0, 0, 65536, 9, 1, 1, 90)  // function table that stores a single cycle of a cosine wave
gExp1@global:i = ftgen(0, 0, 129, -25, 0, 1.0, 128, 2000.0) // table for exp slider

instr 10                                         // gui
  gamp@global:k init 0.284                       // Amplitude, 0 to 1
  freq:k init 0.51                               // Oscillator frequency, 0 to 1
  gfreq@global:k = tablei:k(freq, gExp1, 1)

  gmul@global:k init 0                           // Amplitude multiplier, 0 to 2
  gklh@global:k init 5                           // Lowest harmonic, 1 to 100
  gharm@global:k init 9                          // No of harmonics, 1 to 100
endin

instr 1                                          // MIDI input instrument
  cps:i = cpsmidinn(p4)                          // read cycles per second value from MIDI input
  iamp:i = 1 * p5 / 127                          // read in a note velocity value from the MIDI input
  kamp:k = iamp * gamp

  // pitch bend
  SemitoneBendRange:i = 2                        // pitch bend range in semitones
  imin:i = 0                                     // equilibrium position
  imax:i = SemitoneBendRange * 0.0833333         // MAX PITCH DISPLACEMENT (IN oct FORMAT)
  bend:k init 0                                  // PITCH BEND VARIABLE (IN oct FORMAT)
  oct:k = octcps(cps)
  freq:k = cpsoct(oct + bend)

  iporttime:i = 0.05                             // portamento time variable
  kporttime:k = linseg:k(0, 0.001, iporttime, 1, iporttime) // create a ramping up function to represent portamento time
  mulp:k = portk(gmul, kporttime)                // apply portamento smoothing

  // output opcode amplitude | frequency | no.of_harmonics | lowest_harmonic | power | function_table
  sig:a = gbuzz(kamp, freq, gharm, gklh, mulp, gcos)
  env:a = linsegr:a(0, 0.01, 1, 0.01, 0)         // anti-click envelope
  outs sig * env, sig * env                      // send audio output to the speakers
endin

instr 2                                          // guzz instrument
  iporttime:i = 0.05                             // portamento time variable
  kporttime:k = linseg:k(0, 0.001, iporttime, 1, iporttime) // create a ramping up function to represent portamento time
  mul:k = portk(gmul, kporttime)                 // apply portamento smoothing

  // output opcode amplitude | frequency | no.of_harmonics | lowest_harmonic | power | function_table
  sig:a = gbuzz(gamp, gfreq, gharm, gklh, mul, gcos)
  env:a = linsegr:a(0, 0.01, 1, 0.01, 0)         // anti-click envelope
  outs sig * env, sig * env                      // send audio output to the speakers
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 10 0.0 14  // GUI
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80

i 2 0 12
</CsScore>
</CsoundSynthesizer>
