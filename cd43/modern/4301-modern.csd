<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 4301-modern.csd: The Single Carrier FM Instrument
// Sal Sofia. From The Csound Book, CD-ROM chapter 43. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i    = ftgen(1, 0, 1024, 9, 1, 1, 0, 1, 1, .05)  // SINE
Trumpet@global:i = ftgen(2, 0, 513, 7, 0, 85.33, 1, 85.33, .75, 85.33, .65, 170.66, .5, 85.33, 0)  // ADSR TRUMPET ENVELOPE
Bell@global:i    = ftgen(5, 0, 513, 5, 1, 12, 1024, 500, 1)  // EXPONENTIAL DECAY, FOR BELLS AND PLUCKS

instr 1                                // single carrier FM
  i1:i = 1 / p3                        // one cycle per duration of note
  i2:i = p7 * p6                       // deviation for index 1
  i3:i = (p8 - p7) * p6                // deviation for index 2
  mpcar:a = oscil:a(p4, i1, p9)        // amplitude envelope of the carrier
  mpmod:a = oscil:a(i3, i1, p10)       // amplitude envelope of the modulator
  mod:a = oscili:a(mpmod + i2, p6, 1)  // modulating oscillator
  sig:a = oscili:a(mpcar, p5 + mod, 1) // carrier oscillator
  ttack:a = linen:a(1, 0.005, p3, 0.02)
  outall sig * ttack
endin
</CsInstruments>
<CsScore>
// BRASS: ALL THE HARMONICS
//ins  strt  dur  amp  car    mod    ndx1  ndx2  cenv  menv
i 1    0     1.5  .3   440    440    0     5     2     2

// CLARINET-LIKE: THE MODULATOR AN OCTAVE BELOW
//ins  strt  dur  amp  car    mod    ndx1  ndx2  cenv  menv
i 1    2     1.5  .3   440    220    0     5     2     2

// PLUCKED
//ins  strt  dur  amp  car    mod    ndx1  ndx2  cenv  menv
i 1    4     1.5  .3   440    440    0     2     5     2

// A BELL: RATIO 1 TO 1.4
//ins  strt  dur  amp  car    mod    ndx1  ndx2  cenv  menv
i 1    6     4    .3   220    308    0     8     5     5

// A WOODEN DRUM
//ins  strt  dur  amp  car    mod    ndx1  ndx2  cenv  menv
i 1    11    .3   .3   220    154    0     20    5     5

// BRASS WITH A STRONG INDEX
//ins  strt  dur  amp  car    mod    ndx1  ndx2  cenv  menv
i 1    12    2    .3   293.3  293.3  1     8     2     2
</CsScore>
</CsoundSynthesizer>
