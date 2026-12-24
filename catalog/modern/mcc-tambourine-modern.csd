<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-tambourine-modern.csd: Tambourine
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label        | width | height | x | y

// buttons                                 on | off | type | width | height | x | y | opcode | ins | starttim |  dur
gOnOff@global:k init 0       // Shake!
// value display boxes  width | height | x | y

// sliders                     min | max     | exp | type |   disp     | width | height | x  | y
gamp@global:k init 0.6       // Amplitude, 0 to 1
gdettack@global:k init 0.01  // idettack (i-rate), .001 to 1
gnum@global:k init 32        // Number of Timbrels (i-rate), .0001 to 100
gdamp@global:k init 0.47     // Damp (i-rate), 0 to .75
gmaxshake@global:k init 0    // Energy Feedback (i-rate), 0 to 1
gfreq@global:k init 2300     // Main Resonant Frequency (i-rate), 200 to 8000
gfreq1@global:k init 5600    // 1st Resonant Frequency (i-rate), 200 to 8000
gfreq2@global:k init 8100    // 2nd Resonant Frequency (i-rate), 200 to 8000
// set initial values of fltk valuators
// value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1
  kSwitch:k = changed(gamp, gdettack, gnum, gdamp, gmaxshake, gfreq, gfreq1, gfreq2) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then
  reinit BEGIN
  endif
BEGIN:
  atambourine:a = tambourine(gamp, i(gdettack), i(gnum), i(gdamp), i(gmaxshake), i(gfreq), i(gfreq1), i(gfreq2))
  rireturn
  outs atambourine * 0.67, atambourine * 0.67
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
