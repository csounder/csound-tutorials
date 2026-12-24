<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-babo-modern.csd: Ball in a Box
// Nicola Bernardini. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Written by Nicola Bernardini

// minimal babo instrument
instr 1
  ix:i = p4     // x position of source
  iy:i = p5     // y position of source
  iz:i = p6     // z position of source
  xsize:i = p7  // width of the resonator
  ysize:i = p8  // depth of the resonator
  zsize:i = p9  // height of the resonator

  input:a = soundin("beats.wav")

  al:a, ar:a babo input * 0.7, ix, iy, iz, xsize, ysize, zsize

  outs al * 0.89, ar * 0.89
endin
</CsInstruments>
<CsScore>
// Written by Nicola Bernardini
// simple babo usage:
// p4 : x position of source
// p5 : y position of source
// p6 : z position of source
// p7     : width  of the resonator
// p8     : depth  of the resonator
// p9 : height of the resonator
i 1 0 20 6 4 3 14.39 11.86 10
// ||||||| ++++++++++++++: optimal room dims according to
// ||||||| Milner and Bernard JASA 85(2), 1989
// +++++++++: source position
e
</CsScore>
</CsoundSynthesizer>
