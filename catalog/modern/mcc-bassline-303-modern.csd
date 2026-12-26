<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-bassline-303-modern.csd: A Bassline Machine
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gAmpScl@global:i = ftgen(0, 0, 128, -16, 1, 127, -2, 0.2) // note to amplitude mapping. used to attenuate amplitude of higher notes.

// Author: Iain McCurdy (2012)

opcode resonsr(sig:a, kcf:k, kbw:k, scal:i):a
  setksmps 1
  acf:a = interp(kcf)
  kcf = downsamp(acf)
  abw:a = interp(kbw)
  kbw = downsamp(abw)
  sig = reson(sig, kcf, kbw, scal)
  xout sig
endop

instr 1                             // bassline instrument
  porttime:k = linseg:k(0, 0.001, 0.01) // portamento time ramps up quickly from zero to a held value
  // read in widgets...
  // gkOnOff  chnget "OnOff"
  gPlay@global:k init 1             // Play
  gStop@global:k init 0             // Stop
  if trigger(gPlay, 0.5, 0) == 1 then
  OnOff:k = 1
  elseif trigger(gStop, 0.5, 0) == 1 then
  OnOff = 0
  endif
  gOnOff@global:k init 0

  gNote1@global:k init 60           // Notes: 1, 12 to 96
  gNote2@global:k init 60           // Notes: 2, 12 to 96
  gNote3@global:k init 60           // Notes: 3, 12 to 96
  gNote4@global:k init 60           // Notes: 4, 12 to 96
  gNote5@global:k init 60           // Notes: 5, 12 to 96
  gNote6@global:k init 60           // Notes: 6, 12 to 96
  gNote7@global:k init 60           // Notes: 7, 12 to 96
  gNote8@global:k init 60           // Notes: 8, 12 to 96
  gNote9@global:k init 60           // Notes: 9, 12 to 96
  gNote10@global:k init 60          // Notes: 10, 12 to 96
  gNote11@global:k init 60          // Notes: 11, 12 to 96
  gNote12@global:k init 60          // Notes: 12, 12 to 96
  gNote13@global:k init 60          // Notes: 13, 12 to 96
  gNote14@global:k init 60          // Notes: 14, 12 to 96
  gNote15@global:k init 60          // Notes: 15, 12 to 96
  gNote16@global:k init 60          // Notes: 16, 12 to 96
  gOn1@global:k init 1              // Steps: 1
  gOn2@global:k init 0              // Steps: 2
  gOn3@global:k init 0              // Steps: 3
  gOn4@global:k init 0              // Steps: 4
  gOn5@global:k init 1              // Steps: 5
  gOn6@global:k init 0              // Steps: 6
  gOn7@global:k init 0              // Steps: 7
  gOn8@global:k init 0              // Steps: 8
  gOn9@global:k init 1              // Steps: 9
  gOn10@global:k init 0             // Steps: 10
  gOn11@global:k init 0             // Steps: 11
  gOn12@global:k init 0             // Steps: 12
  gOn13@global:k init 1             // Steps: 13
  gOn14@global:k init 0             // Steps: 14
  gOn15@global:k init 0             // Steps: 15
  gOn16@global:k init 0             // Steps: 16
  gHold1@global:k init 0            // Hold
  gHold2@global:k init 0            // Holds: 2
  gHold3@global:k init 0            // Holds: 3
  gHold4@global:k init 0            // Holds: 4
  gHold5@global:k init 0            // Holds: 5
  gHold6@global:k init 0            // Holds: 6
  gHold7@global:k init 0            // Holds: 7
  gHold8@global:k init 0            // Holds: 8
  gHold9@global:k init 0            // Holds: 9
  gHold10@global:k init 0           // Holds: 10
  gHold11@global:k init 0           // Holds: 11
  gHold12@global:k init 0           // Holds: 12
  gHold13@global:k init 0           // Holds: 13
  gHold14@global:k init 0           // Holds: 14
  gHold15@global:k init 0           // Holds: 15
  gHold16@global:k init 0           // Holds: 16
  gAcc1@global:k init 0             // Accents: 1
  gAcc2@global:k init 0             // Accents: 2
  gAcc3@global:k init 0             // Accents: 3
  gAcc4@global:k init 0             // Accents: 4
  gAcc5@global:k init 0             // Accents: 5
  gAcc6@global:k init 0             // Accents: 6
  gAcc7@global:k init 0             // Accents: 7
  gAcc8@global:k init 0             // Accents: 8
  gAcc9@global:k init 0             // Accents: 9
  gAcc10@global:k init 0            // Accents: 10
  gAcc11@global:k init 0            // Accents: 11
  gAcc12@global:k init 0            // Accents: 12
  gAcc13@global:k init 0            // Accents: 13
  gAcc14@global:k init 0            // Accents: 14
  gAcc15@global:k init 0            // Accents: 15
  gAcc16@global:k init 0            // Accents: 16
  gVol@global:k init 1              // Volume, 0 to 5
  gCfBase@global:k = 0.3            // Filter: Cutoff, 0 to 1
  gCfBase = portk(gCfBase, porttime * 5)
  gCfEnv@global:k = 0.38            // Envelope modulation, -1 to 1
  gCfEnv = portk(gCfEnv, porttime * 5)
  gCfFol@global:k init 0            // Follow, 0 to 1
  gFiltType@global:k init 2         // Filter: Filter, 1 to 2: Moog | LPF18
  gRes@global:k init 0.45           // Filter: Resonance, 0 to 0.98
  gDist@global:k init 0             // Distortion: Distortion, 0 to 1
  gDecay@global:k init 0.5          // Decay, 0.01 to 5
  gAccent@global:k init 0.5         // Accent, 0 to 1
  gNoteGliss@global:k init 0.01     // Glide, 0 to 0.03
  gDist_LPF@global:k init 4000      // Distortion: Lowpass, 50 to 20000
  gBPF_StaticCF@global:k init 100   // Bandpass cutoff frequency, 50 to 3000
  gBPF_StaticBW@global:k init 1     // Bandpass bandwidth, 0.1 to 99
  gBPF_StaticBal@global:k init 1    // Bandpass balance, 0 to 2
  gBPF_StaticMix@global:k init 0.3  // Bandpass mix, 0 to 1
  gAttack@global:k init 0.01        // Attack, 0 to 1
  gPhrLen@global:k init 16          // Phrase length, 1 to 16
  gWaveform@global:k init 1         // Waveform, 1 to 5: Saw | Square | Triangle | PWM | Noise
  kpw:k = 0.25                      // Pulse width, 0.01 to 0.99
  ksub:k init 0                     // Sub
  gReset@global:k init 0            // Reset
  gRnd@global:k init 0              // Random
  SemiDn:k init 0                   // Semitones down
  SemiUp:k init 0                   // Semitones up
  OctDn:k init 0                    // Octave down
  OctUp:k init 0                    // Octave up
  ClockSource:k init 0              // Clock, internal

  if trigger(gDist, 0.0005, 2) == 1 then
  vis:k = gDist > 0 ? 1 : 0
  chnset sprintfk("visible(%d)", vis), "Dist_LPF_ID"
  endif

  if changed(gWaveform) == 1 then
  vis = gWaveform == 4 ? 1 : 0
  chnset sprintfk("visible(%d)", vis), "pwID"
  endif

  if ClockSource == 0 then
  gTempo@global:k = 110             // Tempo, 1 to 500
  gOnOff = OnOff
  else
  gTempo = chnget:k("HOST_BPM")
  gTempo = limit:k(gTempo, 1, 2000)
  gOnOff = chnget:k("IS_PLAYING")
  endif

  if changed(ClockSource) == 1 || timeinstk() == 1 then
  chnset sprintfk("visible(%d)", 1 - ClockSource), "TempoID"
  endif

  Stop:k = trigger(gOnOff, 0.5, 1)  // is loop playing turned off...
  if Stop == 1 then
  chnset k(0), "Act1"
  chnset k(0), "Act2"
  chnset k(0), "Act3"
  chnset k(0), "Act4"
  chnset k(0), "Act5"
  chnset k(0), "Act6"
  chnset k(0), "Act7"
  chnset k(0), "Act8"
  chnset k(0), "Act9"
  chnset k(0), "Act10"
  chnset k(0), "Act11"
  chnset k(0), "Act12"
  chnset k(0), "Act13"
  chnset k(0), "Act14"
  chnset k(0), "Act15"
  chnset k(0), "Act16"
  reinit RESET_LOOP
  endif
