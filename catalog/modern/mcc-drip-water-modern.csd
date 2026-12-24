<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-drip-water-modern.csd: Dripping Water
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label       | width | height | x | y

// buttons                                                       on | off | type | width | height | x | y | opcode | ins | starttim |  dur
g1Drip@global:k init 0       // Single Drip
gOnOff@global:k init 1       // Turn the Tap On/Off

// value display boxes  width | height | x | y

// sliders               min  |  max  |  exp | type | disp       | width | height | x | y
gamp@global:k init 0.2       // Amplitude, 0 to 1
gdettack@global:k init 0.01  // idettack (i-rate), .001 to 1
gnum@global:k init 10        // Number of Drips (i-rate), .0001 to 100
gdamp@global:k init 0        // Damping (i-rate), 0 to 2
gmaxshake@global:k init 0    // Energy Feedback (i-rate), 0 to 1
gfreq@global:k init 450      // Main Resonant Frequency (i-rate), 200 to 8000
gfreq1@global:k init 600     // 1st Resonant Frequency (i-rate), 200 to 8000
gfreq2@global:k init 750     // 2nd Resonant Frequency (i-rate), 200 to 8000
gtimedelta@global:k init 0.5 // Drip Speed (i-rate), 2 to .1
// set initial values of fltk valuators
// value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1                      // triggers recurrent dripping
  // sense fltk on/off switch
  if gOnOff=0 then
  turnoff
  endif
  // ktrigger, kmintim,    kmaxnum, kinsnum, kwhen, kdur
  schedkwhen 1, gtimedelta, 0, 2, 0, -1
endin

instr 2                      // dripwater instrument
  adripwater:a = dripwater(gamp, i(gdettack), i(gnum), i(gdamp), i(gmaxshake), i(gfreq), i(gfreq1), i(gfreq2))
  outs adripwater, adripwater
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
