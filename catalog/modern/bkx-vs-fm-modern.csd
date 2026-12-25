<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-vs-fm-modern.csd: Virtual Sound: Simple FM
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

instr 1

  camp:i = p4                            // carrier amplitude (0-1)
  cfrq:i = p5                            // carrier freq(Hz)
  mfrq:i = p6                            // modulator freq(Hz)
  ndx:i = p7                             // modulation index

  // modulator
  mod:a = oscili:a(ndx * mfrq, mfrq, 1)  // modulator amp argument = imfrq * indx
  // e.g. if imfrq=1000 and indx =.5
  // then modulator amp= indx*imfrq=500
  // carrier
  car:a = oscili:a(camp, cfrq + mod, 1)  // amplitude argument = icamp
  // freq argument = icfrq + amod
  outall car
endin

instr 2

  camp:i = p4                            // carrier amp (0-1)
  frq:i = p5                             // nominal freq
  ipk:i = p6                             // carrier freq factor
  imk:i = p7                             // modulator freq factor
  ndx:i = p8                             // modulation index

  aout:a = foscili(camp, frq, ipk, imk, ndx, 1)
  outall aout
endin
</CsInstruments>
<CsScore>
// fm.sco
//      start dur car amp car frq  mod frq mod indx
i 1 0 2.9 .854 1000 3 10
i 1 3 .   .854 1000 3 30
i 1 6 .   .854 1000 3 50
i 1 9 .   .854 1000 3 1000

//p1 p2 p3  p4   p5   p6 p7   p8
i 2  12 2.9 .854 1000 1  .003 10
i 2  15 .   .854 1000 1  .003 30
i 2  18 .   .854 1000 1  .003 50
i 2  21 .   .854 1000 1  .003 1000
</CsScore>
</CsoundSynthesizer>
