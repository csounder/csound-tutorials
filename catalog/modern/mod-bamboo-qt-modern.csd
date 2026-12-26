<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-bamboo-qt-modern.csd: Bamboo Wind Chime
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label       | width | height | x | y

// buttons     on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init -1    // Shake!

// value display boxes label  | width | height | x |  y

// sliders                     min | max    | exp | type |   disp     | width | height | x   | y
gamp@global:k init 0.6     // Amplitude, 0 to 1
gdettack@global:k init 0.01 // Detected attack, .001 to 1
gnum@global:k init 1.25    // Number of bamboo beads, .0001 to 100
gdamp@global:k init 0      // Internal damping, -1 to .05
gmaxshake@global:k init 0  // Energy feedback, 0 to 1
gfreq@global:k init 2800   // Main resonant frequency, 200 to 8000
gfreq1@global:k init 2240  // 1st resonant frequency, 200 to 8000
gfreq2@global:k init 3360  // 2nd resonant frequency, 200 to 8000
// set initial values of fltk valuators
// value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1
  abamboo:a = bamboo(gamp, i(gdettack), i(gnum), i(gdamp), i(gmaxshake), i(gfreq), i(gfreq1), i(gfreq2))
  outs abamboo, abamboo
endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
