<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bel-xing-modern.csd: Xing
// Andrew Horner. From The Csound Catalog: Dr.B's Bela Collection. Modern (Csound 7) style.
// From the book Cooking with Csound by Horner and Ayers (A-R Editions): https://www.areditions.com/horner-cooking-with-csound-das018.html

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, -10, 1)

// Xing
// small Chinese bell struck with a metal rod
// coded by Andrew Horner
// Journal Audio Engineering Society, Vol.45, No.3, 1997 March

instr 1

  // p4 pitch in octave.pch
  // original pitch = A6
  // range  = C6 - C7
  // extended range = F4 - C7

  dur:i = p3
  freq:i = cpspch(p4)
  amp:i = p5
  norm:i = 32310

  aamp1:a = linseg:a(0, 0.001, 5200, 0.001, 800, 0.001, 3000, 0.0025, 1100, 0.002, 2800, 0.0015, 1500, 0.001, 2100, 0.011, 1600, 0.03, 1400, 0.95, 700, 1, 320, 1, 180, 1, 90, 1, 40, 1, 20, 1, 12, 1, 6, 1, 3, 1, 0, 1, 0)
  devamp1:k = linseg:k(0, 0.05, 0.3, dur - 0.05, 0)
  dev1:k = oscil:k(devamp1, 6.7, 1, 0.8)
  mp1:a = aamp1 * (1 + dev1)

  aamp2:a = linseg:a(0, 0.0009, 22000, 0.0005, 7300, 0.0009, 11000, 0.0004, 5500, 0.0006, 15000, 0.0004, 5500, 0.0008, 2200, 0.055, 7300, 0.02, 8500, 0.38, 5000, 0.5, 300, 0.5, 73, 0.5, 5., 5, 0, 1, 1)
  devamp2:k = linseg:k(0, 0.12, 0.5, dur - 0.12, 0)
  dev2:k = oscil:k(devamp2, 10.5, 1, 0)
  mp2:a = aamp2 * (1 + dev2)

  aamp3:a = linseg:a(0, 0.001, 3000, 0.001, 1000, 0.0017, 12000, 0.0013, 3700, 0.001, 12500, 0.0018, 3000, 0.0012, 1200, 0.001, 1400, 0.0017, 6000, 0.0023, 200, 0.001, 3000, 0.001, 1200, 0.0015, 8000, 0.001, 1800, 0.0015, 6000, 0.08, 1200, 0.2, 200, 0.2, 40, 0.2, 10, 0.4, 0, 1, 0)
  devamp3:k = linseg:k(0, 0.02, 0.8, dur - 0.02, 0)
  dev3:k = oscil:k(devamp3, 70, 1, 0)
  mp3:a = aamp3 * (1 + dev3)

  wt1:a = oscili:a(mp1, freq, 1)
  wt2:a = oscili:a(mp2, 2.7 * freq, 1)
  wt3:a = oscili:a(mp3, 4.95 * freq, 1)
  sig:a = wt1 + wt2 + wt3
  rel:k = linen:k(1, 0, dur, 0.06)
  sig = sig * rel * (amp / norm)

  outall sig / 32768

endin
</CsInstruments>
<CsScore>
i 1 0 10 10.09 30000
i 1 5 10 9.10
e
</CsScore>
</CsoundSynthesizer>
