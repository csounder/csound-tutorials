<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 907-modern.csd: Tutorial 7: Rates
// Matt Ingalls. From The Csound Book, CD-ROM chapter 9. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Buzz@global:i = ftgen(1, 0, 8192, 10, 1, 1, 1, 1, 1, 1)  // buzz wave
Pan@global:i  = ftgen(2, 0, 512, 9, .5, 1, 0)  // half a sine wave for panning

instr 907
  // i-rate: once, when the note starts
  cps:i = 300
  // k-rate: once in every control period. half a sine, twice a second, for panning
  kleft:k = oscili:k(0.5, 2, 2)
  kright:k = oscili:k(0.5, 2, 2, 0.5)  // starts in the middle of the table
  // a-rate: once for every sample
  aleft:a = oscili:a(kleft, cps, 1)
  aright:a = oscili:a(kright, cps, 1)
  env:k = linseg:k(0, 0.02, 1, p3 - 0.04, 1, 0.02, 0)
  outch 1, aleft * env, 2, aright * env
endin
</CsInstruments>
<CsScore>
//ins  strt  dur
i 907  0     8
</CsScore>
</CsoundSynthesizer>
