<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-exciter-modern.csd: Exciter
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label       | width | height | x | y

// buttons                           on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                       // On/Off
// general_text_settings   size | font |  align | red | green | blue
// flbutbank  type | numx | numy | width | height | x | y | iopcode | p1 | p2 | p3
gInput@global:k init 0
// general_text_settings   size | font |  align | red | green | blue
// text boxes     type | font | size | width | height | x | y

// value_display_boxes     width | height | x | y

// sliders                    min | max  | exp | type | disp     | width | height | x | y
gFreq@global:k init 3000                     // Frequency minimum, 20 to 20000
gCeil@global:k init 20000                    // Frequency maximum, 20 to 20000
gHarmonics@global:k init 10                  // Harmonics amount, 0.1 to 10
gBlend@global:k init 10                      // 2nd/3rd order harmonic blend, -10 to 10
gMix@global:k init 0.5                       // Dry/wet mix, 0 to 1
gGain@global:k init 1                        // Gain, 0 to 5
// set_initial_values  value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1999                                   // the end
  event_i "e", 0, 30
endin

instr 1
  // select input
  if gOnOff == 0 then
  turnoff
  endif
  if gInput == 0 then
  InL:a, InR:a diskin2 "ClassicalGuitar.wav", 1, 0, 1 // sound file
  else
  InL = diskin2:a("fox.wav", 1, 0, 1)        // the live input
  InR = InL
  endif
  // smooth parameter changes
  PortTime:k = linseg:k(0, 0.001, 0.02)      // a function that ramps up quickly to a held value
  Freq:k = portk(gFreq, PortTime)            // apply portamento smoothing
  kCeil:k = portk(gCeil, PortTime)           // apply portamento smoothing
  Harmonics:k = portk(gHarmonics, PortTime)  // apply portamento smoothing
  Blend:k = portk(gBlend, PortTime)          // apply portamento smoothing
  Mix:k = portk(gMix, PortTime)              // apply portamento smoothing
  kGain:k = portk(gGain, PortTime)           // apply portamento smoothing
  ExL:a = exciter(InL, Freq, kCeil, Harmonics, Blend) // 'excite' each channel
  ExR:a = exciter(InR, Freq, kCeil, Harmonics, Blend)
  aL:a = ntrpol:a(InL, ExL, Mix)             // create a dry wet mix of each channel
  aR:a = ntrpol:a(InR, ExR, Mix)
  outs aL * kGain, aR * kGain                // send to outputs. apply gain.
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
f 0 3631

i 1 0 14
</CsScore>
</CsoundSynthesizer>
