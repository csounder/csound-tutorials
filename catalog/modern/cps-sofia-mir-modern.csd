<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-sofia-mir-modern.csd: Echoes from Mir
// Sal Sofia. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 9, 1, 1, 0, 1, 1, .05)
Tab2@global:i = ftgen(2, 0, 513, 7, 0, 85.33, 1, 85.33, .75, 85.33, .65, 170.66, .50, 85.33, 0)
Tab3@global:i = ftgen(3, 0, 1024, 5, 110, 1024, 880)
Tab4@global:i = ftgen(4, 0, 513, 5, 1, 12, 1024, 500, 1)
Tab5@global:i = ftgen(5, 0, 8192, 7, 0, 192, 1, 8000, 0)
Tab6@global:i = ftgen(6, 0, 513, 5, .7, 16, .8, 48, 1, 64, .8, 128, .2, 256, .001)
Tab7@global:i = ftgen(7, 0, 513, 7, 0, 12, 1, 52, 0, 460)
Tab8@global:i = ftgen(8, 0, 4096, 9, 1, 1, 0)
Tab9@global:i = ftgen(9, 0, 1024, 19, .5, .5, 270, .5)
Tab10@global:i = ftgen(10, 0, 8192, 10, 1)

// Echoes from Mir.orc
// "Echoes from Mir" (the Space Station) by Sal Sofia (c.) 1998
// FM Instrument by John M. Chowning
// FM Orchestra Coded and Compiled by Dr. Richard Boulanger
// header

// initialization

ga1@global:a init 0
ga2@global:a init 0
grvb@global:a init 0
gdel@global:a init 0
gout@global:a init 0
// < instr 1 >

instr 1
  // p4  =  amplitude of output wave
  // p5  =  carrier frequency in Hz
  // p6  =  modulating frequency in Hz
  // p7  =  modulation index 1
  // p8  =   modulation index 2
  // p9  =   carrier envelope function
  // p10 =   modulator envelope function
  // p11  =   attack
  // p12  =   ibalance

  i1:i = 1 / p3                         // one cycle per duration of note
  i2:i = p7 * p6                        // calculates deviation for index 1
  i3:i = (p8 - p7) * p6                 // calculates deviation for index 2

  ibalance:i = p12                      // panning:1=left,0.5=center,0=right.
  detun:a = oscili:a(1, p5 * 1.0068, 1) // detuned freq. cents (11.7641)

  mpcar:a = oscili:a(p4 / 1.7, i1, p9)  // amplitude envelope for the carrier
  mpmod:a = oscili:a(i3, i1, p10)       // amplitude envelope for the modulator

  mod:a = oscili:a(mpmod + i2, p6, 1)   // modulating oscillator
  sig:a = oscili:a(mpcar, p5 + mod, 1)  // carrier oscillator

  ttack:a = linen:a(1, p11, p3, 0)
  noclick:a = expseg:a(0.00001, 0.05, 1, p3 - 0.1, 1, 0.05, 0.00001)

  aout:a = noclick + detun
  outs (sig * aout * ttack * noclick * ibalance) / 38551, (sig * aout * ttack * noclick * (1 - ibalance)) / 38551
  ga1 = ga1 + (aout + sig + noclick + ttack)
  gdel = (aout + sig + noclick + ttack)
  grvb = (aout + sig + noclick + ttack)
endin

// < instr 2 >

instr 2
  // p4  =   amplitude of output wave
  // p5  =   carrier frequency in Hz
  // p6  =   modulating frequency in Hz
  // p7  =  modulation index 1
  // p8  =   modulation index 2
  // p9  =   carrier envelope function   l
  // p10  =   modulator envelope function
  // p11  =   attack
  // p12  =   ibalance

  i1:i = 10 / p3                        // one cycle per duration of note
  i2:i = p7 * p6                        // calculates deviation for index 1
  i3:i = (p8 - p7) * p6                 // calculates deviation for index 2

  ibalance:i = p12

  detun:a = oscili:a(1, p5 * 1.0068, 1) // detune
  hum2:a = oscili:a(1, p5 / 1.34, 1)    // perfect 5th. below p5
  prime:a = oscili:a(1, p5 * 2, 1)
  part1:a = oscili:a(1, p5 * 2.7, 1)
  part2:a = oscili:a(1, p5 * 5.2, 1)
  part3:a = oscili:a(1, p5 * 8.4, 1)
  part4:a = oscili:a(1, p5 * 12.2, 1)

  mpcar:a = oscili:a(p4 / 1.7, i1, p9)  // amplitude envelope for the carrier
  mpmod:a = oscili:a(i3, i1, p10)       // amplitude envelope for the modulator

  mod:a = oscili:a(mpmod + i2, p6, 1)   // modulating oscillator
  sig:a = oscili:a(mpcar, p5 + mod, 1)  // carrier oscillator

  ttack:a = linen:a(1, p11, p3, 0)
  noclick:a = expseg:a(0.00001, 0.05, 1, p3 - 0.1, 1, 0.05, 0.00001)

  aout:a = noclick + detun + hum2 + prime + part1 + part2 + part3 + part4
  outs (sig * ttack * noclick * aout * ibalance) / 38551, (sig * ttack * noclick * aout * (1 - ibalance)) / 38551
  gdel = (sig + ttack + aout + noclick)
  grvb = (sig + ttack + aout + noclick)
endin

// < instr 3 >

