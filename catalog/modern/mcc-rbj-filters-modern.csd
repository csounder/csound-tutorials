<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-rbj-filters-modern.csd: rbjeq: Six Filters from One Recipe
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label   | width | height | x | y

// value display boxes   label  | width | height | x | y

// counters           min | max | STEP1 | STEP2 | type | width | height | x |  y  | opcode
gskip@global:k init 0                              // Initialisation 0-On 1-Off, 0 to 1
// sliders                   min | max | exp | type |    disp | width | height | x | y
gSawFrq@global:k init 200                          // Sawtooth Frequency, 20 to 5000
gfco@global:k init 1200                            // Cutoff Frequency, 20 to 20000
glvl@global:k init 1                               // Gain, 0.001 to 16
gkQ@global:k init 0.1                              // Q, .0001 to 0.1
gkS@global:k init 1                                // Slope, 0 to 1
gamp@global:k init 0.4                             // Output Gain, 0 to 1
// general_text_settings   size | font |  align | red | green | blue

// button banks    type | numx | numy | width | height | x | y | opcode | ins | starttim | dur
gmode@global:k init 0
gOnOff@global:k init 2
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// set initial values of fltk valuators
// value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1
  if gOnOff=0 then                                 // IF On/Off SWITCH IS SET TO 'OFF'...
  turnoff                                          // turn this instrument off
  endif                                            // end of conditional branching
  porttime:k = linseg:k(0, 0.001, 0.005, 1, 0.005) // create a variable function that rapidly ramps up to a set value
  fco:k = portk(gfco, porttime)                    // smooth movement of slider variable
  SawFrq:k = portk(gSawFrq, porttime)              // smooth movement of slider variable
  if gOnOff == 1 then                              // if on/off radio selecter is 'sound file' ...
  gsigL@global:a, gsigR@global:a diskin2 "Seashore.wav", 1, 0, 1 // generate 2 audio signals from a stereo sound file (note the use of global variables)
  elseif gOnOff == 2 then                          // if on/off radio selecter is 'sawtooth' ...
  gsigL = vco2(1, SawFrq)                          // sawtooth wave
  gsigR = gsigL                                    // set right channel the same as left channel
  endif                                            // end of conditional branching
  kSwitch:k = changed(gmode, gskip)                // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                                // if i-rate variable change trigger is '1'...
  reinit START                                     // begin a reinitialisation pass from label 'start'
  endif
START:
  imode:i = (i(gmode) * 2) + i(gskip)              // mode parameter is a sum of 'filter mode' times 2, and initialisation skip value
  // mode values are: 0=resonant lowpass
  // 2=resonant highpass
  // 4=bandpass
  // 6=band-reject
  // 8=peaking EQ
  // 10=low shelf EQ
  // 12=high shelf EQ
  denorm gsigL, gsigR                              // add a small amount of noise to audio signals to prevent slow downs (on intel processors) if original audio signal is silent
  resL:a = rbjeq(gsigL, fco, glvl, gfco * gkQ, gkS, imode) // APPLY rbjeq TO BOTH CHANNELS OF AUDIO SIGNAL
  resR:a = rbjeq(gsigR, fco, glvl, gfco * gkQ, gkS, imode) // APPLY rbjeq TO BOTH CHANNELS OF AUDIO SIGNAL
  rireturn                                         // return from reinitialisation pass to performance time passes
  outs (resL * gamp) * 0.15, (resR * gamp) * 0.15  // send filter output to the audio outputs and multiply by output gain fltk slider variable
endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
