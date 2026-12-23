<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2204-modern.csd: Vibrato from a Delay Line
// Russell Pinkston. From The Csound Book, chapter 22. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 512, 10, 1)  // the shape of the vibrato
Tone@global:i = ftgen(2, 0, 512, 10, 1, .5, .3, .2)  // the sound: five partials

instr 2204                                   // vibrato from a delay line
  depth:i = p7 * p8 / 2                        // p7 is between 0 and .999
  note:a = oscili(linen:k(p4, 0.1, p3, 0.2), cpspch(p5), Tone)
  time:a = p8 / 2 + oscili:a(depth, p6, Sine)        // moves around half of the longest delay
  outall(vdelay(note, time, p8))             // both times are in milliseconds
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  amp  pch   lfohz  depth  maxdlt
i 2204  0     3    0.6  8.00  5      .9     1
i 2204  +     .    .    .     .      .      2
i 2204  +     .    .    .     .      .      3
i 2204  +     .    .    .     .      .      4
</CsScore>
</CsoundSynthesizer>