instr 3
  // p4   =   amplitude of output wave
  // p5   =   carrier frequency in Hz
  // p6   =   modulating frequency in Hz
  // p7   =   modulation index 1
  // p8  =   modulation index 2
  // p9   =   carrier envelope function   l
  // p10  =   modulator envelope function
  // p11  =   attack
  // p12  =   ibalance

  i1:i = 1 / p3                         // one cycle per duration of note
  i2:i = p7 * p6                        // calculates deviation for index 1
  i3:i = (p8 - p7) * p6                 // calculates deviation for index 2

  detun:a = oscili:a(1, p5 * 1.0068, 1) // detune
  hum2:a = oscili:a(1, p5 / 1.34, 1)    // perfect 5th. below p5
  prime:a = oscili:a(1, p5 * 2, 1)
  part1:a = oscili:a(1, p5 * 2.7, 1)
  part2:a = oscili:a(1, p5 * 5.2, 1)
  part3:a = oscili:a(1, p5 * 8.4, 1)
  part4:a = oscili:a(1, p5 * 12.2, 1)

  mpcar:a = oscili:a(p4 / 1.9, i1, p9)  // amplitude envelope for the carrier
  mpmod:a = oscili:a(i3, i1, p10)       // amplitude envelope for the modulator

  mod:a = oscili:a(mpmod + i2, p6, 1)   // modulating oscillator
  sig:a = oscili:a(mpcar, p5 + mod, 1)  // carrier oscillator

  hum3:a = oscili:a(mpcar, p5 / 1.34 + mod, 1)
  a5:a = oscili:a(hum3, p5 + mod, 1)
  a6:a = oscili:a(a5, p5 + hum3, 1)

  ibalance:i = p12
  ttack:a = linen:a(1, p11, p3, 0)
  noclick:a = expseg:a(0.00001, 0.05, 1, p3 - 0.1, 1, 0.05, 0.00001)

  aout:a = noclick + a6 + detun + hum2 + prime + part1 + part2 + part3 + part4
  outs (ttack * aout * noclick * ibalance) / 38551, (ttack * aout * noclick * (1 - ibalance)) / 38551
  ga1 = (sig + ttack + aout + noclick) / 1.5
  ga2 = ga2 + (sig + ttack + aout + noclick)
  gdel = gdel + (sig + ttack + aout + noclick) * p13
  grvb = grvb + (sig + ttack + aout + noclick) * p14
endin

// < instr 4 >

instr 4
  // p4   =   amplitude of output wave
  // p5   =   carrier frequency in Hz
  // p6   =   modulating frequency in Hz
  // p7   =   modulation index 1
  // p8   =   modulation index 2
  // p9   =   carrier envelope function
  // p10  =   modulator envelope function
  // p11  =   attack
  // p12  =   ibalance
  // p13  =   delay send factor
  // p14  =   reverb send factor

  i1:i = 1 / p3                         // one cycle per duration of note
  i2:i = p7 * p6                        // calculates deviation for index 1
  i3:i = (p8 - p7) * p6                 // calculates deviation for index 2

  ibalance:i = p12                      // panning:1=left,0.5=center,0=right.
  detun:a = oscili:a(1, p5 * 1.0068, 1) // detuned freq. cents (11.7641)

  mpcar:a = oscili:a(p4 * 2, i1, p9)    // amplitude envelope for the carrier
  mpmod:a = oscili:a(i3, i1, p10)       // amplitude envelope for the modulator

  mod:a = oscili:a(mpmod + i2, p6, 1)   // modulating oscillator
  sig:a = oscili:a(mpcar, p5 + mod, 1)  // carrier oscillator

  ttack:a = linen:a(1, p11, p3, 0)
  noclick:a = expseg:a(0.00001, 0.05, 1, p3 - 0.1, 1, 0.05, 0.00001)

  mix:a = detun + ttack + noclick
  outs (sig * detun * ttack * noclick * ibalance) / 38551, (sig * detun * ttack * noclick * (1 - ibalance)) / 38551
  gdel = (gdel / 2) + (sig * p13)
  grvb = (grvb / 2) + (sig * p14)
endin

// < instr 5 >

instr 5
  // p4   =   amplitude of output wave
  // p5   =   carrier frequency in Hz
  // p6   =   modulating frequency in Hz
  // p7   =   modulation index 1
  // p8   =   modulation index 2
  // p9   =   carrier envelope function
  // p10  =   modulator envelope function
  // p11  =   attack
  // p12  =   ibalance
  // p13  =   delay send factor
  // p14  =   reverb send factor

  i1:i = 1 / p3                         // one cycle per duration of note
  i2:i = p7 * p6                        // calculates deviation for index 1
  i3:i = (p8 - p7) * p6                 // calculates deviation for index 2

  ibalance:i = p12                      // panning:1=left,0.5=center,0=right.
  hum:a = oscili:a(1, 0.34 * p5, 1)     // one octave and perfect 5th below p5.
  prime:a = oscili:a(1, p5, 1)
  perf5:a = oscili:a(1, p5 * 1.49, 1)   // perfect 5th. up from p5 (in microt.)

  mpcar:a = oscili:a(p4 * 2, i1, p9)    // amplitude envelope for the carrier
  mpmod:a = oscili:a(i3, i1, p10)       // amplitude envelope for the modulator

  mod:a = oscili:a(mpmod + i2, p6, 1)   // modulating oscillator
  sig:a = oscili:a(mpcar, p5 + mod, 1)  // carrier oscillator

  ttack:a = linen:a(1, p11, p3, 0)
  noclick:a = expseg:a(0.00001, 0.05, 1, p3 - 0.1, 1, 0.05, 0.00001)

  mix:a = noclick + ttack + hum + prime + perf5
  outs (sig * mix * noclick * ttack * ibalance) / 38551, (sig * mix * noclick * ttack * (1 - ibalance)) / 38551
  gdel = gdel + ((mix + sig + hum + perf5 + noclick + ttack) * p13)
  grvb = grvb + ((mix + sig + hum + perf5 + noclick + ttack) * p14)
endin

// < instr 6 >

