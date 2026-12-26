<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-fm-two-carriers-modern.csd: FM: One Modulator, Two Carriers
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsine@global:i = ftgen(0, 0, 4096, 10, 1)        // function table that stores a single cycle of a sine wave
gExp20000@global:i = ftgen(0, 0, 129, -25, 0, 20.0, 128, 20000.0) // tables for exp slider

instr 10                                         // gui
  trig:k = metro(10)
  if (trig == 1) then
  basefreq:k = 0.232959                          // Base frequency, 0 to 1
  gbasefreq@global:k = tablei:k(basefreq, gExp20000, 1)

  gindex@global:k init 3                         // Modulation index, 0 to 50
  gCar1Amp@global:k init 0.124                   // Carrier 1 amplitude, 0 to 1
  gCar2Amp@global:k init 0.124                   // Carrier 2 amplitude, 0 to 1
  gCar1Ratio@global:k init 0.125                 // Carrier 1 frequency, 0.125 to 20
  gCar2Ratio@global:k init 0.125                 // Carrier 2 frequency, 0.125 to 20
  gModRatio@global:k init 0.125                  // Modulator frequency, 0.125 to 20
  gGain@global:k init 0.7                        // Master gain, 0 to 1
  endif
endin

instr 1                                          // FM instrument
  if p4 != 0 then                                // MIDI
  oct:i = p4                                     // read oct value from MIDI input
  amp:i = p5                                     // READ midi-velocity-amp FROM MIDI INPUT
  Car1Amp:k = amp * gCar1Amp                     // SET AMPLITUDE TO RECEIVED p5 RECEIVED FROM INSTR 1 (I.E. MIDI VELOCITY) MULTIPLIED BY SLIDER gkCar1Amp.
  Car2Amp:k = amp * gCar2Amp                     // SET AMPLITUDE TO RECEIVED p5 RECEIVED FROM INSTR 1 (I.E. MIDI VELOCITY) MULTIPLIED BY SLIDER gkCar2Amp.
  index:k = amp * gindex
  // pitch bend
  SemitoneBendRange:i = 4                        // pitch bend range in semitones
  imin:i = 0                                     // equilibrium position
  imax:i = SemitoneBendRange * 0.0833333         // MAX PITCH DISPLACEMENT (IN oct FORMAT)
  bend:k = pchbend:k(imin, imax)                 // PITCH BEND VARIABLE (IN oct FORMAT)
  basefreq:k = cpsoct(oct + bend)                // set fundemental from MIDI
  else                                           // gui
  basefreq = gbasefreq
  Car1Amp = gCar1Amp                             // SET kCar1Amp TO SLIDER VALUE gkCar1Amp
  Car2Amp = gCar2Amp                             // SET kCar2Amp TO SLIDER VALUE gkCar2Amp
  index = gindex
  endif

  iporttime:i = 0.02                             // portamento time (to be applied to k-rate variables in order to implement damping)
  kporttime:k = linseg:k(0, 0.001, iporttime, 1, iporttime) // final variable will ramp up

  basefreq = portk(basefreq, kporttime)          // portamento applied
  index = portk(index, kporttime)                // portamento applied
  Car1Amp = portk(Car1Amp, kporttime)            // portamento applied
  Car2Amp = portk(Car2Amp, kporttime)            // portamento applied
  kGain:k = portk(gGain, kporttime)              // portamento applied

  peakdeviation:k = basefreq * index             // calcualate the peak deviation of the modulator from the values given for base frequency and the index of modulation

  AntiClick:a = linsegr:a(0, 0.001, 1, 0.01, 0)  // anti click envelope

  // output  opcode amplitude           |     frequency                        | function_table
  Modulator:a = oscili:a(peakdeviation, basefreq * gModRatio, gsine) // define the modulator waveform
  Carrier1:a = oscili:a(Car1Amp * AntiClick, (basefreq * gCar1Ratio) + Modulator, gsine) // define the carrier waveform (note how its frequency is modulated (through addition) by the audio output of the modulator waveform)
  Carrier2:a = oscili:a(Car2Amp * AntiClick, (basefreq * gCar2Ratio) + Modulator, gsine) // define the carrier waveform (note how its frequency is modulated (through addition) by the audio output of the modulator waveform)
  Mix:a = sum:a(Carrier1, Carrier2)
  outs (Mix * kGain) * 4.9, (Mix * kGain) * 4.9  // send the mixed audio output of the carrier waveforms to the outputs

  trig:k = metro(10)                             // create a repeating trigger signal
  if trig == 1 then

  endif
endin

instr 2                                          // init

endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 10 0   36  // GUI
i 2  0.1 0  // INIT
i 1  0   12
</CsScore>
</CsoundSynthesizer>