RESET_LOOP:

  if gOnOff == 0 kgoto SKIP
  PhFreq:k = gTempo / 240           // frequency with which to repeat the entire phrase
  BtFreq:k = gTempo / 15            // frequency of each 1/16th note
  NewNote:k = metro(BtFreq)         // generates a trigger for each beat

  // forced retriggering of sequence
  Step:k init 1                     // initial step value
  if NewNote == 1 then              // if a new note trigger has been generated...
  Step += 1                         // increment step value
  endif

  if Step == (gPhrLen + 1) then     // if end of sequence (+1) has been reached...
  ReTrigPhr:k = 1                   // ...generate a 'restart sequence' trigger
  Step = 1                          // and reset step value to the beginning of the sequence
  else
  ReTrigPhr = 0                     // ...otherwise no trigger
  endif

  scoreline "i 100 0 0", ReTrigPhr  // call instrument to clear all indicator whenever a sequence is retriggered (prevents stuck indicators)

  // envelopes with held segments
  // freq     trig      ph  NOTE:1 (dur) 2            3            4            5            6            7            8            9            10            11            12            13            14            15            16             DUMMY
  NoteLoop:k = lpshold(PhFreq, ReTrigPhr, 0, gNote1, 1, gNote2, 1, gNote3, 1, gNote4, 1, gNote5, 1, gNote6, 1, gNote7, 1, gNote8, 1, gNote9, 1, gNote10, 1, gNote11, 1, gNote12, 1, gNote13, 1, gNote4, 1, gNote15, 1, gNote16, 1) // ,gkNote1 ;NEED AN EXTRA 'DUMMY' VALUE
  kOn:k = lpshold(PhFreq, ReTrigPhr, 0, gOn1, 1, gOn2, 1, gOn3, 1, gOn4, 1, gOn5, 1, gOn6, 1, gOn7, 1, gOn8, 1, gOn9, 1, gOn10, 1, gOn11, 1, gOn12, 1, gOn13, 1, gOn14, 1, gOn15, 1, gOn16, 1) // ,1 ;need an extra 'dummy' value
  Acc:k = lpshold(PhFreq, ReTrigPhr, 0, gAcc1, 1, gAcc2, 1, gAcc3, 1, gAcc4, 1, gAcc5, 1, gAcc6, 1, gAcc7, 1, gAcc8, 1, gAcc9, 1, gAcc10, 1, gAcc11, 1, gAcc12, 1, gAcc13, 1, gAcc14, 1, gAcc15, 1, gAcc16, 1) // ,1 ;need an extra 'dummy' value
  HoldLoop:k = lpshold(PhFreq, ReTrigPhr, 0, gHold1, 1, gHold2, 1, gHold3, 1, gHold4, 1, gHold5, 1, gHold6, 1, gHold7, 1, gHold8, 1, gHold9, 1, gHold10, 1, gHold11, 1, gHold12, 1, gHold13, 1, gHold14, 1, gHold15, 1, gHold16, 1) // ,0 ;need an extra 'dummy' value

  NewOn:k = trigger(kOn, 0.5, 0)    // sense a note on following a note off
  Acc = portk(Acc * gAccent, porttime) // scale accent using on-screen knob and smooth changes in accent value to prevent clicks

  // ignore pitch values and hold values for 'off' notes
  Note:k init i(gNote1)
  if kOn == 1 then                  // if this is an 'on' note...
  Note = NoteLoop                   // use note loop value for PCH
  Hold:k = HoldLoop                 // use hold loop value for hold
  endif

  HoldDel:k = vdel_k(Hold, 1 / (BtFreq * 2), 1) // offset hold so that its value will overlap the next note
  Note = portk(Note, gNoteGliss * HoldDel * kOn) // apply portamento to pitch changes - if note is not held, no portamento will be applied

  FiltRetrig:k = (1 - HoldDel) * NewNote * kOn // + kOnTrig
  FundOct:k = octmidinn(Note)       // fundemental note in oct format

  CfBase1:k = scale(gCfBase, 8, -2)
  CfEnv1:k = scale((gCfEnv * 0.5) + 0.5, 8, -8)
  // freq    trig                ph value              time      value                               t        v                  t                      v                  t
  CfOct1:k = loopseg(1 / 3600, FiltRetrig + NewOn, 0, FundOct + CfBase1, gAttack, FundOct + CfBase1 + CfEnv1 + (Acc * 2), gDecay, FundOct + CfBase1, 3600 - gDecay - gAttack, FundOct + CfBase1, 0)

  // freq    trig                ph v                          t        v         t             v         t(?)
  CfBase2:k = scale(gCfBase, 14, 4)
  CfEnv2:k = scale((gCfEnv * 0.5) + 0.5, 8, -8)
  CfOct2:k = loopseg(1 / 3600, FiltRetrig + NewOn, 0, CfBase2, gAttack, CfBase2 + CfEnv2 + (Acc * 2), gDecay, CfBase2, 3600 - gAttack - gDecay, CfBase2, 0)

  CfOct:k = ntrpol:k(CfOct2, CfOct1, gCfFol)
  CfOct = limit:k(CfOct, 4, 14)     // limit the cutoff frequency to be within sensible limits

  att:k = 0.02 * (60 / gTempo)
  dec:k = 0.02 * (60 / gTempo)
  // freq     trig  ph   v   tim   v   t                      v   t    v  t(?)
  AmpEnv:k = loopseg(BtFreq, 0, 0, 0, att, 1, (1 / BtFreq) - att - dec, 1, dec, 0, 0) // sustain segment duration (and therefore attack and decay segment durations) are dependent upon tempo
  kAmp:k = (HoldDel == 1 ? 1 : AmpEnv)

  WavTrig:k = changed(gWaveform)    // generate a 'bang' if waveform selector changes
  if WavTrig=1 then                 // if a 'bang' has been generated...
  reinit REINIT_VCO                 // begin a reinitialisation pass from the label 'reinit_vco'
  endif
