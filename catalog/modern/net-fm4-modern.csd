<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-fm4-modern.csd: FM with Two Modulators
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 7, 0, 85.33, 1, 85.33, .75, 85.33, .65, 170.66, .50, 85.33, 0)
Tab3@global:i = ftgen(3, 0, 513, 7, 0, 100, 1, 392, .9, 20, 0)
Tab4@global:i = ftgen(4, 0, 513, 7, 0, 100, 1, 412, 1)
Tab5@global:i = ftgen(5, 0, 513, 5, 1, 512, .001)
Tab6@global:i = ftgen(6, 0, 513, 5, .7, 16, .8, 48, 1, 64, .8, 128, .2, 256, .001)
Tab7@global:i = ftgen(7, 0, 513, 7, 0, 12, 1, 52, 0, 460, 0)

// Complex fm: 2 modulators modulating a single carrier
// p4  = amplitude of output wave
// p5  = carrier frequency specified in Hz
// p6  = modulating frequency for mod #1 specified in Hz
// p7  = modulating frequency for mod #2 specified in Hz
// p8  = carrier envelope function
// p9  = modulator #1 envelope function
// p10 = modulator #2 envelope function
// p11 = modulation index 1 for modulator 1 - the minimum modulation
// p12 = modulation index 2 for modulator 1 - the peak modulation
// p13 = modulation index 1 for modulator 2 - the minimum modulation
// p14 = modulation index 2 for modulator 2 - the peak modulation
instr 1
  i1:i = 1 / p3                          // one cycle of function per note dur
  i2:i = p11 * p6                        // deviation for index 1 of mod 1
  i3:i = (p12 - p11) * p6                // deviation for index 2 of mod 1
  i4:i = p13 * p7                        // deviation for index 1 of mod 2
  i5:i = (p14 - p13) * p7                // deviation for index 2 of mod 2
  mpcar:a = oscil:a(p4, i1, p8)          // amplitude envelope for the carrier
  mpmod1:a = oscil:a(i3, i1, p9)         // amplitude envelope for MODULATOR1
  mpmod2:a = oscil:a(i5, i1, p10)        // amplitude envelope for MODULATOR2
  mod1:a = oscili:a(mpmod1 + i2, p6, 1)  // modulating oscillator 1
  mod2:a = oscili:a(mpmod2 + i4, p7, 1)  // modulating oscillator 2
  mod:a = mod1 + mod2
  sig:a = oscili:a(mpcar, p5 + mod, 1)   // carrier oscillator
  outall sig
endin
</CsInstruments>
<CsScore>
// Sine Wave
// ADSR Trumpet Envelope - fig 1.11
// AR Woodwind Envelope for Carrier - fig 1.12
// Gated Woodwind Envelope for Modulator - fig 1.13
// Exponential decaying envelope for bell-like timbres.
// Modification of Exponential envelope for drumlike sounds
// Modulator envelope for wood-drum sounds
//   st  dur  amp     Fc    Fm1  Fm2 Ceg M1eg M2eg M1ndx1 M1ndx2 M2ndx1 M2ndx2

i 1 0 .6 .854 440 440 220 2 2 2 0 4 2 6
i . 1 6
i . 8 .6 .    220 440 880 3 5 5 2 6 0 6
i . 9 6
s
i 1 0 .6 .854 110 880 55  3 6 6 0 8  2 12
i . 1 6
i . 8 .6 .    220 440 110 6 7 7 2 22 5 16
i . 9 6
e
</CsScore>
</CsoundSynthesizer>
