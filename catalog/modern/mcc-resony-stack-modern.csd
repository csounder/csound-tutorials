<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-resony-stack-modern.csd: resony: A Stack of Resonators
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label    | width | height | x | y

// switches                           on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                 // On (FLTK) / Off (MIDI)

// value display boxes   label     | width | height | x | y

// counters        min | max | STEP1 | STEP2 | type | width | height |  x  | y | opcode | ins | starttim | idur
gscl@global:k init 1                   // Scaling Mode, 0 to 2
gskip@global:k init 0                  // Initialisation 0-On 1-Off, 0 to 1
gnum@global:k init 10                  // Number of Filters, 1 to 80
gsep2@global:k init 12                 // Semitones, -48 to 48
// sliders                    min | max | exp | type |  disp | width | height | x   | y
gkbf@global:k init 1000                // Base Frequency, 20 to 20000
gkbw@global:k init 30                  // Bandwidth, .01 to 10000
ggain@global:k init 1                  // Output Gain, 0.0001 to 5
gsep@global:k init 1                   // Separation (ignored in 'hertz' mode), -11 to 11
// borders    itype, ifont, isize, iwidth, iheight, ix, iy

// general_text_settings   size | font |  align | red | green | blue
// button banks     type | numx | numy | width | height | x | y | opcode
gsepmode@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// set initial values of fltk valuators  value | handle

// text boxes                itype, ifont, isize, iwidth, iheight, ix, iy

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
// A UDO IS CREATED WHICH ENCAPSULATES THE MODIFICATIONS TO THE resony OPCODE DISCUSSED IN THIS EXAMPLE
opcode resony2(ain:a, kbf:k, kbw:k, num:i, sep:k, sepmode:i, scl:i, skip:i):a
  // IF 'Octaves (Total)' MODE SELECTED...
  if sepmode == 0 then
  rescale:i = divz:i(num, num - 1, 1)  // prevent error is number of filters = zero
  sep = sep * rescale                  // rescale separation
  // IF 'Hertz' MODE SELECTED...
  elseif sepmode == 1 then
  num = num + 1
  sep = num
  // IF 'Octaves (Adjacent)' MODE SELECTED...
  elseif sepmode == 2 then
  rescale = divz:i(num, num - 1, 1)    // prevent error is number of filters = zero
  sep = sep * rescale                  // rescale separation
  sep = sep * (num - 1)                // rescale separation interval according to the number of filters chosen
  sepmode = 0
  endif
  aout:a = resony(ain, kbf, kbw, num, sep, sepmode, scl, skip)
  xout aout
endop

instr 1
  porttime:k = linseg:k(0, 0.001, 0.005, 1, 0.005) // create a variable function that rapidly ramps up to a set value
  MIDIActiveValue:i = 1                // if MIDI activated
  iMIDIflag:i = (p4 > 0 ? 1 : 0)       // if fltk activated

  cps:i = (p4 > 0 ? cpsmidinn(p4) : 220) // read MIDI pitch values - this value can be mapped to grain density and/or pitch depending on the setting of the MIDI mapping switches
  kMIDIflag:k init iMIDIflag
  if gOnOff=0 && kMIDIflag=0 then      // sense fltk on/off switch & whether this is a MIDI note its status will be ignored
  turnoff                              // turnoff this instrument immediately
  endif                                // end of this conditional branch
  if kMIDIflag=1 then                  // if this is a MIDI activated note...
  kbf:k = cps                          // map MIDI note value to base frequency
  else                                 // otherwise...
  kbf = portk(gkbf, porttime)          // smooth movement of slider variable to create base frequency
  endif                                // end of this conditional branch
  sep:k = portk(gsep, porttime)        // smooth movement of slider variable
  // outputs opcode file           | speed | inskip | looping (0=off 1=on)
  sigL:a, sigR:a diskin2 "Seashore.wav", 1, 0, 1 // generate 2 audio signals from a stereo sound file (note the use of global variables)
  kSwitch:k = changed(gscl, gskip, gnum, gsepmode) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                    // if i-rate variable change trigger is '1'...
  reinit START                         // begin a reinitialisation pass from label 'start'
  endif
START:
  sepmode:i = i(gsepmode)
  num:i = i(gnum)
  scl:i = i(gscl)
  skip:i = i(gskip)
  // CALL resony2 UDO
  resL:a = resony2(sigL, kbf, gkbw, num, sep, sepmode, scl, skip)
  resR:a = resony2(sigR, kbf, gkbw, num, sep, sepmode, scl, skip)
  rireturn                             // return from reinitialisation pass to performance time passes
  outs resL * ggain, resR * ggain      // SEND FILTER OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE FLTK SLIDER VARIABLE gkgain
endin

instr UpdateWidgets
  trig1:k = changed(gsep)
  trig2:k = changed(gsep2)
endin
</CsInstruments>
<CsScore>
i "UpdateWidgets" 0 36  // UPDATE SEPARATION DISPLAY BOX
// a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