REINIT_VCO:                         // a label
  if i(gWaveform) == 1 then         // sawtooth
  imode:i = 0
  elseif i(gWaveform) == 2 then     // square
  imode = 10
  elseif i(gWaveform) == 3 then     // triangle
  imode = 12
  elseif i(gWaveform) == 4 then     // pwm
  imode = 2
  elseif i(gWaveform) == 5 then     // noise
  anoise:a = pinkish(1)
  Sig:a = resonsr(anoise, cpsmidinn(Note), cpsmidinn(Note) * 0.005, 1)
  if ksub == 1 then                 // conditionally add in sub-octave oscillator
  aSub:a = resonsr(anoise, cpsmidinn(Note - 12), cpsmidinn(Note - 12) * 0.005, 1)
  Sig += aSub                       // mix in sub-oscillator
  endif
  Sig = Sig * 20
  goto SKIP_VCO2
  endif
  kpw = portk(kpw, porttime)
  Sig = vco2(0.2, cpsmidinn(Note), imode, kpw) // generate audio using VCO oscillator
  if ksub == 1 then                 // conditionally add in sub-octave oscillator
  aSub = vco2(0.2, cpsmidinn(Note - 12), imode, kpw) // generate audio using VCO oscillator (1 octave lower)
  Sig += aSub                       // mix in sub-oscillator
  endif
