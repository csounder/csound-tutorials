<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-trscale-modern.csd: Scale the Partials
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1

  kpitch:k = p4
  ain:a = diskin2:a("fox.wav", 1)
  fs1:f, fsi2:f pvsifd ain, 2048, 512, 1         // ifd analysis
  fst:f = partials(fs1, fsi2, 0.003, 1, 3, 500)  // partial tracking
  fscl:f = trscale(fst, kpitch)                  // frequency scale
  aout:a = tradsyn(fscl, 1, 1, 500, 1)           // resynthesis
  outs aout, aout

endin
</CsInstruments>
<CsScore>
i 1 0 3 1.5  // up a 5th
i 1 3 3 3  // two octaves higher
e
</CsScore>
</CsoundSynthesizer>
