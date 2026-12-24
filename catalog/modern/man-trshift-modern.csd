<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-trshift-modern.csd: Shift the Partials
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // sine

instr 1

  psft:k = p4
  ain:a = diskin2:a("fox.wav", 1)
  fs1:f, fsi2:f pvsifd ain, 2048, 512, 1         // ifd analysis
  fst:f = partials(fs1, fsi2, 0.003, 1, 3, 500)  // partial tracking
  fscl:f = trshift(fst, psft)                    // frequency shift
  aout:a = tradsyn(fscl, 1, 1, 500, 1)           // resynthesis
  outs aout * 2.2, aout * 2.2

endin
</CsInstruments>
<CsScore>
i 1 0 3 150  // adds 150Hz to all tracks
i 1 + 3 500  // adds 500Hz to all tracks
e
</CsScore>
</CsoundSynthesizer>
