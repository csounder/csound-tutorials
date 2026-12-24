<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-rezzy-modes-modern.csd: rezzy: Low or High
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label  | width | height | x | y

// switches                          on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1               // On/Off

// value display boxes   label  | width | height | x | y

// counters        min | max | STEP1 | STEP2 | type | width | height | x  | y | opcode
gmode@global:k init 0                // Type, 0 to 1
gskip@global:k init 0                // Initialisation 0-On 1-Off, 0 to 1
// sliders                   min | max | exp | type | disp | width | height | x | y
gfco@global:k init 1200              // Filter Cutoff, 20 to 20000
gres@global:k init 20                // Resonance, 1 to 100
gamp@global:k init 1                 // Amplitude Rescaling, 0 to 1
// set initial values of fltk valuators
// value | handle

// text boxes       itype, ifont, isize, iwidth, iheight, ix, iy

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1
  trig:k = changed(gOnOff)
  if trig == 1 && gOnOff == 1 then
  schedkwhen trig, 0, 0, 2, 0, -1
  endif
endin

instr 2
  if gOnOff=0 then                   // IF On/Off SWITCH IS SET TO 'OFF'...
  turnoff                            // turn this instrument off
  endif                              // end of conditional branching
  porttime:k = linseg:k(0, 0.001, 0.005, 1, 0.005) // create a variable function that rapidly ramps up to a set value
  fco:k = portk(gfco, porttime)      // smooth movement of slider variable
  // outputs opcode file           | speed | inskip | looping (0=off 1=on)
  sigL:a, sigR:a diskin2 "Seashore.wav", 1, 0, 1 // generate 2 audio signals from a stereo sound file (note the use of global variables)
  kSwitch:k = changed(gmode, gskip)  // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                  // if i-rate variable change trigger is '1'...
  reinit START                       // begin a reinitialisation pass from label 'start'
  endif
START:
  resL:a = rezzy(sigL, fco, gres, i(gmode), i(gskip))
  resR:a = rezzy(sigR, fco, gres, i(gmode), i(gskip))
  rireturn                           // return from reinitialisation pass to performance time passes
  outs resL * gamp, resR * gamp      // SEND FILTER OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE FLTK SLIDER DERIVED VARIABLE gkamp
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
