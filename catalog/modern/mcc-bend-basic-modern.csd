<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-bend-basic-modern.csd: Pitch Bend in Semitones
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// fltk-counters        min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gBendRange@global:k init 2                        // Bend Range (semitones), -48 to 48
// initialise valuators  value | handle

// instructions and info panel                      width | height | x | y
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gwave@global:i = ftgen(0, 0, 4096, 10, 1, 1 / 4, 1 / 9, 1 / 16, 1 / 25, 1 / 36, 1 / 49, 1 / 64, 1 / 81) // a rich waveform
instr 1                                           // simple synthesizer with pitch bend
  cps:i = cpsmidinn(p4)                           // read in pitch (in cycles per second) from MIDI keyboard
  amp:i = 0.2 * p5 / 127                          // read in MIDI velocity. will output in the range 0 - 0.2
  // pitch bend information is read
  imin:i = 0                                      // value that pitch-bend will output at its equilibrium position
  imax:i = 2                                      // range of pitch-bend from pulled minimum to pushed maximum
  bend:k = linseg:k(0, 1, 0, 1, 1, 1, 0, 1, -1, 1, 0) // the wheel goes up, then down. With a MIDI keyboard: kbend pchbend imin, imax
  bend = bend * gBendRange                        // kbend RESCALED TO COVER SEMITONE RANGE DEMANDED BY FLTK COUNTER
  bend = semitone(bend)                           // converted to a ratio of transposition
  porttime:k = linseg:k(0, 0.01, 0.01)            // a function that quickly ramps up from zero to a held value that will be used as portamento time
  bend = portk(bend, porttime)                    // apply portamento smoothing to pitch bend variable
  // simple anti-click amplitude envelope with release sensing
  // initial_level | attack_time | attack_level | decay_time | sustain_level |  release_time | release_level
  env:a = linsegr:a(0, (0.01), 1, (0.1), 0.5, (0.2), 0)
  // output opcode amplitude |  frequency   | function_table
  sig:a = poscil:a(amp * env, cps * bend, gwave)  // create audio oscillator
  outall sig * 3.7                                // send audio output of oscillator to the output
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