instr 6
  // p4   =   amplitude of output wave
  // p5   =   carrier frequency in Hz
  // p6   =   modulating frequency in Hz
  // p7   =   modulation index 1
  // p8   =   modulation index 2
  // p9   =   carrier envelope function
  // p10  =   modulator envelope function
  // p11  =   attack
  // p12  =   ibalance

  i1:i = 1 / p3                         // one cycle per duration of note
  i2:i = p7 * p6                        // calculates deviation for index 1
  i3:i = (p8 - p7) * p6                 // calculates deviation for index 2

  ibalance:i = p12

  detun:a = oscili:a(1, p5 * 1.0068, 1) // detune(~11.7641 cents)
  hum2:a = oscili:a(1, p5 / 1.34, 1)    // PERFECT 5th. BELOW p5
  prime:a = oscili:a(1, p5 * 2, 1)

  mpcar:a = oscili:a(p4 * 2, i1, p9)    // amplitude envelope for the carrier
  mpmod:a = oscili:a(i3, i1, p10)       // amplitude envelope for the modulator

  mod:a = oscili:a(mpmod + i2, p6, 1)   // modulating oscillator
  sig:a = oscili:a(mpcar, p5 + mod, 1)  // carrier oscillator

  ttack:a = linen:a(1, p11, p3, 0)
  noclick:a = expseg:a(0.00001, 0.05, 1, p3 - 0.1, 1, 0.05, 0.00001)
  mix:a = detun + hum2 + prime + ttack + noclick
  outs (mix * ttack * noclick * ibalance) / 38551, (mix * ttack * noclick * (1 - ibalance)) / 38551
  gdel = gdel + (mix + sig + noclick + ttack) * p13
  grvb = grvb + (mix + sig + noclick + ttack) * p14
endin

// < instr 7 >

instr 7
  // p4   =  amplitude of output wave
  // p5   =   carrier frequency in Hz
  // p6  =  modulating frequency in Hz
  // p7   =   modulation index 1
  // p8   =   modulation index 2
  // p9   =   carrier envelope function
  // p10  =   modulator envelope function
  // p11  =   attack
  // p12  =   ibalance
  // p13  =  irelease

  i1:i = 1 / p3                         // one cycle per duration of note
  i2:i = p7 * p6                        // calculates deviation for index 1
  i3:i = (p8 - p7) * p6                 // calculates deviation for index 2

  ibalance:i = p12
  irelease:i = p13

  detun:a = oscili:a(1, p5 * 1.0068, 1) // detuned freq. cents (11.7641)

  mpcar:a = oscili:a(p4 / 1.8, i1, p9)  // amplitude envelope for the carrier
  mpmod:a = oscili:a(i3, i1, p10)       // amplitude envelope for the modulator
  mod:a = oscili:a(mpmod + i2, p6, 1)   // modulating oscillator
  sig1:a = oscili:a(mpcar, p5 + mod, 1) // carrier oscillator

  ttack:a = linen:a(1, p11, p3, 0)
  noclick:a = expseg:a(0.00001, 0.05, 1, p3 - 0.1, 1, 0.05, 0.00001)

  a1:a = linseg:a(0.01, p3 / 2, 50, p3 / 2, 0.01)
  k1:k = line:k(100, p3, 10000)
  sig2:a = grain(k1, 3000, a1, 4000, 2013, 0.01, 10, 5, 0.01)

  mix:a = (sig1 + detun) / 2
  outs (mix * noclick * ibalance) / 38551, (mix * noclick * (1 - ibalance)) / 38551
  // gadel  =  (amix + attack + irelease + anoclick) * p14
  // garvb  =  (amix + attack + irelease + anoclick) * p15
  // gaout  =   asig2 * 2

  ga1 = ga1 + (mix + ttack + irelease + noclick)
  gdel = gdel + (mix + ttack + irelease + noclick)
  gout = gout + (sig2 * 2)
endin

// < instr 8 >

instr 8
  // p4   =   amplitude of output wave
  // p5   =   carrier frequency in Hz
  // p6   =   modulating frequency in Hz
  // p7   =   modulation index 1
  // p8   =   modulation index 2
  // p9   =   carrier envelope function   l
  // p10  =   modulator envelope function
  // p11  =   attack
  // p12  =   ibalance
  // p13  =   arelease

  i1:i = 10 / p3                        // one cycle per duration of note
  i2:i = p7 * p6                        // calculates deviation for index 1
  i3:i = (p8 - p7) * p6                 // calculates deviation for index 2

  ibalance:i = p12
  arelease:a = p13

  detun:a = oscili:a(1, p5 * 1.0068, 1) // detune
  hum2:a = oscili:a(1, p5 / 1.34, 1)    // PERFECT 5th. BELOW p5
  prime:a = oscili:a(1, p5 * 2, 1)
  part1:a = oscili:a(1, p5 * 2.7, 1)
  part2:a = oscili:a(1, p5 * 5.2, 1)
  part3:a = oscili:a(1, p5 * 8.4, 1)
  part4:a = oscili:a(1, p5 * 12.2, 1)

  mpcar:a = oscili:a(p4 / 2, i1, p9)    // amplitude envelope for the carrier
  mpmod:a = oscili:a(i3, i1, p10)       // amplitude envelope for the modulator

  mod:a = oscili:a(mpmod + i2, p6, 1)   // modulating oscillator
  sig:a = oscili:a(mpcar, p5 + mod, 1)  // carrier oscillator

  ttack:a = linen:a(1, p11, p3, 0)
  noclick:a = expseg:a(0.00001, 0.05, 1, p3 - 0.1, 1, 0.05, 0.00001)

  // amix  =    adetun + ahum2 + aprime + apart1 + apart2 + apart3 + apart4
  // outs   asig * attack * anoclick * amix * ibalance, asig * attack * anoclick * amix * (1-ibalance)
  // gadel   =   (asig + attack + amix + anoclick) * p14
  // garvb   =   (asig + attack + amix + anoclick) * p15

  mix:a = detun + hum2 + prime + part1 + part2 + part3 + part4
  outs (sig * ttack * noclick * mix * ibalance) / 38551, (sig * ttack * noclick * mix * (1 - ibalance)) / 38551
  ga1 = ga1 + (sig + ttack + mix + noclick)
  gdel = gdel + (sig + ttack + mix + noclick)
endin

// < instr 9 >

