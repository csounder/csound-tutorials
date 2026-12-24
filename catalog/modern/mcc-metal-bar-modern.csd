<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-metal-bar-modern.csd: A Metal Bar
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// label | width | height | x | y

// borders    type | font | size | width | height | x | y

// borders                                                                                                                                                   type | font | size | width | height | x | y

// text boxes      type | font | size | width | height | x | y

// buttons      on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1      // Note On/Off
gOnOff init 1               // Re-Strike
gHoldT30@global:k init 0    // Hold
gHoldHF@global:k init 0     // Hold
gx100@global:k init 1       // *100

// value display boxes label  | width | height | x |  y

// sliders                     min |   max   | exp | type |   disp    | width | height | x  | y
gkK@global:k init 130       // Stiffness (i-rate), 0.1 to 8000
gT30@global:k init 20       // 30 dB Decay time (i-rate), .1 to 30
gkb@global:k init 0.0775    // High Frequency Loss (i-rate), .00001 to 10
gpos@global:k init 0.837    // Strike Position Along Bar (i-rate), .004 to .996
gvel@global:k init 16000    // Normalised Strike Velocity (i-rate), 0 to 30000
gscan@global:k init 0.775   // Scanning Frequency (k-rate), 0 to 1
gwid@global:k init 0.0156   // Width of Strike (i-rate), 0.01 to 2
gOutGain@global:k init 0.6  // Output Gain, 0 to 5
// ;;;;;;;;;;;;;;;;;;boundary conditions
// GENERAL_TEXT_SETTINGS   isize, ifont, ialign, ired, igreen, iblue

// flbutbank  type | numx | numy | width | height | x | y | iopcode | p1 | p2 | p3
gbcL@global:k init 1
gbcR@global:k init 1
// GENERAL_TEXT_SETTINGS   isize, ifont, ialign, ired, igreen, iblue

// set initial values of fltk valuators
// value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code

instr 1
  // sense fltk on/off switch
  if gOnOff != 0 kgoto CONTINUE // if switch is *not* off, jump to 'continue' label, otherwise...
  turnoff                   // ...turn this instrument off immediately
CONTINUE:                   // 'continue' label
  kSwitch:k = changed(gkK, gT30, gkb, gpos, gvel, gwid, gHoldT30, gHoldHF, gx100) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then         // IF kSwitch=1, I.E. IF ANY OF THE ABOVE LISTED PARAMETERS HAVE CHANGED...
  reinit START              // ...perform an i-rate pass beginning from the given label
  endif                     // end of conditional branching
START:                      // a label
  porttime:k = linseg:k(0, 0.01, 0.1)
  ib:i = i(gHoldHF)=1 ? 0:i(gkb)
  T30:i = i(gHoldT30)=1 ? 3600:i(gT30)
  scan:k = portk(gscan, porttime)
  // left      | right     | stiffness | high-      |  scanning   | 30db   | strike   | strike   | width
  // boundary  | boundary  |           | -frequency |  speed      | decay  | position | velocity | of
  // condition | condition |           | loss       |             | time   |          |          | strike
  res:a = barmodel(gbcL + 1, gbcR + 1, i(gkK), ib, scan * gx100, T30, i(gpos), i(gvel), i(gwid))
  rireturn
  outs (res * gOutGain) * 3.1, (res * gOutGain) * 3.1 // send audio to outputs. rescale with varible from fltk 'output gain' slider
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
