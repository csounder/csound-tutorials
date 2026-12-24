<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-gen40-modern.csd: Draw Your Own Chance
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16, -7, 1, 4, 0, 8, 0, 4, 1)  // distrubution using GEN07
Tab2@global:i = ftgen(2, 0, 16384, 40, 1)  // GEN40 is to be used with cuserrnd
Tab3@global:i = ftgen(3, 0, 8192, 10, 1)  // sine

instr 1  // every run time same values

  user:k = cuserrnd:k(0, 100, 1)
  sig:a = poscil:a(0.5, 220 + user, 3)
  outs sig, sig
endin

instr 2  // every run time different values

  seed 0
  user:k = cuserrnd:k(0, 100, 1)
  sig:a = poscil:a(0.5, 220 + user, 3)
  outs sig, sig
endin
</CsInstruments>
<CsScore>
i 1 0 2
i 2 3 2
e
</CsScore>
</CsoundSynthesizer>
