<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-fof-udo-modern.csd: Five Formants in a UDO
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// value display boxes label | width | height | x  | y

// sliders       min   |  max | exp | type |  disp   | width | height | x  | y
gvibdep@global:k init 0                                   // Vibrato Depth, 0 to 0.4
gvowel@global:k init 0                                    // Vowel (A-E-I-O-U), 0 to 1
goct@global:k init 0                                      // Octave Division, 0 to 4

// counters     min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gvoice@global:k init 0                                    // Voice, 0 to 4
// text boxes          type | font | size | width | height | x | y

// create a fltk virtual keyboard within this window

// text boxes              type | font | size | width | height | x | y

// set initial values for valuators  value | handle

opcode fofx5(fund:k, vowel:k, oct:k, ivoice:i):a

  sine:i = ftgenonce(0, 0, 4096, 10, 1)                   // sine wave
  iexp:i = ftgenonce(0, 0, 1024, 19, 0.5, 0.5, 270, 0.5)  // exponential curve used to define the envelope shape of FOF pulses

  // function tables storing data for various voice formants
  // bass
  BF1:i = ftgentmp(0, 0, 8, -2, 600, 400, 250, 400, 350)  // freq
  BF2:i = ftgentmp(0, 0, 8, -2, 1040, 1620, 1750, 750, 600) // freq
  BF3:i = ftgentmp(0, 0, 8, -2, 2250, 2400, 2600, 2400, 2400) // freq
  BF4:i = ftgentmp(0, 0, 8, -2, 2450, 2800, 3050, 2600, 2675) // freq
  BF5:i = ftgentmp(0, 0, 8, -2, 2750, 3100, 3340, 2900, 2950) // freq

  BDb1:i = ftgentmp(0, 0, 8, -2, 0, 0, 0, 0, 0)           // dB
  BDb2:i = ftgentmp(0, 0, 8, -2, -7, -12, -30, -11, -20)  // dB
  BDb3:i = ftgentmp(0, 0, 8, -2, -9, -9, -16, -21, -32)   // dB
  BDb4:i = ftgentmp(0, 0, 8, -2, -9, -12, -22, -20, -28)  // dB
  BDb5:i = ftgentmp(0, 0, 8, -2, -20, -18, -28, -40, -36) // dB

  BBW1:i = ftgentmp(0, 0, 8, -2, 60, 40, 60, 40, 40)      // band width
  BBW2:i = ftgentmp(0, 0, 8, -2, 70, 80, 90, 80, 80)      // band width
  BBW3:i = ftgentmp(0, 0, 8, -2, 110, 100, 100, 100, 100) // band width
  BBW4:i = ftgentmp(0, 0, 8, -2, 120, 120, 120, 120, 120) // band width
  BBW5:i = ftgentmp(0, 0, 8, -2, 130, 120, 120, 120, 120) // band width
  // tenor
  TF1:i = ftgentmp(0, 0, 8, -2, 650, 400, 290, 400, 350)  // freq
  TF2:i = ftgentmp(0, 0, 8, -2, 1080, 1700, 1870, 800, 600) // freq
  TF3:i = ftgentmp(0, 0, 8, -2, 2650, 2600, 2800, 2600, 2700) // freq
  TF4:i = ftgentmp(0, 0, 8, -2, 2900, 3200, 3250, 2800, 2900) // freq
  TF5:i = ftgentmp(0, 0, 8, -2, 3250, 3580, 3540, 3000, 3300) // freq

  TDb1:i = ftgentmp(0, 0, 8, -2, 0, 0, 0, 0, 0)           // dB
  TDb2:i = ftgentmp(0, 0, 8, -2, -6, -14, -15, -10, -20)  // dB
  TDb3:i = ftgentmp(0, 0, 8, -2, -7, -12, -18, -12, -17)  // dB
  TDb4:i = ftgentmp(0, 0, 8, -2, -8, -14, -20, -12, -14)  // dB
  TDb5:i = ftgentmp(0, 0, 8, -2, -22, -20, -30, -26, -26) // dB

  TBW1:i = ftgentmp(0, 0, 8, -2, 80, 70, 40, 40, 40)      // band width
  TBW2:i = ftgentmp(0, 0, 8, -2, 90, 80, 90, 80, 60)      // band width
  TBW3:i = ftgentmp(0, 0, 8, -2, 120, 100, 100, 100, 100) // band width
  TBW4:i = ftgentmp(0, 0, 8, -2, 130, 120, 120, 120, 120) // band width
  TBW5:i = ftgentmp(0, 0, 8, -2, 140, 120, 120, 120, 120) // band width
  // counter tenor
  CTF1:i = ftgentmp(0, 0, 8, -2, 660, 440, 270, 430, 370) // freq
  CTF2:i = ftgentmp(0, 0, 8, -2, 1120, 1800, 1850, 820, 630) // freq
  CTF3:i = ftgentmp(0, 0, 8, -2, 2750, 2700, 2900, 2700, 2750) // freq
  CTF4:i = ftgentmp(0, 0, 8, -2, 3000, 3000, 3350, 3000, 3000) // freq
  CTF5:i = ftgentmp(0, 0, 8, -2, 3350, 3300, 3590, 3300, 3400) // freq

  TBDb1:i = ftgentmp(0, 0, 8, -2, 0, 0, 0, 0, 0)          // dB
  TBDb2:i = ftgentmp(0, 0, 8, -2, -6, -14, -24, -10, -20) // dB
  TBDb3:i = ftgentmp(0, 0, 8, -2, -23, -18, -24, -26, -23) // dB
  TBDb4:i = ftgentmp(0, 0, 8, -2, -24, -20, -36, -22, -30) // dB
  TBDb5:i = ftgentmp(0, 0, 8, -2, -38, -20, -36, -34, -30) // dB

  TBW1 = ftgentmp(0, 0, 8, -2, 80, 70, 40, 40, 40)        // band width
  TBW2 = ftgentmp(0, 0, 8, -2, 90, 80, 90, 80, 60)        // band width
  TBW3 = ftgentmp(0, 0, 8, -2, 120, 100, 100, 100, 100)   // band width
  TBW4 = ftgentmp(0, 0, 8, -2, 130, 120, 120, 120, 120)   // band width
  TBW5 = ftgentmp(0, 0, 8, -2, 140, 120, 120, 120, 120)   // band width
  // alto
  AF1:i = ftgentmp(0, 0, 8, -2, 800, 400, 350, 450, 325)  // freq
  AF2:i = ftgentmp(0, 0, 8, -2, 1150, 1600, 1700, 800, 700) // freq
  AF3:i = ftgentmp(0, 0, 8, -2, 2800, 2700, 2700, 2830, 2530) // freq
  AF4:i = ftgentmp(0, 0, 8, -2, 3500, 3300, 3700, 3500, 2500) // freq
  AF5:i = ftgentmp(0, 0, 8, -2, 4950, 4950, 4950, 4950, 4950) // freq

  ADb1:i = ftgentmp(0, 0, 8, -2, 0, 0, 0, 0, 0)           // dB
  ADb2:i = ftgentmp(0, 0, 8, -2, -4, -24, -20, -9, -12)   // dB
  ADb3:i = ftgentmp(0, 0, 8, -2, -20, -30, -30, -16, -30) // dB
  ADb4:i = ftgentmp(0, 0, 8, -2, -36, -35, -36, -28, -40) // dB
  ADb5:i = ftgentmp(0, 0, 8, -2, -60, -60, -60, -55, -64) // dB

  ABW1:i = ftgentmp(0, 0, 8, -2, 50, 60, 50, 70, 50)      // band width
  ABW2:i = ftgentmp(0, 0, 8, -2, 60, 80, 100, 80, 60)     // band width
  ABW3:i = ftgentmp(0, 0, 8, -2, 170, 120, 120, 100, 170) // band width
  ABW4:i = ftgentmp(0, 0, 8, -2, 180, 150, 150, 130, 180) // band width
  ABW5:i = ftgentmp(0, 0, 8, -2, 200, 200, 200, 135, 200) // band width
  // soprano
  SF1:i = ftgentmp(0, 0, 8, -2, 800, 350, 270, 450, 325)  // freq
  SF2:i = ftgentmp(0, 0, 8, -2, 1150, 2000, 2140, 800, 700) // freq
  SF3:i = ftgentmp(0, 0, 8, -2, 2900, 2800, 2950, 2830, 2700) // freq
  SF4:i = ftgentmp(0, 0, 8, -2, 3900, 3600, 3900, 3800, 3800) // freq
  SF5:i = ftgentmp(0, 0, 8, -2, 4950, 4950, 4950, 4950, 4950) // freq

  SDb1:i = ftgentmp(0, 0, 8, -2, 0, 0, 0, 0, 0)           // dB
  SDb2:i = ftgentmp(0, 0, 8, -2, -6, -20, -12, -11, -16)  // dB
  SDb3:i = ftgentmp(0, 0, 8, -2, -32, -15, -26, -22, -35) // dB
  SDb4:i = ftgentmp(0, 0, 8, -2, -20, -40, -26, -22, -40) // dB
  SDb5:i = ftgentmp(0, 0, 8, -2, -50, -56, -44, -50, -60) // dB

  SBW1:i = ftgentmp(0, 0, 8, -2, 80, 60, 60, 70, 50)      // band width
  SBW2:i = ftgentmp(0, 0, 8, -2, 90, 90, 90, 80, 60)      // band width
  SBW3:i = ftgentmp(0, 0, 8, -2, 120, 100, 100, 100, 170) // band width
  SBW4:i = ftgentmp(0, 0, 8, -2, 130, 150, 120, 130, 180) // band width
  SBW5:i = ftgentmp(0, 0, 8, -2, 140, 200, 120, 135, 200) // band width

  ivoice = limit:i(ivoice, 0, 4)                          // PROTECT AGAINST OUT OF RANGE VALUES FOR ivoice
  // create a macro for each formant to reduce code repetition

  // execute macro multiple times
  nvals:i = 4
  k1form:k = tablei:k(vowel * nvals, BF1 + (ivoice * 15) + 1 - 1)
  k1db:k = tablei:k(vowel * nvals, BDb1 + (ivoice * 15) + 1 - 1)
  k1amp:k = ampdb(k1db)
  k1band:k = tablei:k(vowel * nvals, BBW1 + (ivoice * 15) + 1 - 1)
  nvals = 4
  k2form:k = tablei:k(vowel * nvals, BF1 + (ivoice * 15) + 2 - 1)
  k2db:k = tablei:k(vowel * nvals, BDb1 + (ivoice * 15) + 2 - 1)
  k2amp:k = ampdb(k2db)
  k2band:k = tablei:k(vowel * nvals, BBW1 + (ivoice * 15) + 2 - 1)
  nvals = 4
  k3form:k = tablei:k(vowel * nvals, BF1 + (ivoice * 15) + 3 - 1)
  k3db:k = tablei:k(vowel * nvals, BDb1 + (ivoice * 15) + 3 - 1)
  k3amp:k = ampdb(k3db)
  k3band:k = tablei:k(vowel * nvals, BBW1 + (ivoice * 15) + 3 - 1)
  nvals = 4
  k4form:k = tablei:k(vowel * nvals, BF1 + (ivoice * 15) + 4 - 1)
  k4db:k = tablei:k(vowel * nvals, BDb1 + (ivoice * 15) + 4 - 1)
  k4amp:k = ampdb(k4db)
  k4band:k = tablei:k(vowel * nvals, BBW1 + (ivoice * 15) + 4 - 1)
  nvals = 4
  k5form:k = tablei:k(vowel * nvals, BF1 + (ivoice * 15) + 5 - 1)
  k5db:k = tablei:k(vowel * nvals, BDb1 + (ivoice * 15) + 5 - 1)
  k5amp:k = ampdb(k5db)
  k5band:k = tablei:k(vowel * nvals, BBW1 + (ivoice * 15) + 5 - 1)
  ris:i = 0.003
  dur:i = 0.02
  dec:i = 0.007
  olaps:i = 14850
  fna:i = sine
  fnb:i = iexp
  totdur:i = 3600
  // FOF
  a1:a = fof(k1amp, fund, k1form, oct, k1band, ris, dur, dec, olaps, fna, fnb, totdur)
  a2:a = fof(k2amp, fund, k2form, oct, k2band, ris, dur, dec, olaps, fna, fnb, totdur)
  a3:a = fof(k3amp, fund, k3form, oct, k3band, ris, dur, dec, olaps, fna, fnb, totdur)
  a4:a = fof(k4amp, fund, k4form, oct, k4band, ris, dur, dec, olaps, fna, fnb, totdur)
  a5:a = fof(k5amp, fund, k5form, oct, k5band, ris, dur, dec, olaps, fna, fnb, totdur)

  // out
  sig:a = (a1 + a2 + a3 + a4 + a5) / 5
  xout sig
endop

instr 1
  cps:i = cpsmidinn(p4)                                   // interpret MIDI note as a frequency value
  num:i = p4
  vib:k = lfo:k(gvibdep, 5, 0)                            // vibrato function
  porttime:k = linseg:k(0, 0.001, 0.01)
  vowel:k = portk(gvowel, porttime)
  sig:a = fofx5(cps * semitone(vib), vowel, goct, i(gvoice)) // CALL fofx5 UDO
  env:k = linsegr:k(0, 0.1, 1, 0.1, 0)                    // amplitude envelope
  outall sig * env                                        // send audio to output
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