SKIP_VCO2:
  rireturn                          // return from initialization pass to performance passes

  res:k = limit:k(gRes + (Acc * 0.4), 0, 0.98) // prevent excessive resonance that could result from the combination of resonance setting and accenting

  if gFiltType == 1 then            // moogladder
  Sig = moogladder(Sig, cpsoct(CfOct), res)
  else                              // LPF18
  Sig = lpf18(Sig, a(cpsoct(CfOct)), res, (gDist^2) * 20)
  SclGain2:i = ftgentmp(0, 0, 1024, -16, 1, 1024, -8, 0.1) // rescaling curve for gain compensation
  if gDist > 0 then
  kGain:k = table:k(gDist, SclGain2, 1) // read gain value from rescaling curve
  Sig *= kGain
  Sig = butlp(Sig, gDist_LPF)       // tone when distortion is active
  endif
  endif

  if changed(gBPF_StaticBal) == 1 then
  reinit UPDATE_RESONZ
  endif
UPDATE_RESONZ:
  af1:a = resonz(Sig, gBPF_StaticCF, gBPF_StaticCF * gBPF_StaticBW, i(gBPF_StaticBal))
  rireturn
  Sig = ntrpol:a(Sig, af1 * 5, gBPF_StaticMix)

  if gFiltType == 1 then            // (moogladder)
  if gDist == 0 kgoto SKIP_DISTORTION
  SclLimit:i = ftgentmp(0, 0, 1024, -16, 1, 1024, -8, 0.01) // rescaling curve for clip 'limit' parameter
  SclGain:i = ftgentmp(0, 0, 1024, -16, 1, 1024, 2, 10) // rescaling curve for gain compensation
  kLimit:k = table:k(gDist, SclLimit, 1) // read limit value from rescaling curve
  kGain = table:k(gDist, SclGain, 1) // read gain value from rescaling curve
  TrigDist:k = changed(kLimit)      // if limit value changes generate a 'bang'
  if TrigDist=1 then                // if a 'bang' has been generated...
  reinit REINIT_CLIP                // begin a reinitialization pass from label 'reinit_clip'
  endif
