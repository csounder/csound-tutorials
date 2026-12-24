<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-trcross-modern.csd: Cross Two Sets of Partials
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1

  in1:a = diskin2:a("beats.wav", 1, 0, 1)
  in2:a = diskin2:a("fox.wav", 1)

  imode:i = p4
  fs1:f, fsi2:f pvsifd in1, 2048, 512, 1           // ifd analysis
  fst:f = partials(fs1, fsi2, 0.01, 1, 3, 500)     // partial tracking

  fs11:f, fsi12:f pvsifd in2, 2048, 512, 1         // ifd analysis (second input)
  fst1:f = partials(fs11, fsi12, 0.01, 1, 3, 500)  // partial tracking (second input

  fcr:f = trcross(fst, fst1, 1.05, 1, imode)       // cross-synthesis (mode 0 and mode 1)
  aout:a = tradsyn(fcr, 1, 1, 500, 1)              // resynthesis of tracks
  outs (aout * 3) * 0.87, (aout * 3) * 0.87

endin
</CsInstruments>
<CsScore>
i 1 0 3 0
i 1 5 3 1

e
</CsScore>
</CsoundSynthesizer>
