<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-stereo-chorus-modern.csd: Stereo Chorus
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

glfoshape@global:i = ftgen(0, 0, 131072, 19, 0.5, 1, 180, 1) // u-shape parabola
gExp3000@global:i = ftgen(0, 0, 129, -25, 0, 20.0, 128, 3000.0) // table for exp slider
gExp20000@global:i = ftgen(0, 0, 129, -25, 0, 20.0, 128, 20000.0) // table for exp slider

instr 10                                             // gui
  gOscGain@global:k init 0.26                        // Oscillator gain, 0 to 1
  OscFrq:k init 0.218                                // Oscillator frequency, 0 to 1
  gOscFrq@global:k = tablei:k(OscFrq, gExp3000, 1)

  OscLPF:k init 0.398                                // Tone, 0 to 1
  gOscLPF@global:k = tablei:k(OscLPF, gExp20000, 1)

  gOscRes@global:k init 0.714                        // Resonance, 0 to 1
  gmix@global:k init 0.562                           // Dry wet mix, 0 to 1
  gChoDepth@global:k init 0.012                      // Chorus modulation depth, 0 to 0.05
  gChoRate@global:k init 0.785                       // Chorus modulation rate, 0.001 to 14
  gphs@global:k init 0.854                           // Right channel phase radians, 0 to 1
endin

instr 1                                              // generates audio signal
  sig:a = vco2(gOscGain, gOscFrq)                    // generate a sawtooth wave audio signal
  gsig@global:a = moogladder(sig, gOscLPF, gOscRes)  // low-pass filter audio signal (create a global variable output to be used in instrument 2)
endin

instr 2                                              // chorus-delay instrument
  iporttime:i = 0.01                                 // i-rate variable definition of portamento time
  kporttime:k = linseg:k(0, 0.01, iporttime, 1, iporttime) // ramping up from zero version of portamento time variable
  kChoDepth:k = portk(gChoDepth, kporttime)          // smooth variable changes with portk
  aChoDepth:a = interp(kChoDepth)                    // interpolate to create a-rate version of k-rate variable

  modL:a = osciliktp(gChoRate, glfoshape, 0)
  modL = (((modL * aChoDepth) + aChoDepth) * 0.5) + 0.01

  modR:a = osciliktp(gChoRate, glfoshape, gphs)      // the phase of the right channel is adjustable
  modR = (((modR * kChoDepth) + kChoDepth) * 0.5) + 0.01

  // remember that the length of the delay buffer defined will have to take account of the summed maximum of the static constant value and modulating delay time

  // ;;left channel delay
  bufferL:a delayr 1.2                               // create a delay buffer of 1.2 seconds duration (equivalent to the maximum delay time possible using this example)
  delsigL:a = deltap3(modL)                          // TAP THE DELAY LINE AT gkdlt SECONDS
  delayw gsig                                        // write audio source into the beginning of the buffer

  // ;;right channel delay
  bufferR:a delayr 1.2                               // create a delay buffer of 1.2 seconds duration (equivalent to the maximum delay time possible using this example)
  delsigR:a = deltap3(modR)                          // TAP THE DELAY LINE AT gkdlt SECONDS
  delayw gsig                                        // write audio source into the beginning of the buffer

  aL:a = ntrpol:a(gsig, delsigL, gmix)               // create dry/wet mix
  aR:a = ntrpol:a(gsig, delsigR, gmix)               // create dry/wet mix

  outs aL * 6, aR * 6                                // create a mix between the wet and the dry signals at the output
  clear gsig                                         // clear the global audio send variable
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 10 0 -1  // GUI
i 2  0 -1  // INSTRUMENT 2 PLAYS A HELD NOTE

i 1 0 12
</CsScore>
</CsoundSynthesizer>
