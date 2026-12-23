<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2813-modern.csd: VPVOC as a Filter
// Richard Karpen. From The Csound Book, chapter 28. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Lowpass@global:i  = ftgen(2, 0, 512, 5, 1, 512, .001)  // lowpass
Lowshelf@global:i = ftgen(3, 0, 512, 7, 1, 100, 1, 1, 0, 411, 0)  // lowshelf
Bandpass@global:i = ftgen(4, 0, 512, 5, .001, 256, 1, 256, .001)  // bandpass, centered around bin 256
HalfSine@global:i = ftgen(5, 0, 512, 9, .5, 1, 0)  // bandpass, a half-sine

instr 2813                                   // a table shapes the spectrum
  outall(vpvoc(line:k(0, p3, p4), 1, "violin.pvx", 0, p5) * p6)
endin
</CsInstruments>
<CsScore>
// LOWPASS
//ins   strt  dur  srcdur  table  gain
i 2813  0     5    1       2      1.2

// LOWSHELF
//ins   strt  dur  srcdur  table  gain
i 2813  5.2   5    1       3      .93

// BANDPASS, EXPONENTIAL
//ins   strt  dur  srcdur  table  gain
i 2813  10.4  5    1       4      8.2

// BANDPASS, HALF-SINE
//ins   strt  dur  srcdur  table  gain
i 2813  15.6  5    1       5      5
</CsScore>
</CsoundSynthesizer>
