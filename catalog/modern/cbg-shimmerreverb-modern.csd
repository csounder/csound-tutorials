<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-shimmerreverb-modern.csd: Shimmer Reverb
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 16
nchnls = 2
0dbfs = 1

// sr set by host

// UDO for the pitch shifter
opcode PitchShifter(ain:a, trans:k, dlt:k, MaxDlt:i):a
  halfsine:i = ftgen(0, 0, 1025, 9, 0.5, 1, 0) // half sine window function used for amplitude enveloping
  octfract:k = trans / 12               // transposition as fraction of an octave
  ratio:k = octave(octfract)            // ratio to produce pitch shift
  rate:k = (ratio - 1) / dlt            // subtract 1/1 speed

  phase1:a = phasor:a(-rate)            // moving phase 1-0
  phase2:a = phasor:a(-rate, 0.5)       // moving phase 1-0 - phase offset by 180 degrees (.5 radians)

  gate1:a = tablei:a(phase1, halfsine, 1, 0, 1) // window func = half sine
  gate2:a = tablei:a(phase2, halfsine, 1, 0, 1) // window func = half sine

  buffer:a delayr MaxDlt                // declare delay buffer
  delsig1:a = deltap3(phase1 * a(dlt))  // variable tap
  GatedSig1:a = delsig1 * gate1
  delayw ain                            // WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

  buffer delayr MaxDlt                  // declare delay buffer
  delsig2:a = deltap3(phase2 * a(dlt))  // variable tap
  GatedSig2:a = delsig2 * gate2
  delayw ain                            // WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB
  aout:a = (GatedSig1 + GatedSig2) * 0.5
  xout aout                             // sum and rescale pitch shifter outputs (left channel)
endop