instr 9
  // p4   =   amplitude of output wave
  // p5   =   carrier frequency in Hz
  // p6   =   modulating frequency in Hz
  // p7   =   modulation index 1
  // p8   =   modulation index 2
  // p9   =   carrier envelope function l
  // p10  =   modulator envelope function
  // p11  =   attack
  // p12  =   ibalance

  i1:i = 1 / p3                         // one cycle per duration of note
  i2:i = p7 * p6                        // calculates deviation for index 1
  i3:i = (p8 - p7) * p6                 // calculates deviation for index 2

  ibalance:i = p12
  irelease:i = p13

  detun:a = oscili:a(1, p5 * 1.0068, 1) // detune
  hum2:a = oscili:a(1, p5 / 1.34, 1)    // PERFECT 5th. BELOW p5
  prime:a = oscili:a(1, p5 * 2, 1)
  part1:a = oscili:a(1, p5 * 2.7, 1)
  part2:a = oscili:a(1, p5 * 5.2, 1)
  part3:a = oscili:a(1, p5 * 8.4, 1)
  part4:a = oscili:a(1, p5 * 12.2, 1)

  mpcar:a = oscili:a(p4 / 2, i1, p9)    // amplitude envelope for the carrier
  mpmod:a = oscili:a(i3, i1, p10)       // amplitude envelope for the modulator
  mod:a = oscili:a(mpmod + i2, p6, 1)   // modulating oscillator
  sig:a = oscili:a(mpcar, p5 + mod, 1)  // carrier oscillator

  hum3:a = oscili:a(mpcar, p5 / 1.34 + mod, 1)
  a5:a = oscili:a(hum3, p5 + mod, 1)
  a6:a = oscili:a(a5, p5 + hum3, 1)

  ttack:a = linen:a(1, p11, p3, 0)
  noclick:a = expseg:a(0.00001, 0.05, 1, p3 - 0.1, 1, 0.05, 0.00001)
  // amix  =  anoclick + irelease + a6 + adetun + ahum2 + aprime + apart1 + apart2 + apart3 + apart4
  // outs  asig * attack * amix * anoclick * ibalance, asig * attack * amix * anoclick * (1-ibalance)
  // gadel  =   (asig + attack + anoclick) * p14
  // garvb  =   (asig + attack + anoclick) * p15

  aout:a = noclick + a6 + detun + hum2 + prime + part1 + part2 + part3 + part4
  outs (sig + ttack * aout * noclick * ibalance) / 38551, (ttack * aout * noclick * (1 - ibalance)) / 38551
  ga1 = sig + ttack + aout + noclick
  gdel = gdel + (sig + ttack + noclick)
endin

// < instr 15 >

instr 15
  // p4   =   amplitude of output wave
  // p5   =   carrier frequency in Hz
  // p6   =   modulating frequency in Hz
  // p7   =   modulation index 1
  // p8   =   modulation index 2
  // p9   =   carrier envelope function
  // p10  =   modulator envelope function
  // p11  =   attack
  // p12  =   ibalance
  // p13  =   delay send factor
  // p14  =   reverb send factor

  i1:i = 1 / p3                         // one cycle per duration of note
  i2:i = p7 * p6                        // calculates deviation for index 1
  i3:i = (p8 - p7) * p6                 // calculates deviation for index 2

  ibalance:i = p12
  hum:a = oscili:a(1, 0.34 * p5, 1)     // ONE OCTAVE AND PERFECT 5th BELOW p5.
  prime:a = oscili:a(1, p5, 1)
  perf5:a = oscili:a(1, p5 * 1.49, 1)   // PERFECT 5th. UP FROM p5 (IN MICROT.)

  mpcar:a = oscili:a(p4 * 2, i1, p9)    // amplitude envelope for the carrier
  mpmod:a = oscili:a(i3, i1, p10)       // amplitude envelope for the modulator

  mod:a = oscili:a(mpmod + i2, p6, 1)   // modulating oscillator
  sig:a = oscili:a(mpcar, p5 + mod, 1)  // carrier oscillator

  ttack:a = linen:a(1, p11, p3, 0)
  noclick:a = expseg:a(0.00001, 0.05, 1, p3 - 0.1, 1, 0.05, 0.00001)

  mix:a = noclick + ttack + hum + prime + perf5
  outs (mix * noclick * ttack * ibalance) / 38551, (mix * noclick * ttack * (1 - ibalance)) / 38551
  gdel = gdel + ((sig + hum + perf5 + noclick + ttack) * p13)
  grvb = grvb + ((sig + hum + perf5 + noclick + ttack) * p14)
endin

// < instr 16 >
// SOURCE CODE FROM: Professor Tom Erbe
// INSTRUMENT 16, STEREO REVERB TO INSTRUMENT 7 (asig2 grain)

instr 16
  dist:k = linseg:k(1, p3 / 2, 16, p3 / 2, 1) // go >from 1 foot to 16 feet away and back
  ang:k = phasor:k(8 / p3)              // pan 8 times
  radang:k = ang * 6.28318              // angle (0 is straight ahead, 90 is
  // straight to the right)
  distg:k = 1 / dist                    // distance doubles, gain halves
  angg:k = sin(radang)                  // goes from -1 to 1, we need 0db to -12db gain
  // or gain from 1 to 0.25
  fbg:k = cos(radang)                   // -1 is rear, 1 is front
  kfront:k = fbg * 0.75
  kback:k = fbg * 0.5

  afront:a = reson((gout * distg), 5000, 2000, 1)
  aback:a = reson((gout * distg), 8000, 2000, 1)

  mix:a = (afront * kfront) + (aback * kback) + (gout * distg)
  anggl:k = (1 - angg) * 0.5            // 1: full left, 0: full right
  anggr:k = (1 + angg) * 0.5            // 0: full left, 1: full right
  lft1:a = ((anggl * 0.75) + 0.25) * mix
  rght1:a = ((anggr * 0.75) + 0.25) * mix

  lpl1:a = tone(lft1, 1500)             // 2 pole filter for 12db drop at 3k
  lpl2:a = tone(lpl1, 1500)
  lpr1:a = tone(rght1, 1500)            // 2 pole filter for 12db drop at 3k
  lpr2:a = tone(lpr1, 1500)

  lft2:a = (lpl2 * anggr) + (lft1 * anggl)
  rght2:a = (lpr2 * anggl) + (rght1 * anggr)

  null:a delayr 1
  lft3:a = deltapi((0.0003 + (anggr * 0.0012))) // up to 1.2 msec delay +
  // 3 msec > control rate of 4410
  delayw lft2
  nulr:a delayr 1
  rght3:a = deltapi((0.0003 + (anggl * 0.0012))) // up to 1.2 msec delay
  delayw rght2

  rvbl:a = reverb((gout * 0.125), 1)    // 1 second left reverb
  rvbr:a = reverb((gout * 0.125), 0.7)  // .7 second right reverb

  lft4:a = lft3 + (rvbl * 0.05)
  rght4:a = rght3 + (rvbr * 0.05)
  outs lft4 / 38551, rght4 / 38551
  gout = 0
