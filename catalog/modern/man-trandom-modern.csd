<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-trandom-modern.csd: A New Number for Each Trigger
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

seed 0                                // every run time different values

instr 1

  kmin:k init 0                       // random number between 0 and 220
  kmax:k init 220
  trig:k = p4
  k1:k = trandom(trig, kmin, kmax)
  sig:a = poscil:a(0.4, 220 + k1, 1)  // if triggered, add random values to frequency
  outs sig, sig

endin
</CsInstruments>
<CsScore>
i 1 0 2 0  // not triggered
i 1 + 2 1  // triggered
e
</CsScore>
</CsoundSynthesizer>
