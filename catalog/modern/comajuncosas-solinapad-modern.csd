<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// comajuncosas-solinapad-modern.csd: Solina String Ensemble in Four Steps
// Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)

instr 1                                                   // 2 Chorused (detuned) saw waves
  amp:k = linen:k(1, 1, p3, 1)
  kpitch:k init cpspch(p4)

  lfo2:a = linseg:a(0, p3 / 3, 0, p3 / 3, 0.001, p3 / 3, 0.001)

  buzz1:a = buzz(amp, kpitch, sr / (2 * kpitch), 1, 0)
  saw1:a = filter2:a(buzz1, 1, 1, 1, -0.98)               // weak bass response
  buzz2:a = buzz(amp, kpitch * (1 - lfo2), sr / (2 * kpitch), 1, 0)
  saw2:a = filter2:a(buzz2, 1, 1, 1, -0.98)               // weak bass response
  mix:a = saw1 + saw2

  outall mix * 0.122
endin

instr 2                                                   // 3 detuned waves. 3rd is 1 octave higher. LFO«s for detuning
  amp:k = linen:k(1, 1, p3, 1)
  amp2:k = linen:k(1, 2, p3, 1)
  kpitch:k init cpspch(p4)

  lfo1:a = lfo:a(0.001, 0.8)
  lfo2:a = lfo:a(0.001, 0.56)

  buzz1:a = buzz(amp, kpitch * (1 + lfo1), sr / (2 * kpitch), 1, 0)
  saw1:a = filter2:a(buzz1, 1, 1, 1, -0.95)               // weak bass response
  buzz2:a = buzz(amp, kpitch * (1 - lfo2), sr / (2 * kpitch), 1, 0)
  saw2:a = filter2:a(buzz2, 1, 1, 1, -0.95)               // weak bass response
  buzz3:a = buzz(amp2, 2 * kpitch, sr / (4 * kpitch), 1, 0) // 8th higher
  saw3:a = filter2:a(buzz3, 1, 1, 1, -0.999)

  mix:a = 0.25 * (saw1 + saw2 + 2 * saw3)
  outall mix * 0.122
endin

instr 3                                                   // "Solina" String Ensemble .Like instr 2 + extra chorus
  amp:k = linen:k(1, 1, p3, 1)
  amp2:k = linen:k(1, 2, p3, 1)
  kpitch:k init cpspch(p4)

  lfo1:a = lfo:a(0.001, 0.8)
  lfo2:a = lfo:a(0.001, 0.56)

  buzz1:a = buzz(amp, kpitch * (1 + lfo1), sr / (2 * kpitch), 1, 0)
  saw1:a = filter2:a(buzz1, 1, 1, 1, -0.95)               // weak bass response
  buzz2:a = buzz(amp, kpitch * (1 - lfo2), sr / (2 * kpitch), 1, 0)
  saw2:a = filter2:a(buzz2, 1, 1, 1, -0.95)               // weak bass response
  buzz3:a = buzz(amp2, 2 * kpitch, sr / (4 * kpitch), 1, 0) // 8th higher
  saw3:a = filter2:a(buzz3, 1, 1, 1, -0.999)

  mix:a = 0.25 * (saw1 + saw2 + 2 * saw3)

  // add some chorus
  del1:a = lfo:a(0.01, 0.8)
  del1 = 0.04 * (1 + del1)
  del2:a = lfo:a(0.03, 0.7)
  del2 = 0.04 * (1 + del2)
  del3:a = lfo:a(0.02, 0.9)
  del3 = 0.04 * (1 + del3)
  flanger1:a = flanger(mix, del1, 0, 0.1)
  flanger2:a = flanger(mix, del2, 0, 0.1)
  flanger3:a = flanger(mix, del3, 0, 0.1)

  mix2:a = 0.5 * mix + 0.2 * (flanger1 + flanger2 + flanger3)
  outall mix2 * 0.122
endin

instr 4                                                   // "Solina" String Ensemble+reverb (operat to rendered soundfile)
  amp:k = linen:k(1, 1, p3, 1)
  amp2:k = linen:k(1, 2, p3, 1)
  kpitch:k init cpspch(p4)

  lfo1:a = lfo:a(0.001, 0.8)
  lfo2:a = lfo:a(0.001, 0.56)

  buzz1:a = buzz(amp, kpitch * (1 + lfo1), sr / (2 * kpitch), 1, 0)
  saw1:a = filter2:a(buzz1, 1, 1, 1, -0.95)               // weak bass response
  buzz2:a = buzz(amp, kpitch * (1 - lfo2), sr / (2 * kpitch), 1, 0)
  saw2:a = filter2:a(buzz2, 1, 1, 1, -0.95)               // weak bass response
  buzz3:a = buzz(amp2, 2 * kpitch, sr / (4 * kpitch), 1, 0) // 8th higher
  saw3:a = filter2:a(buzz3, 1, 1, 1, -0.999)

  mix:a = 0.25 * (saw1 + saw2 + 2 * saw3)

  // add some chorus
  del1:a = lfo:a(0.01, 0.8)
  del1 = 0.04 * (1 + del1)
  del2:a = lfo:a(0.03, 0.7)
  del2 = 0.04 * (1 + del2)
  del3:a = lfo:a(0.02, 0.9)
  del3 = 0.04 * (1 + del3)
  flanger1:a = flanger(mix, del1, 0, 0.1)
  flanger2:a = flanger(mix, del2, 0, 0.1)
  flanger3:a = flanger(mix, del3, 0, 0.1)

  mix2:a = 0.5 * mix + 0.2 * (flanger1 + flanger2 + flanger3)
  outall mix2 * 0.122
endin
</CsInstruments>
<CsScore>
i 1 0 7 8.09 .34
s
i 2 0 7 8.09 .84
s
i 3 0 7 8.09 .15
s
i 3 0 7 6.02 .24
i 3 0 . 7.02 .62
i 3 0 . 8.02 .23
i 3 0 . 8.05 .44
i 3 0 . 8.09 .14
s
i 4 0 10 6.02  .21
i 4 0 10 7.02  .42
i 4 0 .  8.02  .23
i 4 0 .  8.05  .41
i 4 0 .  8.09  .14
i 4 4 6  9.04  .44
i 4 4 .  9.05  .43
i 4 4 .  10.00 .22

e
</CsScore>
</CsoundSynthesizer>