endin

// < instr 60 >
instr 60                                // female a FOF (fonctions d'onde formantique) computer music
  // dodge and jerse
  k1:k = oscili:k(p5 / 200, 4, 1)
  k2:k = linen:k(1, 0.1, p3, 0.1)

  a1:a = fof(p4, p5 + k1, 650, 0, 120, 0.003, 0.02, 0.007, 100, p6, p7, p3, 0, 0)
  a2:a = fof(p4 / 2.5, p5 + k1, 1100, 0, 120, 0.003, 0.02, 0.007, 100, p6, p7, p3, 0, 0)
  a3:a = fof(p4 / 4.4, p5 + k1, 2860, 0, 120, 0.003, 0.02, 0.007, 100, p6, p7, p3, 0, 0)
  a4:a = fof(p4 / 4.0, p5 + k1, 3300, 0, 120, 0.003, 0.02, 0.007, 100, p6, p7, p3, 0, 0)
  a5:a = fof(p4 / 8.8, p5 + k1, 4500, 0, 120, 0.003, 0.02, 0.007, 100, p6, p7, p3, 0, 0)
  a6:a = k2 * (a1 + a2 + a3 + a4 + a5)
  outs (a6 / 2.8) / 38551, (a6 / 2.8) / 38551
  gdel = gdel + (a6 / 2.3) * p8
  grvb = grvb + (a6 / 2.3) * p9
endin

// <  Global Reverb Instruments  >
// < instr 91 >

instr 91                                // (highest instr number executed last)
  a2:a = reverb(ga2, 2.1)               // REVERBERATE WHATEVER IS IN ga1
  outs a2 / 38551, a2 / 38551           // and output the result
  ga2 = 0                               // empty the receiver for the next pass
endin

instr 99                                // (highest instr number executed last)
  a2:a = reverb(ga1, 2.1)               // REVERBERATE WHATEVER IS IN ga1
  outs a2 / 38551, a2 / 38551           // and output the result
  ga1 = 0                               // empty the receiver for the next pass
endin

// FROM: TRAPPED IN CONVERT ORCHESTRA / Dr. Richard Boulanger/
// < instr 198 >
instr 198
  sig:a = delay(gdel, 0.08)
  outs sig / 38551, sig / 38551
  gdel = 0
endin

// < instr 199 >
instr 199                               // p4 = panrate
  k1:k = oscil:k(0.5, p4, 1)
  k2:k = 0.5 + k1
  k3:k = 1 - k2
  sig:a = reverb(grvb, 2.1)
  outs (sig * k2) / 38551, ((sig * k3) * (-1)) / 38551
  grvb = 0
endin
</CsInstruments>
<CsScore>
// Echoes from Mir.sco
// "Echoes from Mir" (the Space Station) by Sal Sofia (c.) 1998
// < FUNCTIONS >

// < PARAMETERS >
// p4amp,p5carFreq,p6modFreq,p7Index1,p8Index2,p9CarEG,p10ModEg,p11Attack,p12Balance

// < SECTION 1 >

t0 36 9.9 18 10 36 11.4 30 11.5 27 12.9 27 13 36 18 18

i 99  0  13
i 198 13 5.09
i 199 13 5.09 5

i 1 0    10.000 5500 5.42   10.71  200 0 2 2 0.009 .5
i 2 10   1.500  5000 285.00 352.00 2   2 2 2 0.009 .5
i 2 +    1.500  5000 285.00 352.00 2   2 2 2 0.009 .5
i 3 10   1.500  5000 285.00 352.00 2   2 4 4 0.009 .5  03.4 0.6
i 3 +    1.500  5000 282.00 352.00 2   2 4 4 0.009 .5
i 1 13   2.500  5500 5.42   10.71  200 2 2 2 0.009 .5
i 1 15.5 2.500  5500 4.42   9.71   200 2 2 2 0.009 .85
i 1 15.5 2.500  5500 4.42   9.71   200 2 2 2 0.009 .25

s

// < SECTION 2 >
// Percussive sounds "Brass Pipes and all kinds of
// Homogeneous (solid solutions) Mixture.

t0 36

i 198 0 11.4
i 199 0 11.4 0.5

i 3 0.2  .0555 6000 5000.00 28.00   0 10 4 4 0.9 .5 0.4 0.4
i 3 0.28 .0555 6500 28.00   5000.00 0 10 4 4 0.9 .5 0.4 0.4
i 3 0.25 .0555 5000 200.00  280.00  0 10 4 4 0.9 .5 0.4 0.4
i 3 0.19 .0555 5000 268.00  375.20  0 10 4 4 0.9 .5 0.4 0.4
i 3 0.5  .555  6000 5000.00 28.00   0 10 4 4 0.9 .5 0.4 0.4
i 3 0.58 .555  6500 28.00   5000.00 0 10 4 4 0.9 .5 0.4 0.4
i 3 0.29 .555  5000 200.00  280.00  0 10 4 4 0.9 .5 0.4 0.4
i 3 0.3  .555  5000 268.00  375.20  0 10 4 4 0.9 .5 0.4 0.4
i 3 0.38 .77   7000 280.00  2000.00 0 10 4 4 0.9 .5 0.4 0.4

i 3 1.2 0.0555 6000 5000.00 28.00   0 10 4 4 0.9 .5 0.4 0.4
i 3 +   0.0555 6500 28.00   5000.00 0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.0555 5000 200.00  280.00  0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.0555 5000 268.00  375.20  0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.555  6000 5000.00 28.00   0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.555  6500 28.00   5000.00 0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.555  5000 200.00  280.00  0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.555  5000 268.00  375.20  0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.770  7000 280.00  2000.00 0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.550  6900 280.00  2000.00 0 10 4 4 0.9 .5 0.4 0.4

