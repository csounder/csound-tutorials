<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// comajuncosas-analogpad1-modern.csd: FM Pad through a Bank of Waveshapers
// Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8193, 13, 1, 1, 0, 6, -2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
Tab3@global:i = ftgen(3, 0, 8193, 13, 1, 1, 0, 0, 0, -2, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
Tab4@global:i = ftgen(4, 0, 8193, 13, 1, 1, 0, 0, 0, 0, 0, 5, -1, -7, 3, 0, 0, 0, 0, 0, 0, 0, 0)
Tab5@global:i = ftgen(5, 0, 8193, 13, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8, -5, -6, 2, 4, -1, -2, 1)

instr 1

  // ultrafat fm/analog/waveshape pad
  // another emphyrical instrument
  // josep m comajuncosas / feb 99

  aout:a init 0
  declick:k = linen:k(1, 0.01, p3, 0.01)

  // cascaded FM section (i got this from somewhere)

  fdbk:i = 0.6                      // extra feedback to the LPF bank
  iamp:i = 1
  ipor:i = cpspch(p4)
  imod1:i = 2 * ipor
  indx1:i = 3
  imod2:i = 1.33 * ipor
  indx2:i = 3
  kndx1:k = linseg:k(0, p3 / 3, indx1, p3 / 2, indx1)
  kndx2:k = linseg:k(0, p3 / 2, indx2, p3 / 3, indx2)
  amod1:a = oscil3:a(imod1 * kndx1, imod1, 1)
  amod2:a = oscil3:a(imod2 * kndx2, imod2 + amod1, 1)
  apor:a = oscil3:a(iamp / 2, ipor + amod2, 1)
  kamp:k = linen:k(1, p3 / 3, p3, p3 / 3)

  // analog LPF section

  fco:k = linseg:k(200, p3 / 4, 10000, p3 / 4, 4000, p3 / 2, 50)
  res:k = linseg:k(0, p3 / 3, 0, p3 / 3, 0.5, p3 / 3, 0.2)

  lpf0:a = moogvcf(apor * kamp - fdbk * aout, fco, res)
  dist:a = 0.5 * tanh(apor * kamp)  // smooth distortion
  lpf1:a = tonex(-dist, sr / 4)     // play with phases
  lpf2:a = tonex(lpf1, sr / 8)
  lpf3:a = tonex(-lpf2, sr / 16)
  lpf4:a = tonex(lpf3, sr / 32)

  // multiband waveshaper section

  wsh1:a = table3:a(0.5 + lpf1, 2, 1)
  wsh2:a = table3:a(0.5 + lpf2, 3, 1)
  wsh3:a = table3:a(0.5 + lpf3, 4, 1)
  wsh4:a = table3:a(0.5 + lpf4, 5, 1)

  aout = wsh1 + wsh2 + wsh3 + wsh4
  outall 0.061 * aout * declick

endin
</CsInstruments>
<CsScore>
// SINE WAVE
// TR.FT

i 1 0  5 6.00
i 1 4  . 7.00
i 1 8  . 8.00
i 1 12 . 9.00
</CsScore>
</CsoundSynthesizer>
