<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 4303-modern.csd: 26 Steps against 12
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
// THE 26 STEPS OF RETEPLAS
//ins  strt  dur  amp  car     mod     ndx1  ndx2  cenv  menv
i 1    0     .5   .25  220     110     0     2     5     2
i 1    0.18  .5   .25  225.94  112.97  0     2     5     2
i 1    0.36  .5   .25  232.05  116.02  0     2     5     2
i 1    0.54  .5   .25  238.32  119.16  0     2     5     2
i 1    0.72  .5   .25  244.76  122.38  0     2     5     2
i 1    0.9   .5   .25  251.37  125.68  0     2     5     2
i 1    1.08  .5   .25  258.16  129.08  0     2     5     2
i 1    1.26  .5   .25  265.14  132.57  0     2     5     2
i 1    1.44  .5   .25  272.3   136.15  0     2     5     2
i 1    1.62  .5   .25  279.66  139.83  0     2     5     2
i 1    1.8   .5   .25  287.21  143.61  0     2     5     2
i 1    1.98  .5   .25  294.97  147.49  0     2     5     2
i 1    2.16  .5   .25  302.94  151.47  0     2     5     2
i 1    2.34  .5   .25  311.13  155.56  0     2     5     2
i 1    2.52  .5   .25  319.53  159.77  0     2     5     2
i 1    2.7   .5   .25  328.17  164.08  0     2     5     2
i 1    2.88  .5   .25  337.03  168.52  0     2     5     2
i 1    3.06  .5   .25  346.14  173.07  0     2     5     2
i 1    3.24  .5   .25  355.49  177.75  0     2     5     2
i 1    3.42  .5   .25  365.1   182.55  0     2     5     2
i 1    3.6   .5   .25  374.96  187.48  0     2     5     2
i 1    3.78  .5   .25  385.09  192.55  0     2     5     2
i 1    3.96  .5   .25  395.49  197.75  0     2     5     2
i 1    4.14  .5   .25  406.18  203.09  0     2     5     2
i 1    4.32  .5   .25  417.15  208.58  0     2     5     2
i 1    4.5   .5   .25  428.42  214.21  0     2     5     2
i 1    4.68  .5   .25  440     220     0     2     5     2

// THE 12 STEPS OF THE PIANO
//ins  strt  dur  amp  car     mod     ndx1  ndx2  cenv  menv
i 1    6     .7   .25  220     110     0     2     5     2
i 1    6.35  .7   .25  233.08  116.54  0     2     5     2
i 1    6.7   .7   .25  246.94  123.47  0     2     5     2
i 1    7.05  .7   .25  261.63  130.81  0     2     5     2
i 1    7.4   .7   .25  277.18  138.59  0     2     5     2
i 1    7.75  .7   .25  293.66  146.83  0     2     5     2
i 1    8.1   .7   .25  311.13  155.56  0     2     5     2
i 1    8.45  .7   .25  329.63  164.81  0     2     5     2
i 1    8.8   .7   .25  349.23  174.61  0     2     5     2
i 1    9.15  .7   .25  369.99  185     0     2     5     2
i 1    9.5   .7   .25  392     196     0     2     5     2
i 1    9.85  .7   .25  415.3   207.65  0     2     5     2
i 1    10.2  .7   .25  440     220     0     2     5     2

// MAJOR TRIAD IN 12 STEPS
//ins  strt  dur  amp  car     mod     ndx1  ndx2  cenv  menv
i 1    11.5  2.5  .15  220     110     0     2     2     2
i 1    11.5  2.5  .15  277.18  138.59  0     2     2     2
i 1    11.5  2.5  .15  329.63  164.81  0     2     2     2

// IN 26 STEPS, FLAT THIRD
//ins  strt  dur  amp  car     mod     ndx1  ndx2  cenv  menv
i 1    14.5  2.5  .15  220     110     0     2     2     2
i 1    14.5  2.5  .15  272.3   136.15  0     2     2     2
i 1    14.5  2.5  .15  328.17  164.08  0     2     2     2

// IN 26 STEPS, SHARP THIRD
//ins  strt  dur  amp  car     mod     ndx1  ndx2  cenv  menv
i 1    17.5  2.5  .15  220     110     0     2     2     2
i 1    17.5  2.5  .15  279.66  139.83  0     2     2     2
i 1    17.5  2.5  .15  328.17  164.08  0     2     2     2

// JUST INTONATION
//ins  strt  dur  amp  car     mod     ndx1  ndx2  cenv  menv
i 1    20.5  2.5  .15  220     110     0     2     2     2
i 1    20.5  2.5  .15  275     137.5   0     2     2     2
i 1    20.5  2.5  .15  330     165     0     2     2     2
</CsScore>
</CsoundSynthesizer>
