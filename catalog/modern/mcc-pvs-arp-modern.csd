<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-pvs-arp-modern.csd: Pick One Bin
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label    | width | height | x | y

// switches                              on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                        // On/Off

// value display boxes  label | width | height | x | y

// sliders                   min   | max | exp | type |    disp   | width | height | x  | y
gdepth@global:k init 0.95                     // Depth, 0 to 1
ggain@global:k init 1                         // Gain, 0 to 20
gLFOdepth@global:k init 0.1                   // LFO Depth, 0 to .5
gLFOoffset@global:k init 0.11                 // LFO Offset, 0 to 1
gLFOspeed@global:k init 0.17                  // LFO Speed, .001 to 2000
// general_text_settings   size | font |  align | red | green | blue

// flbutbank  type | numx | numy | width | height | x | y | opcode
gLFOfn@global:k init 1
ginput@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes     type | font | size | width | height | x |  y

// set initial values for sliders  |value | handle

// instructions and info panel                 width | height | x | y
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gsine@global:i = ftgen(1, 0, 65536, 10, 1)    // sine wave
gtri@global:i = ftgen(2, 0, 65536, 7, 0, 16384, 1, 32768, -1, 16384, 0) // triangle wave
grampdn@global:i = ftgen(3, 0, 65536, 7, 1, 65536, -1) // ramp down
grampup@global:i = ftgen(4, 0, 65536, 7, -1, 65536, 1) // ramp up
gsquare@global:i = ftgen(5, 0, 65536, 7, 1, 32768, 1, 0, -1, 32768, -1) // square
instr 1                                       // (always on - see score) plays file and senses fader movement and restarts instr 2 for i-rate controllers
  if gOnOff=0 then                            // IF On/Off SWITCH IS SET TO 'Off'
  turnoff                                     // turn this instrument
  endif                                       // end of conditional branching
  if ginput=0 then                            // IF 'INPUT' SWITCH IS SET TO 'Live Input' THEN IMPLEMENT THE NEXT LINE OF CODE
  aL:a = diskin2:a("AndItsAll.wav", 1, 0, 1)  // read a stored audio file from the hard drive
  aR:a = aL
  elseif ginput=1 then                        // IF 'INPUT' SWITCH IS SET TO 'Voice' THEN IMPLEMENT THE NEXT LINE OF CODE
  // output  opcode  file_path       | speed | inskip | wraparound (1=on)
  aL = diskin2:a("loop.wav", 1, 0, 1)         // read a stored audio file from the hard drive
  aR = aL                                     // mono input file so duplicate audio in right channel
  else                                        // if 'input' switch is not set to 'stored file' then implement the next line of code
  // output  opcode  file_path       | speed | inskip | wraparound (1=on)
  aL, aR diskin2 "Songpan.wav", 1, 0, 1       // read a stored audio file from the hard drive
  endif                                       // end of 'if'...'then' branching
  fsig1L:f = pvsanal(aL, 1024, 256, 1024, 1)  // analyse the audio signal that was created in instrument 1
  fsig1R:f = pvsanal(aR, 1024, 256, 1024, 1)  // analyse the audio signal that was created in instrument 1
  kSwitch:k = changed(gLFOfn)                 // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                           // if i-rate variable change trigger is '1'...
  reinit START                                // begin a reinitialisation pass from label 'start'
  endif                                       // end of conditional branching
START:                                        // label
  if gLFOfn <= 4 then
  bin:k = oscili:k(gLFOdepth, gLFOspeed, i(gLFOfn) + 1)
  elseif gLFOfn=5 then
  bin = randomh:k(-gLFOdepth, gLFOdepth, gLFOspeed)
  endif
  bin = bin + gLFOoffset
  bin = limit:k(bin, 0, 1)
  rireturn                                    // return from reinitialisation pass to performance time passes
  fsig2L:f = pvsarp(fsig1L, bin, gdepth, ggain)
  fsig2R:f = pvsarp(fsig1R, bin, gdepth, ggain)
  resynL:a = pvsynth(fsig2L)                  // resynthesize the f-signal as an audio signal
  resynR:a = pvsynth(fsig2R)                  // resynthesize the f-signal as an audio signal
  outs resynL * 2.3, resynR * 2.3             // send the rescaled, resynthesized signal to the audio outputs
endin
</CsInstruments>
<CsScore>
i 1 0 36  // INSTRUMENT 1 PLAYS FOR 1 HOUR
</CsScore>
</CsoundSynthesizer>
