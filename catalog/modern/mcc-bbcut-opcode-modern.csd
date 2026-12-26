<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-bbcut-opcode-modern.csd: bbcut
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 524289, -1, "loop.wav", 0, 4, 1)

// fltk interface code
// label   | width | height | x | y

// switches                                      on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                       // On/Off

// counters      min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gsubdiv@global:k init 8                      // Sub-division, 1 to 512
gbarlen@global:k init 2                      // Bar length, 1 to 16
gphrase@global:k init 8                      // Phrase, .1 to 512
grepeats@global:k init 2                     // Repeats, 1 to 32
gstutspd@global:k init 4                     // Stutter speed, 1 to 32
gstutchnc@global:k init 1                    // Stutter chance, 0 to 1
gBPM@global:k init 110                       // BPM, 20 to 500
gfltdiv@global:k init 1                      // Filter division, 1 to 16
// sliders                  min | max | exp | type | disp  | width | height | x   | y
gDry@global:k init 0.5                       // Dry signal gain, 0 to 1
gWet@global:k init 0.5                       // BB cut signal gain, 0 to 1
gFltMix@global:k init 0.9                    // Filter mix, 0 to 1
gkbw@global:k init 0.3                       // Bandwidth, 0.01 to 10
gcfmin@global:k init 400                     // , 50 to 10000
gcfmax@global:k init 5000                    // Cutoff frequency, 50 to 10000
gi_h@global:k init 1                         // Interpolate<=>S&H, 0 to 1
// general_text_settings   size | font |  align | red | green | blue
// flbutbank  type | numx | numy | width | height | x | y | opcode
ginput@global:k init 1
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// set initial values for sliders  |value | handle

// instructions and info panel                 width | height | x | y

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1
  if gOnOff=0 then                           // IF On/Off SWITCH IS SET TO 'OFF'...
  turnoff                                    // turn this instrument off
  endif                                      // end of conditional branching
  numbar:i = 2                               // number of bars in the input sound file
  BarPS:k = gBPM / 240                       // derive bars per second
  kSwitch:k = changed(gBPM, grepeats, gphrase, gstutspd, gstutchnc, gbarlen, gsubdiv, ginput, gfltdiv) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                          // if i-rate variable change trigger is '1'...
  reinit UPDATE                              // begin a reinitialisation pass from label 'update'
  endif
UPDATE:
  if ginput == 1 then                        // if 'input' switch is set to 'stored file' then implement the next line of code
  ifn:i = 1                                  // function table
  ptr:a = phasor:a(BarPS / numbar)           // create a moving phase value
  ain:a = tablei:a(ptr * nsamp(ifn), ifn)    // read audio from table
  else                                       // if 'input' switch is not set to 'stored file' then implement the next line of code
  ain = diskin2:a("fox.wav", 1, 0, 1)        // the live input
  ignore:a = ain
  endif                                      // end of 'if'...'then' branching
  // output  opcode input |   bpm      | subdivision | bar_length | phrase_length | num.of_repeats | stutter_speed | stutter_chance
  bbcutL:a = bbcutm(ain, i(gBPM) / 60, i(gsubdiv), i(gbarlen), i(gphrase), i(grepeats), i(gstutspd), i(gstutchnc))
  bbcutR:a = bbcutm(ain, i(gBPM) / 60, i(gsubdiv), i(gbarlen), i(gphrase), i(grepeats), i(gstutspd), i(gstutchnc))
  // bbcutm IS THE MONO VERSION OF THE BREAK BEAT CUTTER
  // filter
  freq:k = (BarPS * gfltdiv) / numbar        // frequency with which new filter cutoff values are generated ;left channel
  rireturn                                   // return from reinitialisation pass to performance time passes
  cf1h:k = randomh:k(gcfmin, gcfmax, freq)   // sample and hold random frequency values ;left channel
  cf1i:k = lineto(cf1h, 1 / freq)            // interpolate values ;left channel
  cf1:k = ntrpol:k(cf1i, cf1h, gi_h)         // crossfade between interpolating and sample and hold type random values ;left channel
  bbFltL:a = reson(bbcutL, cf1, cf1 * gkbw, 2) // band-pass filter ;left channel
  bbMixL:a = ntrpol:a(bbcutL, bbFltL, gFltMix) // crossfade between unfiltered and filter audio signal ;left channel
  cf2h:k = randomh:k(gcfmin, gcfmax, freq)   // sample and hold random frequency values ;right channel
  cf2i:k = lineto(cf2h, 1 / freq)            // interpolate values ;right channel
  cf2:k = ntrpol:k(cf2i, cf2h, gi_h)         // crossfade between interpolating and sample and hold type random values ;right channel
  bbFltR:a = reson(bbcutR, cf2, cf2 * gkbw, 2) // band-pass filter ;right channel
  bbMixR:a = ntrpol:a(bbcutR, bbFltR, gFltMix) // crossfade between unfiltered and filter audio signal ;right channel
  mixL:a = sum:a(ain * gDry, bbMixL * gWet)  // sum and mix dry signal and bbcut signal (left channel)
  mixR:a = sum:a(ain * gDry, bbMixR * gWet)  // sum and mix dry signal and bbcut signal (right channel)
  outs mixL * 0.44, mixR * 0.44              // send audio to outputs
endin
</CsInstruments>
<CsScore>
// Function_table_number | init_time | table_size | gen_routine | file_path | inskip | format | channel

i 1 0 14
</CsScore>
</CsoundSynthesizer>
