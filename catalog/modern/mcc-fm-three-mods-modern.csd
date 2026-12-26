<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-fm-three-mods-modern.csd: FM: Three Modulators, One Carrier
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

  gindex1@global:k init 3                        // Modulation index 1, 0 to 50
  gindex2@global:k init 3                        // Modulation index 2, 0 to 50
  gindex3@global:k init 3                        // Modulation index 3, 0 to 50
  gCarRatio@global:k init 0.125                  // Carrier frequency, 0.125 to 20
  gMod1Ratio@global:k init 0.125                 // Modulator 1 frequency, 0.125 to 20
  gMod2Ratio@global:k init 0.125                 // Modulator 2 frequency, 0.125 to 20
  gMod3Ratio@global:k init 0.125                 // Modulator 3 frequency, 0.125 to 20
  gCarAmp@global:k init 0.6                      // Carrier amplitude, 0 to 1
  endif
endin

instr 1                                          // FM instrument
  if p4 != 0 then                                // MIDI
  oct:i = p4                                     // read oct value from MIDI input
  amp:i = p5                                     // READ midi-velocity-amp FROM MIDI INPUT
  CarAmp:k = amp * gCarAmp                       // SET AMPLITUDE TO RECEIVED p5 (I.E. MIDI VELOCITY) MULTIPLIED BY SLIDER "Carrier_Amplitude"
  index1:k = amp * gindex1
  index2:k = amp * gindex2
  // pitch bend
  SemitoneBendRange:i = 4                        // pitch bend range in semitones
  imin:i = 0                                     // equilibrium position
  imax:i = SemitoneBendRange * 0.0833333         // MAX PITCH DISPLACEMENT (IN oct FORMAT)
  bend:k = pchbend:k(imin, imax)                 // PITCH BEND VARIABLE (IN oct FORMAT)
  basefreq:k = cpsoct(oct + bend)                // set fundemental from MIDI
  else                                           // gui
  basefreq = gbasefreq                           // SET FUNDEMENTAL FROM GUI SLIDER "Base_Frequency"
  CarAmp = gCarAmp                               // SET kamp TO SLIDER VALUE "Carrier_Amplitude"
  index1 = gindex1
  index2 = gindex2
  endif

  iporttime:i = 0.02                             // portamento time (to be applied to k-rate variables in order to implement damping)
  kporttime:k = linseg:k(0, 0.001, iporttime, 1, iporttime) // final variable will ramp up

  basefreq = portk(basefreq, kporttime)          // portamento applied
  index1 = portk(index1, kporttime)              // portamento applied
  index2 = portk(index2, kporttime)              // portamento applied
  index3:k = portk(gindex3, kporttime)           // portamento applied
  CarAmp = portk(CarAmp, kporttime)              // portamento applied

  peakdeviation1:k = basefreq * index1           // calcualate the peak deviation of the modulator from the values given for base frequency and the index of modulation
  peakdeviation2:k = basefreq * index2           // calcualate the peak deviation of the modulator from the values given for base frequency and the index of modulation
  peakdeviation3:k = basefreq * index3           // calcualate the peak deviation of the modulator from the values given for base frequency and the index of modulation

  AntiClick:a = linsegr:a(0, 0.001, 1, 0.01, 0)  // anti click envelope

  // output  opcode amplitude         |     frequency                               | function_table
  Modulator1:a = oscili:a(peakdeviation1, basefreq * gMod1Ratio, gsine) // define the modulator waveform
  Modulator2:a = oscili:a(peakdeviation2, basefreq * gMod2Ratio, gsine) // define the modulator waveform
  Modulator3:a = oscili:a(peakdeviation3, basefreq * gMod3Ratio, gsine) // define the modulator waveform
  Carrier:a = oscili:a(CarAmp * AntiClick, (basefreq * gCarRatio) + Modulator1 + Modulator2 + Modulator3, gsine) // define the carrier waveform (note how its frequency is modulated (through addition) by the audio output of the modulator waveform)
  outs Carrier, Carrier                          // send the audio output of the carrier waveform *only* to the outputs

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
