<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-shaker-modern.csd: Shaker
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label    | width | height | x | y

// buttons     on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 0      // Shake!

// value display boxes label  | width | height | x |  y

// sliders                     min | max    | exp | type |   disp     | width | height | x   | y
gamp@global:k init 0.2      // Amplitude, 0 to 1
gfreq@global:k init 1       // Frequency, .5 to 20000
gbeans@global:k init 30     // Number of Beans, 1 to 500
gdamp@global:k init 0.99    // Damping, 0.98 to 1
gdecay@global:k init 0      // Decay Time (i-rate), 0 to 1
goutgain@global:k init 0.5  // Output Gain, 0 to 10
// counters       min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gtimes@global:k init 5      // Number of Shakes, 0 to 50
// set initial values of fltk valuators
// value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1
  kSwitch:k = changed(gdecay) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then
  reinit BEGIN
  endif
BEGIN:
  ashaker:a = shaker(gamp, gfreq, gbeans, gdamp, gtimes, i(gdecay))
  rireturn
  outs (ashaker * goutgain) * 2.3, (ashaker * goutgain) * 2.3
endin
</CsInstruments>
<CsScore>
i 1 0 1
i 1 1 1
i 1 2 1
i 1 3 1
i 1 4 1
i 1 5 1
i 1 6 1
i 1 7 1
</CsScore>
</CsoundSynthesizer>
