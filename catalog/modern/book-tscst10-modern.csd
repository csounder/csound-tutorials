<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-tscst10-modern.csd: Bells from a Ring Modulator
// Rajmil Fischman. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 7, 0, 32, 1, 64, 0.3, 384, 0)
Tab2@global:i = ftgen(2, 0, 512, 7, 1, 512, 1)
Tab3@global:i = ftgen(3, 0, 512, 7, 0.6799, 32, 0.6799, 160, 1, 384, 0.9808)
Tab4@global:i = ftgen(4, 0, 512, 7, 1, 32, 0.1, 414, 0.11)
Tab5@global:i = ftgen(5, 0, 512, 7, 0, 16, 0.4, 16, 1, 192, 1, 96, 0.3, 160, 0)
Tab6@global:i = ftgen(6, 0, 512, 7, 1, 512, 0.9)
Tab7@global:i = ftgen(7, 0, 512, 7, 0.6799, 32, 0.6799, 100, 1, 124, 0.9808, 300, 0.707)
Tab10@global:i = ftgen(10, 0, 4096, 10, 1)  // CARRIER
Tab11@global:i = ftgen(11, 0, 4096, 10, 1, .9, .8, .7, .6, .5, .6, .7, .8)  // MODULATOR

// TSCST10.orc   ring modulator
// (c) Rajmil Fischman, 1997

instr 11                          // variable parameter amplitude modulation instrument.
  // the following can be made to change in time :
  // overall amplitude, carrier frequency,
  // c/m ratio, fraction of the carrier to
  // be modulated.
  // ; parameter list
  // p4 : max amplitude
  // p5 : highest carrier pitch
  // p6 : max carrier to modulator ratio (c/m)
  // p7 : function table controlling amplitude
  // p8 : function table controlling carrier pitch
  // p9 : function table controlling c/m ratio
  // p10 : function table controlling modulation fraction
  ifr:i = cpspch(p5)              // pitch to frequency conversion
  // ; envelopes
  amp:k = oscil1(0, p4, p3, p7)   // amplitude
  car:k = oscil1(0, ifr, p3, p8)  // carrier freq
  cmr:k = oscil1(0, p6, p3, p9)   // C/M
  kmp:k = oscil1(0, 1, p3, p10)   // modulation fraction
  // ; modulation
  carr:a = oscili:a(1, car, 10)   // carrier
  mod:a = oscili:a(1, car / cmr, 11) // modulator
  outm:a = carr * mod * kmp       // modulated signal
  outnm:a = carr * (1 - kmp)      // unmodulated signal
  // ; mix and output
  outall (amp * (outm + outnm)) / 32768
endin
</CsInstruments>
<CsScore>
// TSCST10.SCO  RING MODULATION EXAMPLES
// (c) Rajmil Fischman, 1997
// PERCUSSIVE SOUND FUNCTIONS
// OVERALL AMPLITUDE
// CARRIER FREQUENCY
// CARRIER TO MODULATOR RATIO
// FRACTION OF CARRIER WHICH IS MODULATED

