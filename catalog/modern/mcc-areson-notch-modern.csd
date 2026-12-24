<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-areson-notch-modern.csd: areson: Take a Band Out
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label  | width | height | x | y

// switches                          on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                              // On/Off

// value display boxes   label  | width | height | x | y

// counters        min | max | STEP1 | STEP2 | type | width | height |  x  | y | opcode
gscl@global:k init 1                                // Scaling Mode, 0 to 2
gskip@global:k init 0                               // Initialisation 0-On 1-Off, 0 to 1
// sliders                    min | max | exp | type |  disp | width | height | x   | y
gkcf@global:k init 1200                             // Filter Centre Frequency, 20 to 20000
gkbw@global:k init 1500                             // Bandwidth, .1 to 10000
gamp@global:k init 1                                // Output Amplitude Scaling, 0 to 1
// set initial values of fltk valuators  value | handle

// text boxes                itype, ifont, isize, iwidth, iheight, ix, iy

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code

instr 1
  if gOnOff=0 then                                  // IF On/Off SWITCH IS SET TO 'OFF'...
  turnoff                                           // turn this instrument off
  endif                                             // end of conditional branching
  porttime:k = linseg:k(0, 0.001, 0.005, 1, 0.005)  // create a variable function that rapidly ramps up to a set value
  kcf:k = portk(gkcf, porttime)                     // smooth movement of slider variable
  kbw:k = portk(gkbw, porttime)                     // smooth movement of slider variable
  // outputs opcode file           | speed | inskip | looping (0=off 1=on)
  sigL:a, sigR:a diskin2 "Seashore.wav", 1, 0, 1    // generate 2 audio signals from a stereo sound file
  kSwitch:k = changed(gscl, gskip)                  // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                                 // if i-rate variable change trigger is '1'...
  reinit START                                      // begin a reinitialisation pass from label 'start'
  endif
START:
  resL:a = areson(sigL, kcf, kbw, i(gscl), i(gskip)) // filter each channel separately
  resR:a = areson(sigR, kcf, kbw, i(gscl), i(gskip)) // filter each channel separately
  rireturn                                          // return from reinitialisation pass to performance time passes
  outs resL * gamp, resR * gamp                     // SEND FILTER OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE FLTK SLIDER VARIABLE gkamp
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
