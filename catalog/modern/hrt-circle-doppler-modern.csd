<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-circle-doppler-modern.csd: Around the Listener
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsine@global:i = ftgen(0, 0, 4096, 10, 1)   // a sine wave function table is defined

instr 10                                    // gui
  gfreq@global:k init 0.2                   // Frequency of rotation hertz, -5 to 5
  gAmpDepth@global:k init 0.702             // Central edge, 0 to 1
  gAmpPhase@global:k init 0.5               // Orientation radians, 0 to 1
  gPanDepth@global:k init 0.518             // Panning width, 0 to 1
  gDopDep@global:k init 0.0418              // Doppler depth, 0 to 0.1
  gOutGain@global:k init 0.7                // Output gain, 0 to 1
endin

instr 1
  iporttime:i = 0.1                         // create 'portamento time' constant value
  kporttime:k = linseg:k(0, 0.001, iporttime, 1, iporttime) // create 'portamento time' rising function
  AmpPhase:k = portk(gAmpPhase, kporttime)  // APPLY PORTAMENTO TO gkAmpPhase. CREATE NEW OUTPUT VARIABLE kAmpPhase (GLOBAL VARIABLES CAN'T BE BOTH INPUT AND OUTPUT)
  kDopDep:k = portk(gDopDep, kporttime)     // APPLY PORTAMENTO TO gkDopDep. CREATE NEW OUTPUT VARIABLE kDopDep (GLOBAL VARIABLES CAN'T BE BOTH INPUT AND OUTPUT)
  aDopDep:a = interp(kDopDep)
  sig:a = pinkish(0.3)                      // define sound source (pink noise) for this example
  sig = butbp(sig, 500, 10)                 // BANDPASS FILTER PINK NOISE TO GIVE asig A 'WHISTLING' CHARACTERISTIC. THIS FILTERING CAUSES A LOSS OF SIGNAL POWER WHICH MUST LATER BE COMPENSATED FOR

  Amp:a = osciliktp(gfreq, gsine, AmpPhase) // an LFO defines a variable used to modulate amplitude (note: variable phase). this models the location within the circle from which we are listening. no amplitude modulation represent represents our listening position being exactly central, maximum modulation represents us being near to the edge of a large circle. the control over phase of this LFO represents which edge we are closer to.
  Amp = (Amp * 0.5 * gAmpDepth) + 0.5       // rescale and offset amplitude modulation LFO

  aPan:a = oscili:a((gPanDepth * 0.5), gfreq, gsine, 0.75) // an LFO defines a variable for panning control - i.e. whether sound is currently to out left or to out right. note that phase is 0.75 and therefore 0.75 radians (or 270 degrees out of phase) with the delay modulation
  aPan = aPan + 0.5                         // offset panning LFO

  MaxDelay:i = 1                            // define a variable that will be use for 'maximum delay time' (buffer length)
  aDelay:a = oscili:a(aDopDep, gfreq, gsine, 0) // an LFO defines a variable for delay time (note phase at zero)
  aDelay = aDelay + aDopDep                 // DELAY TIME VARIABLE 'aDelay' IS OFFSET TO STAY WITHIN THE POSITIVE DOMAIN
  Buff:a delayr MaxDelay                    // define delay buffer stating its length
  aDelay = deltap3(aDelay + 0.001)          // tap delay buffer
  delayw sig                                // signal written into begining of delay buffer

  sig = aDelay * Amp * 100 * gOutGain       // apply amplitude modulation rescaling constant and outpu gain slider to signal output by delay

  aL:a, aR:a pan2 sig, aPan, 1              // APPLY PANNING TO SIGNAL OUTPUT FROM AMPLITUDE MODUALTION STAGE USING pan2 OPCODE
  outs aL, aR                               // send audio to outputs
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 10 0 -1  // GUI

i 1 0 12
</CsScore>
</CsoundSynthesizer>
