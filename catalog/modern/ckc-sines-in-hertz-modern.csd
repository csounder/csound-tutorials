<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ckc-sines-in-hertz-modern.csd: Pitch in Hertz: The Harmonic Series
// Andrew Horner and Lydia Ayers. From The Csound Catalog: Cooking with Csound, by Horner and Ayers. Modern (Csound 7) style.
// From the book Cooking with Csound by Horner and Ayers (A-R Editions): https://www.areditions.com/horner-cooking-with-csound-das018.html

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab5@global:i = ftgen(5, 0, 8193, -9, 1, 1.000, 0)  // sine wave

// hertz.orc (in the pitch subdirectory on the CD-ROM)

instr 2                              // sine wave - input pitch in Hertz

  iamp:i = p4                        // p4 controls the amplitude
  freq:i = p5                        // pitch in Hertz
  att:i = p6                         // attack duration
  dec:i = p7                         // decay duration
  sus:i = p3 - att - dec             // sustain is the remaining duration
  wave:i = 5                         // function table number in score

  amp:a = linseg:a(0, att, iamp, sus, iamp, dec, 0, 1, 0) // amplitude envelope
  sig:a = oscili:a(amp, freq, wave)  // signal
  outall sig                         // output
endin
</CsInstruments>
<CsScore>
// score written for this library
// the harmonic series over 110 Hz, and then the same notes together
i 2 0    .5   .275  110  .02 .1
i 2 0.4  .5   .264  220  .02 .1
i 2 0.8  .5   .253  330  .02 .1
i 2 1.2  .5   .243  440  .02 .1
i 2 1.6  .5   .232  550  .02 .1
i 2 2    .5   .221  660  .02 .1
i 2 2.4  .5   .211  770  .02 .1
i 2 2.8  .5   .2    880  .02 .1
i 2 3.2  .5   .189  990  .02 .1
i 2 3.6  .5   .179  1100 .02 .1
i 2 4    .5   .168  1210 .02 .1
i 2 4.4  .5   .157  1320 .02 .1
i 2 4.8  .5   .146  1430 .02 .1
i 2 5.2  .5   .136  1540 .02 .1
i 2 5.6  .5   .125  1650 .02 .1
i 2 6    .5   .114  1760 .02 .1
i 2 7    5    .0793 110  .3  2
i 2 7.05 4.95 .0588 220  .3  2
i 2 7.1  4.9  .0467 330  .3  2
i 2 7.15 4.85 .0387 440  .3  2
i 2 7.2  4.8  .0331 550  .3  2
i 2 7.25 4.75 .0288 660  .3  2
i 2 7.3  4.7  .0256 770  .3  2
i 2 7.35 4.65 .023  880  .3  2
i 2 7.4  4.6  .0209 990  .3  2
i 2 7.45 4.55 .0191 1100 .3  2
i 2 7.5  4.5  .0176 1210 .3  2
i 2 7.55 4.45 .0164 1320 .3  2
i 2 7.6  4.4  .0153 1430 .3  2
i 2 7.65 4.35 .0143 1540 .3  2
i 2 7.7  4.3  .0135 1650 .3  2
i 2 7.75 4.25 .0127 1760 .3  2
e
</CsScore>
</CsoundSynthesizer>