i 3 3    0.550 3000 80.00   55.00   0 10 4 7 0.9 .5 0.4 0.4
i . +    0.250 <    180.00  55.00   0 10 4 7 0.9 .5 0.4 0.4
i . .    0.250 <    84.80   53.00   0 10 4 7 0.9 .5 0.4 0.4
i . .    0.125 <    80.00   50.00   0 10 4 7 0.9 .5 0.4 0.4
i . .    0.125 <    84.80   53.00   0 10 4 7 0.9 .5 0.4 0.4
i . .    0.250 <    80.00   50.00   0 10 4 7 0.9 .5 0.4 0.4
i . .    0.500 <    84.80   53.00   0 10 4 7 0.9 .5 0.4 0.4
i . .    0.250 <    80.00   50.00   0 10 4 7 0.9 .5 0.4 0.4
i . .    0.250 <    84.80   53.00   0 10 4 7 0.9 .5 0.4 0.4
i . .    0.125 <    80.00   50.00   0 10 4 7 0.9 .5 0.4 0.4
i . .    0.125 <    84.80   53.00   0 10 4 7 0.9 .5 0.4 0.4
i . .    0.250 <    80.00   50.00   0 10 4 7 0.9 .5 0.4 0.4
i . .    0.500 4000 84.80   53.00   0 10 4 7 0.9 .5 0.4 0.4
i 1 10   1.250 5000 5.00    50.00   0 10 4 7 0.9 0
i 1 10   1.250 5000 8.00    50.00   0 10 4 7 0.9 1
i 3 8.60 .0555 6000 5000.00 280.00  0 10 4 4 0.9 0  0.4 0.4
i 3 8.78 .0555 6500 280.00  5000.00 0 10 4 4 0.9 0  0.4 0.4
i 3 8.90 1.555 5000 2000.00 200.00  0 10 4 4 0.9 0  0.4 0.4
i 3 8.60 .0555 6000 5000.00 200.00  0 10 4 4 0.9 1  0.4 0.4
i 3 8.78 .0555 6500 280.00  5000.00 0 10 4 4 0.9 1  0.4 0.4
i 3 8.90 1.555 5000 280.00  6800.00 0 10 4 4 0.9 1  0.4 0.4

i 3 5.2  .77   7000 280.00  2000.00 0 10 4 4 0.9 .5 0.4 0.4
i 3 5.28 .555  5000 268.00  375.20  0 10 4 4 0.9 .5 0.4 0.4
i 3 5.25 .555  5000 200.00  280.00  0 10 4 4 0.9 .5 0.4 0.4
i 3 5.5  .555  6500 28.00   5000.00 0 10 4 4 0.9 .5 0.4 0.4
i 3 5.58 .555  6000 5000.00 28.00   0 10 4 4 0.9 .5 0.4 0.4
i 3 5.19 .0555 5000 268.00  375.20  0 10 4 4 0.9 .5 0.4 0.4
i 3 5.29 .0555 5000 200.00  280.00  0 10 4 4 0.9 .5 0.4 0.4
i 3 5.3  .0555 6500 28.00   5000.00 0 10 4 4 0.9 .5 0.4 0.4
i 3 5.38 .0555 6000 5000.00 28.00   0 10 4 4 0.9 .5 0.4 0.4

i 3 5.3 0.550  6900 280.00  2000.00 0 10 4 4 0.9 .5 0.4 0.4
i 3 +   0.770  7000 280.00  2000.00 0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.555  5000 268.00  375.20  0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.555  5000 200.00  280.00  0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.555  6500 28.00   5000.00 0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.555  6000 5000.00 28.00   0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.0555 5000 268.00  375.20  0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.0555 5000 200.00  280.00  0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.0555 6500 28.00   5000.00 0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.0555 6000 5000.00 28.00   0 10 4 4 0.9 .5 0.4 0.4

s

// < SECTION 3 >

t0 36

i 198 0 11
i 199 0 11 2

i 4 0 6 1000 4300.00 5220.00 0   2 5 2 0.09 .5 0.4 0.4
i 4 0 6 1300 176.80  288.40  1   2 2 2 0.09 .5
i 4 0 6 1300 100.00  105.00  2   2 2 5 0.09 .5
i 4 0 6 1300 95.00   100.00  100 2 5 2 0.09 0
i 4 0 6 1400 48.82   49.15   100 2 5 2 0.09 0
i 4 2 6 1400 97.00   102.00  40  2 5 2 0.09 0  0.5 0.5
i 4 4 6 1400 97.00   102.00  40  2 5 5 0.09 0
i 4 4 6 1800 97.00   102.00  90  2 5 5 0.09 1

i 4 0 6 1000 4329.24 5225.50 0   2 5 2 0.09 .5 0.4 0.4
i 4 0 6 1300 178.00  290.36  1   2 2 2 0.09 .5
i 4 0 6 1300 100.68  105.71  2   2 2 5 0.09 .5
i 4 0 6 1300 95.65   100.68  100 2 5 2 0.09 1
i 4 0 6 1400 48.82   49.15   100 2 5 2 0.09 1
i 4 2 6 1500 97.65   102.68  50  2 5 2 0.09 1  0.4 0.4
i 4 3 6 1600 99.65   104.68  40  2 5 5 0.09 1  0.4 0.4
i 4 5 6 1900 98.00   102.00  90  2 5 5 0.09 0  0.5 0.5

s

// < SECTION 4 >

t0 60

i 198 0 37.9
i 199 0 37.9 1

i 6 3.997  .999  420 680.00 2000.00 0 10 5 5 0.9 .5 03.4 0.8
i 6 9.997  1.222 420 680.00 2000.00 0 10 5 5 0.9 .5 03.4 0.8
i 6 16.997 1.223 420 680.00 2000.00 0 10 5 5 0.9 .5 03.4 0.8
i 6 24.997 1.999 420 680.00 2000.00 0 10 5 5 0.9 .5 03.4 0.8
i 6 31.664 2.955 420 680.00 2000.00 0 10 5 5 0.9 .5 03.4 0.8

