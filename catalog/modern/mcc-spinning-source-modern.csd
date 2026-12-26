<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-spinning-source-modern.csd: A Spinning Source
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsine@global:i = ftgen(0, 0, 131072, 10, 1)

instr 1
  ginput@global:k init 1                // input, 1 to 4: left | right | mixed | test
  freq:k = 0.2                          // freq, -10 to 10
  AmpDepth:k init 0.7                   // AmpDepth, 0 to 1
  AmpPhase:k = 0.5                      // AmpPhase, 0 to 1
  PanDepth:k init 1                     // PanDepth, 0 to 1
  DopDep:k = 0.003                      // DopDep, 0 to 0.03
  RvbScaling:k init 0.3                 // RvbScaling, 0 to 1
  RvbTime:k init 0.7                    // RvbTime, 0.3 to 0.99
  RvbFilt:k init 4000                   // RvbFilt, 20 to 20000
  mix:k init 1                          // mix, 0 to 1
  OutGain:k init 0.7                    // OutGain, 0 to 1
  RvbOnOff:k init 1                     // RvbOnOff
  RandSpeed:k init 0                    // RandSpeed

  // input
  aL:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  aR:a = aL
  if ginput=1 then
  sig:a = aL
  elseif ginput=2 then
  sig = aR
  elseif ginput=3 then
  sig = (aL + aR) * 0.677
  else
  // INPUT TONE=============================================(for testing)
  sig = vco2(0.5, 300)                  // generate tone
  sig = tone(sig, 1200)                 // low pass filter to soften the tone
  endif

  if RandSpeed=1 then
  freq = jspline:k(freq, 1, 4)
  endif

  porttime:k = linseg:k(0, 0.001, 0.1)  // create 'portamento time'. a function that rises quickly from zero to a held value.
  AmpPhase = portk(AmpPhase, porttime)  // APPLY PORTAMENTO TO gkAmpPhase. CREATE NEW OUTPUT VARIABLE kAmpPhase (GLOBAL VARIABLES CAN'T BE BOTH INPUT AND OUTPUT)
  DopDep = portk(DopDep, porttime)      // APPLY PORTAMENTO TO gkDopDep. CREATE NEW OUTPUT VARIABLE kDopDep (GLOBAL VARIABLES CAN'T BE BOTH INPUT AND OUTPUT)

  Amp:a = osciliktp(freq, gsine, AmpPhase) // an LFO defines a variable used to modulate amplitude (note: variable phase). this models the location within the circle from which we are listening. no amplitude modulation represent represents our listening position being exactly central, maximum modulation represents us being near to the edge of a large circle. the control over phase of this LFO represents which edge we are closer to.
  Amp = (Amp * 0.5 * AmpDepth) + 0.5    // rescale and offset amplitude modulation LFO

  aPan:a = oscili:a((PanDepth * 0.5), freq, gsine, 0.75) // an LFO defines a variable for panning control - i.e. whether sound is currently to out left or to out right. note that phase is 0.75 and therefore 0.75 radians (or 270 degrees out of phase) with the delay modulation
  aPan = aPan + 0.5                     // offset panning LFO

  MaxDelay:i = 1                        // define a variable that will be use for 'maximum delay time' (buffer length)
  DelTim:a = oscili:a(DopDep, freq, gsine, 0) // an LFO defines a variable for delay time (note phase at zero)
  DelTim = DelTim + DopDep              // DELAY TIME VARIABLE 'aDelay' IS OFFSET TO STAY WITHIN THE POSITIVE DOMAIN

  // vdelayxw IS USED FOR THE DELAY READ/WRITE AS IT MODULATES THE WRITE POINTER RATHER THAN THE READ POINTER.
  // this is more appropriate in this example as the source is moving but the point of listening is stationary
  aDelTap:a = vdelayxw(sig, DelTim, MaxDelay, 16)

  aL, aR pan2 aDelTap, aPan, 1          // APPLY PANNING TO SIGNAL OUTPUT FROM DELAY USING pan2 OPCODE. CREATE A NEW

  aL = aL * (Amp^0.5)                   // apply amplitude modulation (create a new audio signal - dry (un-reverberated) signal)
  aR = aR * (Amp^0.5)                   // apply amplitude modulation (create a new audio signal - dry (un-reverberated) signal)

  if RvbOnOff=1 then
  RvbL:a, RvbR:a reverbsc aL, aR, RvbTime, RvbFilt // reverb (unaffected by amplitude modulation)
  aL = (aL + (RvbL * RvbScaling))
  aR = (aR + (RvbL * RvbScaling))
  endif

  aL = ntrpol:a(sig, aL, mix)
  aR = ntrpol:a(sig, aR, mix)

  outs aL * OutGain, aR * OutGain       // send audio to outputs. mix dry and reverberated signals.
endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
