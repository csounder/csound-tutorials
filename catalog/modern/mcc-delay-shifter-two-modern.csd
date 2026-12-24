<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-delay-shifter-two-modern.csd: The Delay as Pitch Shifter, Finished
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label             | width | height | x | y

// switches                                               on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                    // On/Off

// general_text_settings   size | font |  align | red | green | blue

// button banks     type | numx | numy | width | height | x | y | opcode
ginput@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// value_display_boxes  width | height | x | y

// sliders                    min | max | exp | type |   disp    | width | height | x | y
gtrans@global:k init 0                    // Transposition (semitones), -24 to 24
gdlt@global:k init 0.05                   // Delay Time, 0.01 to 2
gkFB@global:k init 0                      // Feedback (Type 1), 0 to 0.99
gFB2@global:k init 0                      // Feedback (Type 2), 0 to 0.99
gDryGain@global:k init 0                  // Dry Gain, 0 to 1
gWetGain@global:k init 1                  // Wet Gain, 0 to 1
// counters      min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gtrans init 0                             // Transposition, -24 to 24
// set_initial_values  value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
ghalfsine@global:i = ftgen(0, 0, 1025, 9, 0.5, 1, 0) // half sine window function used for amplitude enveloping
gsigL@global:a, gsigR@global:a init 0
opcode PitchShifterDelay(ain:a, trans:k, kdlt:k, kFB:k, FB2:k, maxdlt:i):a
  // setksmps 1   ;UDO ksmps CAN BE SET INDEPENDENTLY OF GLOBAL ksmps
  halfsine:i = ftgen(0, 0, 1025, 9, 0.5, 1, 0) // half sine window function used for amplitude enveloping
  octfract:k = trans / 12                 // transposition as fraction of an octave
  ratio:k = octave(octfract)              // ratio to produce pitch shift
  rate:k = (ratio - 1) / kdlt             // subtract 1/1 speed
  phase1:a = phasor:a(-rate)              // moving phase 1-0
  phase2:a = phasor:a(-rate, 0.5)         // moving phase 1-0 - phase offset by 180 degrees (.5 radians)
  gate1:a = tablei:a(phase1, halfsine, 1, 0, 1) // window func =half sine
  gate2:a = tablei:a(phase2, halfsine, 1, 0, 1) // window func =half sine
  adlt:a = interp(kdlt)                   // CREATE A RATE (INTERPOLATED FROM K-RATE) VERSION OF kdlt
  aout:a init 0                           // initialise output audio signal (needed for feedback signal (method 2))
  buffer:a delayr maxdlt                  // declare delay buffer
  delsig1:a = deltap3(phase1 * adlt)      // variable tap
  GatedSig1:a = delsig1 * gate1
  delayw ain + (GatedSig1 * kFB) + (aout * FB2) // WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB
  buffer delayr maxdlt                    // declare delay buffer
  delsig2:a = deltap3(phase2 * adlt)      // variable tap
  GatedSig2:a = delsig2 * gate2
  delayw ain + (GatedSig2 * kFB) + (aout * FB2) // WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB
  aout = (GatedSig1 + GatedSig2) * 0.5
  aout = dcblock2(aout)                   // remove DC offset (DC offset can sometimes be a problem when both feedbacks are combined)
  xout aout                               // sum and rescale pitch shifter outputs (left channel)
endop
instr SourceSound
  if ginput=0 then                        // ...if input is sound file
  // ensure sound file always begins at the beginning each time a new chord is begun
  kactive:k = active:k(1)                 // sense number of active MIDI notes
  kreset:k = trigger(kactive, 0.5, 0)     // if this is the first note of a chord...
  if kreset == 1 then
  reinit reset                            // ...reinit
  endif
reset:
  gsigL, gsigR diskin2 "ClassicalGuitar.wav", 1, 0, 1 // ...read sound file
  rireturn
  else                                    // otherwise...
  gsigL = diskin2:a("fox.wav", 1, 0, 1)   // the live input
  gsigR = gsigL
  endif
endin

instr 1                                   // pitch shifter
  porttime:k = linseg:k(0, 0.001, 0.005)  // create a variable function that rapidly ramps up to a set value
  MIDIActiveValue:i = 1                   // if MIDI activated
  MIDIflag:i = (p4 > 0 ? 1 : 0)           // if fltk activated

  if MIDIflag == 1 then                   // if MIDI activated...
  num:i = (p4 > 0 ? p4 : 57)              // ...read in MIDI note number
  trans:k = num - 60                      // transposition in semitones about middle c (note number 60)
  else                                    // otherwise this must have been fltk activated and therefore...
  trans = portk(gtrans, porttime)         // ...smooth changes in slider variable
  endif
  env:a = linsegr:a(0, 0.02, 1, 0.1, 0)   // anti-click envelope
  sigL:a = gsigL * env                    // apply anti click envelope and create local audio variable for this instrument instance
  sigR:a = gsigR * env                    // " " " ...
  dlt:k = portk(gdlt, porttime * 100)     // smooth changes in slider variable
  // call the udo - once for each channel
  PSL:a = PitchShifterDelay(sigL, trans, dlt, gkFB, gFB2, 2)
  PSR:a = PitchShifterDelay(sigR, trans, dlt, gkFB, gFB2, 2)
  outL:a = ((PSL * gWetGain) + (sigL * gDryGain)) * env
  outR:a = ((PSR * gWetGain) + (sigR * gDryGain)) * env
  outs outL, outR                         // send audio to outputs
  if gOnOff=0 && MIDIflag=0 then          // sense fltk on/off switch
  turnoff                                 // turn this instrument off immediately
  endif                                   // end of conditional branching
endin
</CsInstruments>
<CsScore>
i "SourceSound" 0 36
// a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