i 5 0 1.3333 1000 130.81 261.63 0 2 2 2 0.09 .5 0.4 0.5
i 5 + 1.3333 <    147.10 294.20 0 2 2 2 0.09 .5
i 5 . 1.3333 <    147.10 294.20 0 2 2 2 0.09 .5
i 5 . 2.0000 1400 472.58 236.29 1 2 2 5 0.09 .5

i 5 6 1.3333 1000 155.66 311.32 0 2 2 2 0.09 .5 0.4 0.6
i 5 + 1.3333 <    197.11 394.22 0 2 2 2 0.09 .5
i 5 . 1.3333 <    155.66 311.32 0 2 2 2 0.09 .5
i 5 . 3.0000 1500 633.25 316.62 1 2 2 5 0.09 .5

i 5 13 1.3333 1200 233.49 466.99 0 2 2 2 0.09 .5 0.4 0.7
i 5 +  1.3333 <    261.63 523.26 0 2 2 2 0.09 .5
i 5 .  1.3333 <    415.30 830.60 0 2 2 2 0.09 .5
i 5 .  4.0000 1550 556.50 189.21 1 2 2 5 0.09 .5

i 5 21 1.3333 1250 294.20 588.40 0 2 2 2 0.09 .5 0.4 0.6
i 5 +  1.3333 <    368.89 737.79 0 2 2 2 0.09 .5
i 5 .  1.3333 <    466.16 932.32 0 2 2 2 0.09 .5
i 5 .  3.0000 1480 284.26 568.53 1 2 2 5 0.09 .5

i 5 28 1.3333 1400 394.23 788.46 0 2 2 2 0.09 .5 0.4 0.6
i 5 +  2.3333 <    438.98 877.97 0 2 2 2 0.09 .5
i 5 .  5.0000 1550 568.53 284.26 1 2 2 5 0.09 .5

i 15 0 1.3333 1300 134.73 269.47 0 2 2 2 0.09 .5 0.4 0.4
i 15 + 1.3333 <    151.51 303.02 0 2 2 2 0.09 .5
i 15 . 1.3333 <    151.51 303.02 0 2 2 2 0.09 .5
i 15 . 2.0000 1700 486.75 243.37 0 2 2 2 0.09 .5

i 15 6 1.3333 1400 160.32 320.65 0 2 2 2 0.09 .5 0.4 0.4
i 15 + 1.3333 <    203.02 406.04 0 2 2 2 0.09 .5
i 15 . 1.3333 <    160.32 320.65 0 2 2 2 0.09 .5
i 15 . 3.0000 1800 652.24 326.12 0 2 2 2 0.09 .5

i 15 13 1.3333 1500 240.49 480.98 0 2 2 2 0.09 .5 0.4 0.4
i 15 +  1.3333 <    269.47 538.95 0 2 2 2 0.09 .5
i 15 .  1.3333 <    427.75 855.51 0 2 2 2 0.09 .5
i 15 .  4.0000 1850 573.19 286.59 0 2 2 2 0.09 .5

i 15 21 1.3333 1500 303.02 606.05 0 2 2 2 0.09 .5 0.4 0.4
i 15 +  1.3333 <    379.95 759.91 0 2 2 2 0.09 .5
i 15 .  1.3333 <    480.14 960.28 0 2 2 2 0.09 .5
i 15 .  3.0000 1880 292.78 585.57 0 2 2 2 0.09 .5

i 15 28 1.3333 1500 406.05 812.11 0 2 2 2 0.09 .5 0.4 0.4
i 15 +  2.3333 <    452.14 904.29 0 2 2 2 0.09 .5
i 15 .  5.0000 1550 585.58 292.79 0 2 2 2 0.09 .5

s

// < SECTION 5 >
t0 60

i 198 0 37.9
i 199 0 37.9 1

i 3 0 1.0555 700  5000.00 28.00   0 10 5 5 0.9 .5 03.4 0.5
i 3 0 .0555  750  5000.00 28.00   0 10 5 5 0.9 .5
i 3 0 1.777  400  280.00  2000.00 0 10 5 5 0.9 .5
i 3 0 .777   1000 140.00  2000.00 0 10 5 5 0.9 .5

i 3 6 1.0555 700  5000.00 28.00   0 10 5 5 0.9 .5 03.4 0.5
i 3 . .0555  750  5000.00 28.00   0 10 5 5 0.9 .5
i 3 . 1.777  400  280.00  2000.00 0 10 5 5 0.9 .5
i 3 . .777   1000 140.00  2000.00 0 10 5 5 0.9 .5

i 3 13 1.0555 700  5000.00 28.00   0 10 5 5 0.9 .5 03.4 0.5
i 3 .  .0555  750  5000.00 28.00   0 10 5 5 0.9 .5
i 3 .  1.777  400  280.00  2000.00 0 10 5 5 0.9 .5
i 3 .  .777   1000 140.00  2000.00 0 10 5 5 0.9 .5

i 3 21 1.0555 700  5000.00 28.00   0 10 5 5 0.9 .5 03.4 0.5
i 3 .  .0555  750  5000.00 28.00   0 10 5 5 0.9 .5
i 3 .  1.777  400  280.00  2000.00 0 10 5 5 0.9 .5
i 3 .  .777   1000 140.00  2000.00 0 10 5 5 0.9 .5

i 3 28 1.0555 700  5000.00 28.00   0 10 5 5 0.9 .5 03.4 0.5
i 3 .  .0555  750  5000.00 28.00   0 10 5 5 0.9 .5
i 3 .  1.777  400  280.00  2000.00 0 10 5 5 0.9 .5
i 3 .  .777   1000 140.00  2000.00 0 10 5 5 0.9 .5

i 5 0 1.3333 1000 130.81 261.63 0 2 2 2 0.09 .5 0.4 0.5
i 5 + 1.3333 <    147.10 294.20 0 2 2 2 0.09 .5
i 5 . 1.3333 <    147.10 294.20 0 2 2 2 0.09 .5
i 5 . 2.0000 1400 472.58 236.29 1 2 2 5 0.09 .5