instr 1
  // aL,aR      diskin2   "AcousticGuitar.wav", 1,0,0
  // read stereo input
  aL:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  aR:a = aL

  // initialise audio variables used in feedback (needed for first iteration)
  fil1:a, fil2:a, fil3:a, fil4:a, fil5:a, fil6:a, fil7:a, fil8:a init 0

  // define the number of delays in the fdn, but if this is changed, other code relating to the number of delays will also need changed
  NumberOfDelays:i = 8
  // create mixed feedback signal
  GFB:a = (fil1 + fil2 + fil3 + fil4 + fil5 + fil6 + fil7 + fil8) * 2 / NumberOfDelays // global feedback

  // portamento function (a ramp that rises quickly from 0 to 0.1
  PortTime:k = linseg:k(0, 0.001, 0.1)

  // read in widgets
  InputGain:k init 0.95                 // Mix: Input gain, 0 to 1
  RvbTime:k init 7                      // Reverb: Time, 0.1 to 18
  Interval:k = 12                       // Pitch shift: Interval, -24 to 24
  DelTime:k = 0.5                       // Pitch shift: Delay time, 0.05 to 5
  PitchMix:k init 1                     // Mix: Pitch mix, 0 to 1
  Damping:k init 18000                  // Reverb: Damping, 200 to 18000
  DryWet:k init 0.5                     // Mix: Dry/wet, 0 to 1
  PreDelay:k init 0.01                  // Reverb: Pre delay, 0.01 to 1
  Smear:k init 1                        // Reverb: Smear, 0.01 to 3
  ModRate:k init 1                      // Reverb: Modulation rate, 0.1 to 6
  ModDep:k init 1                       // Reverb: Modulation depth, 0 to 10
  Size:k = 1                            // Reverb: Size, 0.1 to 10

  // smooth changes in selected variables
  Interval = portk(Interval, PortTime)
  DelTime = portk(DelTime, PortTime)
  Size = portk(Size, PortTime)

  // scale input audio signal according to widget
  DryL:a = aL * InputGain
  DryR:a = aR * InputGain

  // ONLY APPLY 'TIME SMEARING' USING ALLPASS FILTERS TO THE INPUT SIGNAL IF smear time IS GREATER THAN 0.1
  if Smear > 0.01 then
  Rvt:k = 0.5 * Smear                   // feedback ratio for the allpass filters
  LptMlt:k = 10 * Smear                 // delay time within the allpass filters
  // allpass filters are in series for each channel
  // ainl -> ALLPASS1 -> ALLPASS2 -> ALLPASS3 -> ALLPASS4 -> fdn_in_l
  // ainr -> ALLPASS1 -> ALLPASS2 -> ALLPASS3 -> ALLPASS4 -> fdn_in_r
  aL = valpass(DryL, Rvt, 0.005 * LptMlt, 1)
  aL = valpass(aL, Rvt, 0.0017 * LptMlt, 1)
  aL = valpass(aL, Rvt, 0.0037 * LptMlt, 1)
  aL = valpass(aL, Rvt, 0.0047 * LptMlt, 1)

  aR = valpass(DryR, Rvt, 0.005 * LptMlt, 1)
  aR = valpass(aR, Rvt, 0.0017 * LptMlt, 1)
  aR = valpass(aR, Rvt, 0.0037 * LptMlt, 1)
  aR = valpass(aR, Rvt, 0.0047 * LptMlt, 1)
  endif

  // apply the pitch shifter to the feedback signal
  // input     semitones   delay_time
  GFB_PS:a = PitchShifter(GFB * 0.5, Interval, DelTime, 5 + 1 / kr)

  // mix between pitch_shifted and unpitch-shifted sounds according to the gui widget
  GFB = ntrpol:a(GFB, GFB_PS, PitchMix)

  // create the delay time values for each delay
  // these are modulated by slowly shifting random functions but are also offset with respect to each other
  // rspline IS USED TO CREATE A COMPLEX MOVEMENT
  lpt1:k = rspline:k(0.08, 0.08 + (0.0006 * ModDep), 5 * ModRate, 8 * ModRate)
  lpt2:k = rspline:k(0.08, 0.08 + (0.0006 * ModDep), 5 * ModRate, 8 * ModRate) * 0.9137
  lpt3:k = rspline:k(0.08, 0.08 + (0.0006 * ModDep), 5 * ModRate, 8 * ModRate) * 0.81678
  lpt4:k = rspline:k(0.08, 0.08 + (0.0006 * ModDep), 5 * ModRate, 8 * ModRate) * 0.72190
  lpt5:k = rspline:k(0.08, 0.08 + (0.0006 * ModDep), 5 * ModRate, 8 * ModRate) * 0.627189
  lpt6:k = rspline:k(0.08, 0.08 + (0.0006 * ModDep), 5 * ModRate, 8 * ModRate) * 0.526177
  lpt7:k = rspline:k(0.08, 0.08 + (0.0006 * ModDep), 5 * ModRate, 8 * ModRate) * 0.321567
  lpt8:k = rspline:k(0.08, 0.08 + (0.0006 * ModDep), 5 * ModRate, 8 * ModRate) * 0.1372891

  // apply pre-delay to the input signal
  LDel:a = vdelay(aL, a(PreDelay) * 1000, (1 + (1 / kr)) * 1000)
  RDel:a = vdelay(aR, a(PreDelay) * 1000, (1 + (1 / kr)) * 1000)

  // the 8 delays that comprise the fdn
  del1:a = vdelay(LDel + GFB - fil1, a(lpt1 * 1000 * Size), 2 * 1000)
  del2:a = vdelay(RDel + GFB - fil2, a(lpt2 * 1000 * Size), 2 * 1000)
  del3:a = vdelay(LDel + GFB - fil3, a(lpt3 * 1000 * Size), 2 * 1000)
  del4:a = vdelay(RDel + GFB - fil4, a(lpt4 * 1000 * Size), 2 * 1000)
  del5:a = vdelay(LDel + GFB - fil5, a(lpt5 * 1000 * Size), 2 * 1000)
  del6:a = vdelay(RDel + GFB - fil6, a(lpt6 * 1000 * Size), 2 * 1000)
  del7:a = vdelay(LDel + GFB - fil7, a(lpt7 * 1000 * Size), 2 * 1000)
  del8:a = vdelay(RDel + GFB - fil8, a(lpt8 * 1000 * Size), 2 * 1000)

  // DAMPING FILTERS (1ST ORDER LOW-PASS FILTERS, -6dB per octave)
  fil1 = tone(del1 * ampdbfs(-60 / (RvbTime / lpt1)), Damping)
  fil2 = tone(del2 * ampdbfs(-60 / (RvbTime / lpt2)), Damping)
  fil3 = tone(del3 * ampdbfs(-60 / (RvbTime / lpt3)), Damping)
  fil4 = tone(del4 * ampdbfs(-60 / (RvbTime / lpt4)), Damping)
  fil5 = tone(del5 * ampdbfs(-60 / (RvbTime / lpt5)), Damping)
  fil6 = tone(del6 * ampdbfs(-60 / (RvbTime / lpt6)), Damping)
  fil7 = tone(del7 * ampdbfs(-60 / (RvbTime / lpt7)), Damping)
  fil8 = tone(del8 * ampdbfs(-60 / (RvbTime / lpt8)), Damping)

  // mix dry and wet signals according to gui widget.
  // note that delay outputs are sent to alternate outputs but will still experience cross-channel mixing via the fdn
  MixL:a = ntrpol:a(DryL, (del1 + del3 + del5 + del7) * 0.3, DryWet)
  MixR:a = ntrpol:a(DryR, (del2 + del4 + del6 + del8) * 0.3, DryWet)

  // output
  outs (MixL * 2) * 0.58, (MixR * 2) * 0.58
endin
</CsInstruments>
<CsScore>
i 1 0 36
// f 0 31536000
</CsScore>
</CsoundSynthesizer>