REINIT_CLIP:
  Sig = clip(Sig * (1 + gDist), 0, i(kLimit)) // clip distort audio signal

  rireturn
  Sig = Sig * kGain                 // compensate for gain loss from 'clip' processing
  Sig = butlp(Sig, gDist_LPF)       // tone when distortion is active
SKIP_DISTORTION:
  endif

  kOn = port(kOn, 0.006)            // smooth changes in on off switching
  AmpScl:k = tablei:k(Note, gAmpScl) // note to amplitude mapping. used to attenuate amplitude of higher notes.
  aAmp:a = interp(((kAmp * kOn) * ((Acc * 0.7) + 1) * gVol * AmpScl)) // combine all factors that contribute to amplitude and interpolate and create an a-rate version of this result (to prevent quantisation noise)
  Sig = Sig * aAmp * 3              // scale audio using amplitude control function
  outs Sig * 9.4, Sig * 9.4         // audio sent to output, apply amp. envelope, volume control and note on/off status
SKIP:

  trig:k = trigger(gReset, 0.5, 0)
  if trig == 1 then
  chnset k(60), "Note1"
  chnset k(60), "Note2"
  chnset k(60), "Note3"
  chnset k(60), "Note4"
  chnset k(60), "Note5"
  chnset k(60), "Note6"
  chnset k(60), "Note7"
  chnset k(60), "Note8"
  chnset k(60), "Note9"
  chnset k(60), "Note10"
  chnset k(60), "Note11"
  chnset k(60), "Note12"
  chnset k(60), "Note13"
  chnset k(60), "Note14"
  chnset k(60), "Note15"
  chnset k(60), "Note16"
  chnset k(0), "On1"
  chnset k(0), "On2"
  chnset k(0), "On3"
  chnset k(0), "On4"
  chnset k(0), "On5"
  chnset k(0), "On6"
  chnset k(0), "On7"
  chnset k(0), "On8"
  chnset k(0), "On9"
  chnset k(0), "On10"
  chnset k(0), "On11"
  chnset k(0), "On12"
  chnset k(0), "On13"
  chnset k(0), "On14"
  chnset k(0), "On15"
  chnset k(0), "On16"
  chnset k(0), "Hold1"
  chnset k(0), "Hold2"
  chnset k(0), "Hold3"
  chnset k(0), "Hold4"
  chnset k(0), "Hold5"
  chnset k(0), "Hold6"
  chnset k(0), "Hold7"
  chnset k(0), "Hold8"
  chnset k(0), "Hold9"
  chnset k(0), "Hold10"
  chnset k(0), "Hold11"
  chnset k(0), "Hold12"
  chnset k(0), "Hold13"
  chnset k(0), "Hold14"
  chnset k(0), "Hold15"
  chnset k(0), "Hold16"
  chnset k(0), "Acc1"
  chnset k(0), "Acc2"
  chnset k(0), "Acc3"
  chnset k(0), "Acc4"
  chnset k(0), "Acc5"
  chnset k(0), "Acc6"
  chnset k(0), "Acc7"
  chnset k(0), "Acc8"
  chnset k(0), "Acc9"
  chnset k(0), "Acc10"
  chnset k(0), "Acc11"
  chnset k(0), "Acc12"
  chnset k(0), "Acc13"
  chnset k(0), "Acc14"
  chnset k(0), "Acc15"
  chnset k(0), "Acc16"
  endif

  trig = trigger(gRnd, 0.5, 0)
  if trig == 1 then

  val:k = random:k(24, 72.999)
  chnset int(val), "Note1"
  val = random:k(0, 1.999)
  chnset int(val), "On1"
  val = random:k(0, 1.999)
  chnset int(val), "Hold1"
  val = random:k(0, 1.999)
  chnset int(val), "Acc1"
  val = random:k(24, 72.999)
  chnset int(val), "Note2"
  val = random:k(0, 1.999)
  chnset int(val), "On2"
  val = random:k(0, 1.999)
  chnset int(val), "Hold2"
  val = random:k(0, 1.999)
  chnset int(val), "Acc2"
  val = random:k(24, 72.999)
  chnset int(val), "Note3"
  val = random:k(0, 1.999)
  chnset int(val), "On3"
  val = random:k(0, 1.999)
  chnset int(val), "Hold3"
  val = random:k(0, 1.999)
  chnset int(val), "Acc3"
  val = random:k(24, 72.999)
  chnset int(val), "Note4"
  val = random:k(0, 1.999)
  chnset int(val), "On4"
  val = random:k(0, 1.999)
  chnset int(val), "Hold4"
  val = random:k(0, 1.999)
  chnset int(val), "Acc4"
  val = random:k(24, 72.999)
  chnset int(val), "Note5"
  val = random:k(0, 1.999)
  chnset int(val), "On5"
  val = random:k(0, 1.999)
  chnset int(val), "Hold5"
  val = random:k(0, 1.999)
  chnset int(val), "Acc5"
  val = random:k(24, 72.999)
  chnset int(val), "Note6"
  val = random:k(0, 1.999)
  chnset int(val), "On6"
  val = random:k(0, 1.999)
  chnset int(val), "Hold6"
  val = random:k(0, 1.999)
  chnset int(val), "Acc6"
  val = random:k(24, 72.999)
  chnset int(val), "Note7"
  val = random:k(0, 1.999)
  chnset int(val), "On7"
  val = random:k(0, 1.999)
  chnset int(val), "Hold7"
  val = random:k(0, 1.999)
  chnset int(val), "Acc7"
  val = random:k(24, 72.999)
  chnset int(val), "Note8"
  val = random:k(0, 1.999)
  chnset int(val), "On8"
  val = random:k(0, 1.999)
  chnset int(val), "Hold8"
  val = random:k(0, 1.999)
  chnset int(val), "Acc8"
  val = random:k(24, 72.999)
  chnset int(val), "Note9"
  val = random:k(0, 1.999)
  chnset int(val), "On9"
  val = random:k(0, 1.999)
  chnset int(val), "Hold9"
  val = random:k(0, 1.999)
  chnset int(val), "Acc9"
  val = random:k(24, 72.999)
  chnset int(val), "Note10"
  val = random:k(0, 1.999)
  chnset int(val), "On10"
  val = random:k(0, 1.999)
  chnset int(val), "Hold10"
  val = random:k(0, 1.999)
  chnset int(val), "Acc10"
  val = random:k(24, 72.999)
  chnset int(val), "Note11"
  val = random:k(0, 1.999)
  chnset int(val), "On11"
  val = random:k(0, 1.999)
  chnset int(val), "Hold11"
  val = random:k(0, 1.999)
  chnset int(val), "Acc11"
  val = random:k(24, 72.999)
  chnset int(val), "Note12"
  val = random:k(0, 1.999)
  chnset int(val), "On12"
  val = random:k(0, 1.999)
  chnset int(val), "Hold12"
  val = random:k(0, 1.999)
  chnset int(val), "Acc12"
  val = random:k(24, 72.999)
  chnset int(val), "Note13"
  val = random:k(0, 1.999)
  chnset int(val), "On13"
  val = random:k(0, 1.999)
  chnset int(val), "Hold13"
  val = random:k(0, 1.999)
  chnset int(val), "Acc13"
  val = random:k(24, 72.999)
  chnset int(val), "Note14"
  val = random:k(0, 1.999)
  chnset int(val), "On14"
  val = random:k(0, 1.999)
  chnset int(val), "Hold14"
  val = random:k(0, 1.999)
  chnset int(val), "Acc14"
  val = random:k(24, 72.999)
  chnset int(val), "Note15"
  val = random:k(0, 1.999)
  chnset int(val), "On15"
  val = random:k(0, 1.999)
  chnset int(val), "Hold15"
  val = random:k(0, 1.999)
  chnset int(val), "Acc15"
  val = random:k(24, 72.999)
  chnset int(val), "Note16"
  val = random:k(0, 1.999)
  chnset int(val), "On16"
  val = random:k(0, 1.999)
  chnset int(val), "Hold16"
  val = random:k(0, 1.999)
  chnset int(val), "Acc16"

  endif

  StepChange:k = changed(Step)
  if StepChange == 1 then
  if Step == 1 then
  chnset k(1), "Act1"
  chnset k(0), "Act16"
  elseif Step == 2 then
  chnset k(1), "Act2"
  chnset k(0), "Act1"
  elseif Step == 3 then
  chnset k(1), "Act3"
  chnset k(0), "Act2"
  elseif Step == 4 then
  chnset k(1), "Act4"
  chnset k(0), "Act3"
  elseif Step == 5 then
  chnset k(1), "Act5"
  chnset k(0), "Act4"
  elseif Step == 6 then
  chnset k(1), "Act6"
  chnset k(0), "Act5"
  elseif Step == 7 then
  chnset k(1), "Act7"
  chnset k(0), "Act6"
  elseif Step == 8 then
  chnset k(1), "Act8"
  chnset k(0), "Act7"
  elseif Step == 9 then
  chnset k(1), "Act9"
  chnset k(0), "Act8"
  elseif Step == 10 then
  chnset k(1), "Act10"
  chnset k(0), "Act9"
  elseif Step == 11 then
  chnset k(1), "Act11"
  chnset k(0), "Act10"
  elseif Step == 12 then
  chnset k(1), "Act12"
  chnset k(0), "Act11"
  elseif Step == 13 then
  chnset k(1), "Act13"
  chnset k(0), "Act12"
  elseif Step == 14 then
  chnset k(1), "Act14"
  chnset k(0), "Act13"
  elseif Step == 15 then
  chnset k(1), "Act15"
  chnset k(0), "Act14"
  elseif Step == 16 then
  chnset k(1), "Act16"
  chnset k(0), "Act15"
  endif
  endif

  trig1:k = trigger(SemiDn, 0.5, 0)
  trig2:k = trigger(SemiUp, 0.5, 0)
  trig3:k = trigger(OctDn, 0.5, 0)
  trig4:k = trigger(OctUp, 0.5, 0)
  if trig1 + trig2 + trig3 + trig4 == 1 then

  if trig1 == 1 then
  kInt:k = -1
  elseif trig2 == 1 then
  kInt = 1
  elseif trig3 == 1 then
  kInt = -12
  elseif trig4 == 1 then
  kInt = 12
  endif
  val = limit:k(gNote1 + kInt, 12, 96)
  chnset val, "Note1"
  val = limit:k(gNote2 + kInt, 12, 96)
  chnset val, "Note2"
  val = limit:k(gNote3 + kInt, 12, 96)
  chnset val, "Note3"
  val = limit:k(gNote4 + kInt, 12, 96)
  chnset val, "Note4"
  val = limit:k(gNote5 + kInt, 12, 96)
  chnset val, "Note5"
  val = limit:k(gNote6 + kInt, 12, 96)
  chnset val, "Note6"
  val = limit:k(gNote7 + kInt, 12, 96)
  chnset val, "Note7"
  val = limit:k(gNote8 + kInt, 12, 96)
  chnset val, "Note8"
  val = limit:k(gNote9 + kInt, 12, 96)
  chnset val, "Note9"
  val = limit:k(gNote10 + kInt, 12, 96)
  chnset val, "Note10"
  val = limit:k(gNote11 + kInt, 12, 96)
  chnset val, "Note11"
  val = limit:k(gNote12 + kInt, 12, 96)
  chnset val, "Note12"
  val = limit:k(gNote13 + kInt, 12, 96)
  chnset val, "Note13"
  val = limit:k(gNote14 + kInt, 12, 96)
  chnset val, "Note14"
  val = limit:k(gNote15 + kInt, 12, 96)
  chnset val, "Note15"
  val = limit:k(gNote16 + kInt, 12, 96)
  chnset val, "Note16"
  endif
