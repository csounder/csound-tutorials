<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-fof-modern.csd: FOF
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 19, 0.5, 0.5, 270, 0.5)

instr 1
  // Combine five formants together to create
  // a transformation from an alto-"a" sound
  // to an alto-"i" sound.
  // Values common to all of the formants.
  fund:k init 261.659
  oct:k init 0
  ris:k init 0.003
  dur:k init 0.02
  dec:k init 0.007
  olaps:i = 100
  fna:i = 1
  fnb:i = 2
  totdur:i = p3

  // First formant.
  k1amp:k = 1
  k1form:k = line:k(800, p3, 350)
  k1band:k = line:k(80, p3, 50)

  // Second formant.
  k2amp:k = line:k(0.63096, p3, 0.1)
  k2form:k = line:k(1150, p3, 1700)
  k2band:k = line:k(90, p3, 100)

  // Third formant.
  k3amp:k = line:k(0.1, p3, 0.031623)
  k3form:k = line:k(2800, p3, 2700)
  k3band:k init 120

  // Fourth formant.
  k4amp:k init 0.015849
  k4form:k = line:k(3500, p3, 3700)
  k4band:k = line:k(130, p3, 150)

  // Fifth formant.
  k5amp:k init 0.001
  k5form:k init 4950
  k5band:k = line:k(140, p3, 200)

  a1:a = fof(k1amp, fund, k1form, oct, k1band, ris, dur, dec, olaps, fna, fnb, totdur)
  a2:a = fof(k2amp, fund, k2form, oct, k2band, ris, dur, dec, olaps, fna, fnb, totdur)
  a3:a = fof(k3amp, fund, k3form, oct, k3band, ris, dur, dec, olaps, fna, fnb, totdur)
  a4:a = fof(k4amp, fund, k4form, oct, k4band, ris, dur, dec, olaps, fna, fnb, totdur)
  a5:a = fof(k5amp, fund, k5form, oct, k5band, ris, dur, dec, olaps, fna, fnb, totdur)

  // Combine all of the formants together
  sig:a = sum:a((a1 + a2 + a3 + a4 + a5) * 0.397)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
// sine wave
// sigmoid wave

i 1 0 1
i 1 2 5  // same but slower
e
</CsScore>
</CsoundSynthesizer>
