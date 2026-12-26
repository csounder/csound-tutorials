<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-pvs-vocoder-modern.csd: A Spectral Vocoder
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label     | width | height | x | y

// borders    type | font | size | width | height | x | y

// switches                                              on | off | type | width | height | x  | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                           // On/Off
gswap@global:k init 0                            // Swap sources

// counters           min | max | STEP1 | STEP2 | type | width | height | x  | y | opcode
gcoefs@global:k init 80                          // Number of coefficients, 1 to 200
goctave@global:k init 0                          // Pitch rescaling: Octave, -3 to 3
gsemitone@global:k init 0                        // Pitch rescaling: Semitones, -12 to 12
gcents@global:k init 0                           // Pitch rescaling: Cents, -100 to 200
// value display boxes  label | width | height | x | y

// sliders                   min   | max | exp | type |  disp   | width | height | x  | y
gdepth@global:k init 1                           // Depth of Cross Synthesis, 0 to 1
ggain@global:k init 2                            // Gain, 0 to 50
gspeed1@global:k init 0.75                       // Speed 1, -2 to 2
gspeed2@global:k init -1                         // Speed 2, -2 to 2
grvb@global:k init 0.15                          // Reverb mix, 0 to 1
// general_text_settings   size | font |  align | red | green | blue

// button banks    type | numx | numy | width | height | x | y | opcode | ins | starttim | dur
ginput1@global:k init 0
ginput2@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes          type | font | size | width | height | x |  y

// set initial values for sliders  |value | handle

// instructions and info panel                 width | height | x | y
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gsendL@global:a init 0                           // global audio variable for reverb send left channel
gsendR@global:a init 0                           // global audio variable for reverb send right channel
instr 1
  if gOnOff=0 then                               // if on/off switch is off...
  turnoff                                        // turn this instrument off immediately
  endif                                          // end of this conditional branch
  porttime:k = linseg:k(0, 0.001, 0.05)          // a function that ramps up quick from zero to a held value is created that will be used as potamento time
  speed1:k = portk(gspeed1, porttime)            // apply portamento smoothing to the fltk slider variable
  speed2:k = portk(gspeed2, porttime)            // apply portamento smoothing to the fltk slider variable
  if ginput1=0 then                              // if first input option is chosen for 'amplitudes' source from the fltk button bank...
  a1L:a = diskin:a("loop.wav", speed1, 0, 1)     // ...read mono sound file-
  a1R:a = a1L                                    // -and copy the single audio channel from the mono sound file into the right hand channel for stereo compatibility
  elseif ginput1=1 then                          // or if 2nd input option has been chosen...
  a1L = diskin:a("AndItsAll.wav", speed1, 0, 1)  // ...read mono sound file-
  a1R = a1L                                      // -and copy the single audio channel from the mono sound file into the right hand channel for stereo compatibility
  else                                           // otherwise...
  a1L = diskin2:a("fox.wav", 1, 0, 1)            // the live input
  a1R = a1L                                      // -and copy into the right channel for stereo compatibility
  endif                                          // end of this conditional branch
  f1L:f = pvsanal(a1L, 1024, 256, 1024, 1)       // create an fsig streaming FFT analysis of the left audio channel
  f1R:f = pvsanal(a1R, 1024, 256, 1024, 1)       // create an fsig streaming FFT analysis of the right audio channel
  if ginput2=0 then                              // if first input option is chosen for 'frequencies' source from the fltk button bank...
  a2L:a, a2R:a diskin "SynthPad.wav", speed2, 0, 1 // read stereo sound file
  elseif ginput2=1 then                          // or if 2nd input option has been chosen...
  a2L, a2R diskin "ClassicalGuitar.wav", speed2, 0, 1 // read stereo sound file
  else                                           // otherwise
  a2L = diskin2:a("fox.wav", 1, 0, 1)            // the live input
  a2R = a2L                                      // -and copy into the right channel for stereo compatibility
  endif                                          // end of this conditional branch
  f2L:f = pvsanal(a2L, 1024, 256, 1024, 1)       // create an fsig streaming FFT analysis of the left audio channel
  f2R:f = pvsanal(a2R, 1024, 256, 1024, 1)       // create an fsig streaming FFT analysis of the right audio channel
  if gswap=0 then                                // if 'swap inputs' switch is deactivated...
  f3L:f = pvsvoc(f1L, f2L, gdepth, ggain, gcoefs) // perform vocoding between the two left channels with the sources the normal way around
  f3R:f = pvsvoc(f1R, f2R, gdepth, ggain, gcoefs) // perform vocoding between the two right channels with the sources the normal way around
  elseif gswap=1 then                            // otherwise if the 'swap inputs' switch is activated...
  f3L = pvsvoc(f2L, f1L, gdepth, ggain, gcoefs)  // perform vocoding between the two left channels with the sources swapped
  f3R = pvsvoc(f2R, f1R, gdepth, ggain, gcoefs)  // perform vocoding between the two right channels with the sources swapped
  endif                                          // end of this conditional branch
  scal:k = octave(goctave) * semitone(gsemitone) * cent(gcents) // derive pitch scaling ratio from octave, semitones and cents transpose settings
  f4L:f = pvscale(f3L, scal)                     // pitch rescale the left channel
  f4R:f = pvscale(f3R, scal)                     // pitch rescale the right channel
  // output  opcode  input
  resynL:a = pvsynth(f4L)                        // resynthesize the f-signal as an audio signal
  resynR:a = pvsynth(f4R)                        // resynthesize the f-signal as an audio signal
  outs resynL * (1 - grvb), resynR * (1 - grvb)  // send the resynthesized signal to the audio outputs
  gsendL = gsendL + resynL * grvb                // send some audio into the reverb left channel
  gsendR = gsendR + resynR * grvb                // send some audio into the reverb right channel
endin

instr 4
  RvbL:a, RvbR:a reverbsc gsendL, gsendR, 0.82, 8000 // create a stereo reverb signal
  outs RvbL, RvbR                                // send reverb to the outputs
  clear gsendL, gsendR                           // clear the reverb send channels
endin
</CsInstruments>
<CsScore>
i 4 0 36  // REVERB EFFECT IS ON FOR 1 HOUR
i 1 0 14
</CsScore>
</CsoundSynthesizer>
