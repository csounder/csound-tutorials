<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-atone-hp-modern.csd: atone: A Gentle Highpass
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// label  | width | height | x | y

// switches                          on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                            // On/Off

// value display boxes   label  | width | height | x | y

// counters        min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gskip@global:k init 0                             // Initialisation 0-On 1-Off, 0 to 1

// sliders                    min | max | exp | type |  disp | width | height | x | y
gkhp@global:k init 2500                           // Filter Cutoff, 20 to 20000
ggain@global:k init 1                             // Output Amplitude Scaling, 0 to 1

// set initial values of fltk valuators
// value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code

instr 1
  if gOnOff=0 then                                // IF On/Off SWITCH IS SET TO 'OFF'...
  turnoff                                         // turn this instrument off
  endif                                           // end of conditional branching
  porttime:k = linseg:k(0, 0.001, 0.005, 1, 0.005) // create a variable function that rapidly ramps up to a set value
  khp:k = portk(gkhp, porttime)                   // smooth movement of slider variable
  // outputs opcode file           | speed | inskip | looping (0=off 1=on)
  sigL:a, sigR:a diskin2 "Seashore.wav", 1, 0, 1  // generate 2 audio signals from a stereo sound file
  kSwitch:k = changed(gskip)                      // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                               // if i-rate variable change trigger is '1'...
  reinit START                                    // begin a reinitialisation pass from label 'start'
  endif
START:
  // itrigger | imintim | imaxnum | iinsnum | iwhen | idur (-1 means a note of infinite duration)
  schedkwhen kSwitch, 0, 0, 2, 0, -1              // RESTART INSTRUMENT 2 WITH A SUSTAINED (HELD) NOTE WHENEVER kSwitch=1
  resL:a = atone(sigL, khp, i(gskip))
  resR:a = atone(sigR, khp, i(gskip))
  rireturn                                        // return from reinitialisation pass to performance time passes
  outs (resL * ggain) * 2.8, (resR * ggain) * 2.8 // SEND FILTER OUTPUT TO THE AUDIO OUTPUTS, RESCALE USING SLIDER VARIABLE gkgain
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