// Overall amplitude for the sound before last in this section
// CARRIER FREQUENCY
// CARRIER TO MODULATOR RATIO
// CARRIER AND MODULATOR FUNCTIONS
//                p3   p4     p5      p6    p7   p8   p9   p10
// Instr   start  dur  max    highest max   amp  carr c/m  mod fr
//                     amp    carr    c/m   func func func func
// PITCH
//SOUND TYPE 1   -     CHANGE IN DURATION AND MODULATION INDEX
i 11    0    0.1 10000 8.00   3  1        2   3          4
i 11    +    0.1 >     .      3  .        .   .          .
i 11    +    0.1 >     .      3  .        .   .          .
i 11    +    0.2 >     .      4  .        .   .          .
i 11    +    0.3 >     .      5  .        .   .          .
i 11    +    0.4 >     .      6  .        .   .          .
i 11    +    0.5 15000 .      7  .        .   .          .
i 11    +    0.6 >     .      8  .        .   .          .
i 11    +    0.7 >     .      9  .        .   .          .
i 11    +    4.7 >     .      9  .        .   .          .
// Sound type 2 - ends with gradual change in modulation index
i 11 5.2    0.1 6000  8.11    3     1 2 3 4
i 11 5.53   .   >     9.03    .     . . . .
i 11 5.86   .   >     10.02   .     . . . .
i 11 6.16   .   >     9.06    .     . . . .
i 11 6.42   .   10000 8.10    .     . . . .
i 11 6.66   .   >     9.09    .     . . . .
i 11 6.86   .   >     9.09    .     . . . .
i 11 5.53   .08 >     9.09    .     . . . .
i 11 +      .08 >     9.09    .     . . . .
i 11 +      .08 >     9.09    .     . . . .
i 11 +      .08 >     9.09    .     . . . .
i 11 +      .08 >     9.09    .     . . . .
i 11 +      .08 >     9.09    .     . . . .
i 11 +      .08 >     9.09    .     . . . .
i 11 +      .08 >     9.09    .     . . . .
i 11 +      .08 >     9.09    .     . . . .
i 11 +      .08 >     9.09    .     . . . .
i 11 +      .08 >     9.09    .     . . . .
i 11 +      .08 >     9.09    .     . . . .
i 11 +      .08 >     9.09    3     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 8000  9.09    >     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 >     9.09    0.34  . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 >     9.09    >     . . . .
i 11 +      .08 10000 9.09    1.5   . . . .
i 11 +      .08 >     9.090   >     . . . .
i 11 +      .08 >     9.089   >     . . . .
i 11 +      .08 >     9.0910  >     . . . .
i 11 +      .08 >     9.0890  >     . . . .
i 11 +      .08 >     9.0915  >     . . . .
i 11 +      .08 >     9.0885  >     . . . .
i 11 +      .08 >     9.0920  >     . . . .
i 11 +      .08 14000 9.0880  >     . . . .
i 11 +      .08 >     9.0925  >     . . . .
i 11 +      .08 >     9.0875  >     . . . .
i 11 +      .08 >     9.0930  >     . . . .
i 11 +      .08 >     9.0870  >     . . . .
i 11 +      .08 >     9.0935  >     . . . .
i 11 +      .08 >     9.0865  >     . . . .
i 11 +      .08 >     9.0940  >     . . . .
i 11 +      .08 >     9.0860  >     . . . .
i 11 +      .08 >     9.0945  >     . . . .
i 11 +      .08 >     9.0855  >     . . . .
i 11 +      .08 >     9.0950  >     . . . .
i 11 +      .08 >     9.0850  >     . . . .
i 11 +      .08 >     9.0955  >     . . . .
i 11 +      .08 >     9.0845  >     . . . .
i 11 +      .08 >     9.0960  >     . . . .
i 11 +      .08 >     9.0840  >     . . . .
i 11 +      .08 >     9.0965  >     . . . .
i 11 +      .08 >     9.0835  >     . . . .
i 11 +      .08 >     9.0970  4.43  . . . .
i 11 +      .08 >     9.08    >     . . . .
i 11 +      .08 >     9.0980  >     . . . .
i 11 +      .08 >     9.0730  >     . . . .
i 11 +      .08 >     9.10    >     . . . .
i 11 +      .08 >     9.0590  >     . . . .
i 11 +      .08 >     9.1040  >     . . . .
i 11 +      .08 >     9.0310  >     . . . .
i 11 +      .08 >     9.1120  >     . . . .
i 11 +      .08 >     8.0950  >     . . . .
i 11 +      .08 >     10.0060 >     . . . .
i 11 +      .08 20000 10.0824 2.3   . . . .
i 11 12.015 2   3000  10.0899 1.001 5 6 7 .
i 11 12.024 2.7 4000  11      9     . . . .
e
</CsScore>
</CsoundSynthesizer>
