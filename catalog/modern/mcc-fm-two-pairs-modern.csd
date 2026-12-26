<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-fm-two-pairs-modern.csd: FM: Two Pairs, Slightly Out of Tune
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsine@global:i = ftgen(0, 0, 4096, 10, 1)    // function table that stores a single cycle of a sine wave
gExp20000@global:i = ftgen(0, 0, 129, -25, 0, 20.0, 128, 20000.0) // tables for exp slider

instr 10                                     // gui
  trig:k = metro(10)
  if (trig == 1) then
  basefreq:k = 0.232959                      // Base frequency, 0 to 1
  gbasefreq@global:k = tablei:k(basefreq, gExp20000, 1)

  gFTune1@global:k init 0                    // Fine: Tune 1, -100 to 100
  gFTune2@global:k init 0                    // Fine: Tune 2, -100 to 100
  gindex1@global:k init 3                    // Modulation: Index 1, 0 to 50
  gindex2@global:k init 3                    // Modulation: Index 2, 0 to 50
  gCar1Amp@global:k init 0.5                 // Carrier: Amplitude 1, 0 to 1
  gCar2Amp@global:k init 0.5                 // Carrier: Amplitude 2, 0 to 1
  gGain@global:k init 0.8                    // Master gain, 0 to 1
  gCar1Ratio@global:k init 0.125             // Carrier 1 frequency, 0.125 to 20
  gMod1Ratio@global:k init 0.125             // Modulator 1 frequency, 0.125 to 20
  gCar2Ratio@global:k init 0.125             // Carrier 2 frequency, 0.125 to 20
  gMod2Ratio@global:k init 0.125             // Modulator 2 frequency, 0.125 to 20
  endif
endin

instr 1                                      // FM instrument
  if p4 != 0 then                            // MIDI
  oct:i = p4                                 // read oct value from MIDI input
  amp:i = p5                                 // READ midi-velocity-amp FROM MIDI INPUT
  Car1Amp:k = amp * gCar1Amp                 // SET AMPLITUDE TO RECEIVED p5 RECEIVED FROM INSTR 1 (I.E. MIDI VELOCITY) MULTIPLIED BY SLIDER gkCar1Amp.
  Car2Amp:k = amp * gCar2Amp                 // SET AMPLITUDE TO RECEIVED p5 RECEIVED FROM INSTR 1 (I.E. MIDI VELOCITY) MULTIPLIED BY SLIDER gkCar2Amp.
  index1:k = amp * gindex1
  index2:k = amp * gindex2
  // pitch bend
  SemitoneBendRange:i = 4                    // pitch bend range in semitones
  imin:i = 0                                 // equilibrium position
  imax:i = SemitoneBendRange * 0.0833333     // MAX PITCH DISPLACEMENT (IN oct FORMAT)
  bend:k = pchbend:k(imin, imax)             // PITCH BEND VARIABLE (IN oct FORMAT)
  basefreq:k = cpsoct(oct + bend)            // set fundemental from MIDI
  else                                       // gui
  basefreq = gbasefreq
  Car1Amp = gCar1Amp                         // SET kCar1Amp TO SLIDER VALUE gkCar1Amp
  Car2Amp = gCar2Amp                         // SET kCar2Amp TO SLIDER VALUE gkCar2Amp
  index1 = gindex1
  index2 = gindex2
  endif

  iporttime:i = 0.02                         // portamento time (to be applied to k-rate variables in order to implement damping)
  kporttime:k = linseg:k(0, 0.001, iporttime, 1, iporttime) // final variable will ramp up

  basefreq = portk(basefreq, kporttime)      // portamento applied
  index1 = portk(index1, kporttime)          // portamento applied
  index2 = portk(index2, kporttime)          // portamento applied
  Car1Amp = portk(Car1Amp, kporttime)        // portamento applied
  Car2Amp = portk(Car2Amp, kporttime)        // portamento applied
  FTune1:k = portk(gFTune1, kporttime)       // portamento applied
  FTune2:k = portk(gFTune2, kporttime)       // portamento applied
  kGain:k = portk(gGain, kporttime)          // portamento applied

  Mltplier1:k = cpsoct(8 + (FTune1 * 0.001 * (5 / 6))) / cpsoct(8)
  Mltplier2:k = cpsoct(8 + (FTune2 * 0.001 * (5 / 6))) / cpsoct(8)

  peakdeviation1:k = basefreq * index1       // calcualate the peak deviation of the modulator from the values given for base frequency and the index of modulation
  peakdeviation2:k = basefreq * index2       // calcualate the peak deviation of the modulator from the values given for base frequency and the index of modulation

  AntiClick:a = linsegr:a(0, 0.001, 1, 0.01, 0) // anti click envelope

  // output  opcode amplitude            |     frequency                               | function_table
  Modulator1:a = oscili:a(peakdeviation1, basefreq * gMod1Ratio * Mltplier1, gsine) // define the modulator waveform
  Carrier1:a = oscili:a(Car1Amp * AntiClick, ((basefreq * gCar1Ratio) + Modulator1) * Mltplier1, gsine) // define the carrier waveform (note how its frequency is modulated (through addition) by the audio output of the modulator waveform)
  Modulator2:a = oscili:a(peakdeviation2, (basefreq * gMod2Ratio) * Mltplier2, gsine) // define the modulator waveform
  Carrier2:a = oscili:a(Car2Amp * AntiClick, ((basefreq * gCar2Ratio) + Modulator2) * Mltplier2, gsine) // define the carrier waveform (note how its frequency is modulated (through addition) by the audio output of the modulator waveform)
  Mix:a = sum:a(Carrier1, Carrier2)
  outs Mix * 0.5 * kGain, Mix * 0.5 * kGain  // send the audio output of the carriers to the outputs

  trig:k = metro(10)                         // create a repeating trigger signal
  if trig == 1 then

  endif
endin

instr 2                                      // init

endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 10 0   36  // GUI
i 2  0.1 0  // INIT
i 1  0   12
</CsScore>
</CsoundSynthesizer>