endin

instr 99                            // trigger a random sequence at start up

  val:k = random:k(24, 72.999)
  chnset int(val), "Note1"
  val = random:k(0, 1.999)
  chnset int(val), "On1"
  val = random:k(0, 1.999)
  chnset int(val), "Hold1"
  val = random:k(0, 1.999)
  chnset int(val), "Acc1"
  val = random:k(24, 72.999)
  chnset int(val), "Note2"
  val = random:k(0, 1.999)
  chnset int(val), "On2"
  val = random:k(0, 1.999)
  chnset int(val), "Hold2"
  val = random:k(0, 1.999)
  chnset int(val), "Acc2"
  val = random:k(24, 72.999)
  chnset int(val), "Note3"
  val = random:k(0, 1.999)
  chnset int(val), "On3"
  val = random:k(0, 1.999)
  chnset int(val), "Hold3"
  val = random:k(0, 1.999)
  chnset int(val), "Acc3"
  val = random:k(24, 72.999)
  chnset int(val), "Note4"
  val = random:k(0, 1.999)
  chnset int(val), "On4"
  val = random:k(0, 1.999)
  chnset int(val), "Hold4"
  val = random:k(0, 1.999)
  chnset int(val), "Acc4"
  val = random:k(24, 72.999)
  chnset int(val), "Note5"
  val = random:k(0, 1.999)
  chnset int(val), "On5"
  val = random:k(0, 1.999)
  chnset int(val), "Hold5"
  val = random:k(0, 1.999)
  chnset int(val), "Acc5"
  val = random:k(24, 72.999)
  chnset int(val), "Note6"
  val = random:k(0, 1.999)
  chnset int(val), "On6"
  val = random:k(0, 1.999)
  chnset int(val), "Hold6"
  val = random:k(0, 1.999)
  chnset int(val), "Acc6"
  val = random:k(24, 72.999)
  chnset int(val), "Note7"
  val = random:k(0, 1.999)
  chnset int(val), "On7"
  val = random:k(0, 1.999)
  chnset int(val), "Hold7"
  val = random:k(0, 1.999)
  chnset int(val), "Acc7"
  val = random:k(24, 72.999)
  chnset int(val), "Note8"
  val = random:k(0, 1.999)
  chnset int(val), "On8"
  val = random:k(0, 1.999)
  chnset int(val), "Hold8"
  val = random:k(0, 1.999)
  chnset int(val), "Acc8"
  val = random:k(24, 72.999)
  chnset int(val), "Note9"
  val = random:k(0, 1.999)
  chnset int(val), "On9"
  val = random:k(0, 1.999)
  chnset int(val), "Hold9"
  val = random:k(0, 1.999)
  chnset int(val), "Acc9"
  val = random:k(24, 72.999)
  chnset int(val), "Note10"
  val = random:k(0, 1.999)
  chnset int(val), "On10"
  val = random:k(0, 1.999)
  chnset int(val), "Hold10"
  val = random:k(0, 1.999)
  chnset int(val), "Acc10"
  val = random:k(24, 72.999)
  chnset int(val), "Note11"
  val = random:k(0, 1.999)
  chnset int(val), "On11"
  val = random:k(0, 1.999)
  chnset int(val), "Hold11"
  val = random:k(0, 1.999)
  chnset int(val), "Acc11"
  val = random:k(24, 72.999)
  chnset int(val), "Note12"
  val = random:k(0, 1.999)
  chnset int(val), "On12"
  val = random:k(0, 1.999)
  chnset int(val), "Hold12"
  val = random:k(0, 1.999)
  chnset int(val), "Acc12"
  val = random:k(24, 72.999)
  chnset int(val), "Note13"
  val = random:k(0, 1.999)
  chnset int(val), "On13"
  val = random:k(0, 1.999)
  chnset int(val), "Hold13"
  val = random:k(0, 1.999)
  chnset int(val), "Acc13"
  val = random:k(24, 72.999)
  chnset int(val), "Note14"
  val = random:k(0, 1.999)
  chnset int(val), "On14"
  val = random:k(0, 1.999)
  chnset int(val), "Hold14"
  val = random:k(0, 1.999)
  chnset int(val), "Acc14"
  val = random:k(24, 72.999)
  chnset int(val), "Note15"
  val = random:k(0, 1.999)
  chnset int(val), "On15"
  val = random:k(0, 1.999)
  chnset int(val), "Hold15"
  val = random:k(0, 1.999)
  chnset int(val), "Acc15"
  val = random:k(24, 72.999)
  chnset int(val), "Note16"
  val = random:k(0, 1.999)
  chnset int(val), "On16"
  val = random:k(0, 1.999)
  chnset int(val), "Hold16"
  val = random:k(0, 1.999)
  chnset int(val), "Acc16"
  // turnoff
endin

instr 100                           // clear all indicators except the first
  chnset 0, "Act2"
  chnset 0, "Act3"
  chnset 0, "Act4"
  chnset 0, "Act5"
  chnset 0, "Act6"
  chnset 0, "Act7"
  chnset 0, "Act8"
  chnset 0, "Act9"
  chnset 0, "Act10"
  chnset 0, "Act11"
  chnset 0, "Act12"
  chnset 0, "Act13"
  chnset 0, "Act14"
  chnset 0, "Act15"
  chnset 0, "Act16"
endin
</CsInstruments>
<CsScore>
i 1  0 40
i 99 0 0.1  // trigger a random sequence
</CsScore>
</CsoundSynthesizer>
