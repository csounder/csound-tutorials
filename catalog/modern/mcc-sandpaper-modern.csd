<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-sandpaper-modern.csd: Sandpaper
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label       | width | height | x | y

// buttons     on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 0       // Scrape!

// value display boxes label  | width | height | x |  y

// sliders                     min   | max   | exp | type |   disp     | width | height | x   | y
gamp@global:k init 0.03      // Amplitude, 0 to 1
gdettack@global:k init 0.01  // idettack (i-rate), .001 to 1
gnum@global:k init 500       // Number of Particles (i-rate), .0001 to 1000
gdamp@global:k init -1       // Damping (i-rate), -5 to .05
gmaxshake@global:k init 0    // Energy Feedback (i-rate), 0 to 1
// set initial values of fltk valuators
// value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1
  kSwitch:k = changed(gamp, gdettack, gnum, gdamp, gmaxshake) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then
  reinit BEGIN
  endif
BEGIN:
  asandpaper:a = sandpaper(i(gamp), i(gdettack), i(gnum), i(gdamp), i(gmaxshake))
  rireturn
  outs asandpaper, asandpaper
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
