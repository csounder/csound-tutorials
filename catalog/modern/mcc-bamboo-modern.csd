<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-bamboo-modern.csd: Bamboo
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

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
gdettack@global:k init 0.01 // idettack (i-rate), .001 to 1
gnum@global:k init 1.25    // Number of Bamboo Beads (i-rate), .0001 to 100
gdamp@global:k init 0      // Internal Damping (i-rate), -1 to .05
gmaxshake@global:k init 0  // Energy Feedback (i-rate), 0 to 1
gfreq@global:k init 2800   // Main Resonant Frequency (i-rate), 200 to 8000
gfreq1@global:k init 2240  // 1st Resonant Frequency (i-rate), 200 to 8000
gfreq2@global:k init 3360  // 2nd Resonant Frequency (i-rate), 200 to 8000
// set initial values of fltk valuators
// value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1
  ktrigger:k = changed(gdettack, gnum, gdamp, gmaxshake, gfreq, gfreq1, gfreq2)
  if ktrigger=1 then
  reinit UPDATE
  endif
UPDATE:
  abamboo:a = bamboo(gamp, i(gdettack), i(gnum), i(gdamp), i(gmaxshake), i(gfreq), i(gfreq1), i(gfreq2))
  rireturn
  outs abamboo, abamboo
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