i 5 6 1.3333 1000 155.66 311.32 0 2 2 2 0.09 .5 0.4 0.5
i 5 + 1.3333 <    197.11 394.22 0 2 2 2 0.09 .5
i 5 . 1.3333 <    155.66 311.32 0 2 2 2 0.09 .5
i 5 . 3.0000 1500 633.25 316.62 1 2 2 5 0.09 .5

i 5 13 1.3333 1200 233.49 466.99 0 2 2 2 0.09 .5 0.4 0.5
i 5 +  1.3333 <    261.63 523.26 0 2 2 2 0.09 .5
i 5 .  1.3333 <    415.30 830.60 0 2 2 2 0.09 .5
i 5 .  4.0000 1550 556.50 189.21 1 2 2 5 0.09 .5

i 5 21 1.3333 1250 294.20 588.40 0 2 2 2 0.09 .5 0.4 0.5
i 5 +  1.3333 <    368.89 737.79 0 2 2 2 0.09 .5
i 5 .  1.3333 <    466.16 932.32 0 2 2 2 0.09 .5
i 5 .  3.0000 1480 284.26 568.53 1 2 2 5 0.09 .5

i 5 28 1.3333 1300 394.23 788.46 0 2 2 2 0.09 .5 0.4 0.5
i 5 +  2.3333 <    438.98 877.97 0 2 2 2 0.09 .5
i 5 .  5.0000 1550 568.53 284.26 1 2 2 5 0.09 .5

i 15 0 1.3333 1000 134.73 269.47 0 2 2 2 0.09 .5 0.4 0.4
i 15 + 1.3333 <    151.51 303.02 0 2 2 2 0.09 .5
i 15 . 1.3333 <    151.51 303.02 0 2 2 2 0.09 .5
i 15 . 2.0000 1400 486.75 243.37 0 2 2 2 0.09 .5

i 15 6 1.3333 1000 160.32 320.65 0 2 2 2 0.09 .5 0.4 0.4
i 15 + 1.3333 <    203.02 406.04 0 2 2 2 0.09 .5
i 15 . 1.3333 <    160.32 320.65 0 2 2 2 0.09 .5
i 15 . 3.0000 1500 652.24 326.12 0 2 2 2 0.09 .5

i 15 13 1.3333 1200 240.49 480.98 0 2 2 2 0.09 .5 0.4 0.4
i 15 +  1.3333 <    269.47 538.95 0 2 2 2 0.09 .5
i 15 .  1.3333 <    427.75 855.51 0 2 2 2 0.09 .5
i 15 .  4.0000 1550 573.19 286.59 0 2 2 2 0.09 .5

i 15 21 1.3333 1250 303.02 606.05 0 2 2 2 0.09 .5 0.4 0.4
i 15 +  1.3333 <    379.95 759.91 0 2 2 2 0.09 .5
i 15 .  1.3333 <    480.14 960.28 0 2 2 2 0.09 .5
i 15 .  3.0000 1480 292.78 585.57 0 2 2 2 0.09 .5

i 15 28 1.3333 1300 406.05 812.11 0 2 2 2 0.09 .5 0.4 0.4
i 15 +  2.3333 <    452.14 904.29 0 2 2 2 0.09 .5
i 15 .  5.0000 1550 585.58 292.79 0 2 2 2 0.09 .5

i 60 0 1.3333 500 130.81 8 9 0.4 0.4
i .  + 1.3333 <   147.10 8 9 0.4 0.4
i .  . 1.3333 <   147.10 8 9 0.4 0.4
i .  . 2.0000 900 472.58 8 9 0.4 0.5

i 60 6 1.3333 600 155.66 8 9 0.4 0.4
i .  + 1.3333 <   197.11 8 9 0.4 0.4
i .  . 1.3333 <   155.66 8 9 0.4 0.4
i .  . 3.0000 900 633.25 8 9 0.4 0.5

i 60 13 1.3333 700 233.49 8 9 0.4 0.4
i .  +  1.3333 <   261.63 8 9 0.4 0.4
i .  .  1.3333 <   415.30 8 9 0.4 0.4
i .  .  4.0000 900 556.50 8 9 0.4 0.5

i 60 21 1.3333 500 294.20 8 9 0.4 0.4
i .  +  1.3333 <   368.89 8 9 0.4 0.4
i .  .  1.3333 <   466.16 8 9 0.4 0.4
i .  .  3.0000 600 284.26 8 9 0.4 0.5

i 60 28 1.3333 500 394.23 8 9 0.4 0.4
i .  +  2.3333 <   438.98 8 9 0.4 0.4
i .  .  5.0000 600 568.53 8 9 0.4 0.5

s

// < SECTION 6 >

t0 36 11 18

i 16  0 10.2
i 99  0 10.2
i 198 0 10.2

i 7 0 10.0 4000 5.42   10.71  200 0 2 2 0.009 .5 .6
i 7 0 10.0 4000 5.42   10.71  200 0 2 2 0.009 .5 .6
i 8 0 1.5  6000 282.00 352.00 2   2 2 2 0.009 .5 .6
i 9 0 1.5  5000 110.00 880.00 2   2 2 2 0.009 .5 .6
i 9 0 1.5  6000 282.00 352.00 2   2 4 4 0.9   .5 .6
i 9 0 10.0 5000 110.00 880.00 0   2 2 2 0.009 .5 .6

s

// < SECTION 7 >

t0 144 10 4

i 16  0 10.5
i 99  0 10.4
i 198 0 10.4

i 7 0 10 7000 110.00 880.00 0   0 3 3 0.009 .5 .6
i 9 0 10 3000 6.25   11.54  200 2 2 2 0.009 .5 .6
i 9 0 10 3000 5.42   10.71  200 2 2 2 0.009 .5 .6
i 9 0 10 3000 50.42  10.71  200 2 2 2 0.009 .5 .6
e

// < end >
</CsScore>
</CsoundSynthesizer>
