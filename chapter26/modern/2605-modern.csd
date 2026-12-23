<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2605-modern.csd: Lowpass Filters
// R. Erik Spjut. From The Csound Book, chapter 26. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Low3k@global:i    = ftgen(1, 0, 0, -1, "lowPass3kHz.aif", 0, 0, 0)  // a lowpass filter at 3 kHz
Low1k@global:i    = ftgen(2, 0, 0, -1, "lowPass1kHz.aif", 0, 0, 0)  // a lowpass filter at 1 kHz
Low300@global:i   = ftgen(3, 0, 0, -1, "lowPass300Hz.aif", 0, 0, 0)  // a lowpass filter at 300 Hz
RimShot@global:i  = ftgen(4, 0, 0, -1, "rimShot.aif", 0, 0, 0)  // a rim shot
BassDrum@global:i = ftgen(5, 0, 0, -1, "bassDrum.aif", 0, 0, 0)  // a bass drum

instr 2605                                   // lowpass demos
  outall(ftconv:a(soundin:a(p5), p6, 1024) * p4)
endin
</CsInstruments>
<CsScore>
// A lowpass filter at 3 kHz
//ins   strt   dur   scale  signal       response
i 2605  0      0.72  .1     "hello.aif"  1
i 2605  1.22   2.86  .1     "fox.aif"    1

// A lowpass filter at 1 kHz
//ins   strt   dur   scale  signal       response
i 2605  4.58   0.72  .041   "hello.aif"  2
i 2605  5.8    2.86  .041   "fox.aif"    2

// A lowpass filter at 300 Hz
//ins   strt   dur   scale  signal       response
i 2605  9.16   0.72  .038   "hello.aif"  3
i 2605  10.38  2.86  .037   "fox.aif"    3

// A rim shot
//ins   strt   dur   scale  signal       response
i 2605  13.74  1.16  .018   "hello.aif"  4
i 2605  15.4   3.3   .018   "fox.aif"    4

// A bass drum
//ins   strt   dur   scale  signal       response
i 2605  19.2   0.8   .035   "hello.aif"  5
i 2605  20.5   2.95  .016   "fox.aif"    5
</CsScore>
</CsoundSynthesizer>
