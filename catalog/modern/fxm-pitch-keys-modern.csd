<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-pitch-keys-modern.csd: Play a Voice on the Keyboard
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1025, 9, 0.5, 1, 0)  // HALF SINE WINDOW FUNCTION USED FOR AMPLITUDE ENVELOPING

gExp10@global:i = ftgen(0, 0, 129, -25, 0, 0.001, 128, 10.0) // table for exp slider

instr 10                                  // gui
  trig:k = metro(10)
  if (trig == 1) then

  gdlt@global:k init 0.394                // Grain size, 0.001 to 1
  gfeedback@global:k init 0.386           // Feedback, 0 to 1
  dry:k init 0                            // Dry signal level, 0 to 1
  gwet@global:k init 1                    // Wet signal level, 0 to 1
  att:k init 0.5                          // Attack time, 0 to 1
  gatt@global:k = tablei:k(att, gExp10, 1)

  rel:k init 0.5                          // Release time, 0 to 1
  grel@global:k = tablei:k(rel, gExp10, 1)

  gamp@global:k init 1                    // Output amplitude, 0 to 2
  endif

  // audio input
  gsigL@global:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  gsigR@global:a = gsigL
  outs gsigL * dry, gsigR * dry
endin

instr 1                                   // pitch shifter
  ioct:i = octmidinn(p4)

  // pitch bend
  SemitoneBendRange:i = 2                 // pitch bend range in semitones (will be defined further later) - suggestion - this could be controlled by an fltk counter
  imin:i = 0                              // equilibrium position
  imax:i = SemitoneBendRange * 0.0833333  // MAX PITCH DISPLACEMENT (IN oct FORMAT)
  bend:k init 0                           // PITCH BEND VARIABLE (IN oct FORMAT)
  koct:k = ioct + bend

  // MIDI input
  // output        opcode  channel | cc.number | min | max
  kdlt:k = 0                              // controller 1, 0 to 1
  trig:k = changed(kdlt)                  // IF THE VARIABLE 'kptr' CHANGES FROM ITS PREVIOUS VALUE,
  // I.E. IF THE MIDI SLIDER IS MOVED THEN THE VARIABLE ktrig WILL ASSUME THE VALUE '1', OTHERWISE IT WILL BE ZERO.
  kdlt = scale(kdlt, 1, 0.001)            // rescale variable

  if trig=1 then

  endif

  // set up function to modulate delay time variable and enveloping function
  iporttime:i = 0.1                       // portamento time
  kporttime:k = linseg:k(0, 0.001, iporttime, 1, iporttime) // create a ramping up function that will be used for portamento time
  kdlt = portk(gdlt, kporttime)           // apply portamento
  adlt:a = interp(kdlt)                   // create an interolated a-rate version of k-rate variable
  ratio:k = cpsoct(koct) / cpsoct(8)      // ratio of new freq to a declared base frequency (middle c)
  rate:k = (ratio - 1) / kdlt             // subtract 1/1 speed
  phase1:a = phasor:a(-rate)              // moving phase 1-0
  phase2:a = phasor:a(-rate, 0.5)         // moving phase 1-0 - phase offset by 180 degrees (.5 radians)
  gate1:a = tablei:a(phase1, 1, 1, 0, 1)  // window func =half sine
  gate2:a = tablei:a(phase2, 1, 1, 0, 1)  // window func =half sine

  // left channel
  ignore:a delayr 1                       // alloc delay line
  delsig1:a = deltap3(phase1 * adlt)      // variable tap
  GatedSig1:a = delsig1 * gate1           // gate 1st signal
  delayw gsigL + (GatedSig1 * gfeedback)  // write audio to the beginning of the delay buffer

  ignore delayr 1                         // alloc delay line
  delsig2:a = deltap3(phase2 * adlt)      // variable tap
  GatedSig2:a = delsig2 * gate2           // gate 2nd signal
  delayw gsigL + (GatedSig2 * gfeedback)  // write audio to the beginning of the delay buffer

  GatedMixL:a = (GatedSig1 + GatedSig2) * 0.5 // mix and attenuate

  // right channel
  ignore delayr 1                         // alloc delay line
  delsig3:a = deltap3(phase1 * adlt)      // variable tap
  GatedSig3:a = delsig3 * gate1           // gate 1st signal
  delayw gsigR + (GatedSig3 * gfeedback)  // write audio to the beginning of the delay buffer

  ignore delayr 1                         // alloc delay line
  delsig4:a = deltap3(phase2 * adlt)      // variable tap
  GatedSig4:a = delsig4 * gate2           // gate 2nd signal
  delayw gsigR + (GatedSig4 * gfeedback)  // write audio to the beginning of the delay buffer

  GatedMixR:a = (GatedSig3 + GatedSig4) * 0.5 // mix and attenuate

  att:i = i(gatt)                         // convert attack and release controls to i-rate and make available at i-time by using init
  rel:i = i(grel)                         // convert attack and release controls to i-rate and make available at i-time by using init

  env:k = expsegr:k(0.001, att, 1, rel, 0.001) // amplitude envelope is created
  outs GatedMixL * env * gwet * gamp, GatedMixR * env * gwet * gamp
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 10 0 14  // GUI AND AUDIO INPUTS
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
