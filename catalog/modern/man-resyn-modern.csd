<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-resyn-modern.csd: Resynthesis from Partial Tracks
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

instr 1

  tracks:k = p4
  ain:a = diskin2:a("fox.wav", 1, 0, 1)
  fs1:f, fsi2:f pvsifd ain, 2048, 512, 1       // pvsifd analysis
  fst:f = partials(fs1, fsi2, 0.1, 1, 3, 500)  // partial tracking
  aout:a = resyn(fst, 1, 1.5, tracks, 1)       // resynthesis (up a 5th)
  outs aout, aout

endin
</CsInstruments>
<CsScore>
// sine

i 1 0 2.7 500
i 1 3 2.7 10  // non-linear filtering effect

e
</CsScore>
</CsoundSynthesizer>
