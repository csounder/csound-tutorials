<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 604-modern.csd: A Brighter Wave for a Louder Note
// Stephen David Beck. From The Csound Book, chapter 6. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Partials3@global:i  = ftgen(1, 0, 512, 10, 1, .5, .25)  // 3 partials
Partials4@global:i  = ftgen(2, 0, 512, 10, 1, .5, .25, .125)  // 4 partials
Partials5@global:i  = ftgen(3, 0, 512, 10, 1, .6, .3, .15, .075)  // 5 partials
Partials6@global:i  = ftgen(4, 0, 512, 10, 1, .7, .35, .165, .0825, .04125)  // 6 partials
Partials7@global:i  = ftgen(5, 0, 512, 10, 1, .8, .5, .3, .2, .1, .05)  // 7 partials
Partials9@global:i  = ftgen(6, 0, 512, 10, 1, .8, .6, .4, .3, .2, .1, .05, .025)  // 9 partials
Partials11@global:i = ftgen(7, 0, 512, 10, 1, .8, .8, .6, .6, .4, .4, .2, .2, .1, .1)  // 11 partials
Partials12@global:i = ftgen(8, 0, 512, 10, 1, .9, 1, .9, .7, .6, .5, .4, .3, .2, .1, .05)  // 12 partials
Partials13@global:i = ftgen(9, 0, 512, 10, 1, .9, 1, .9, 1, .9, .8, .7, .6, .7, .6, .5, .4)  // 13 partials
Partials14@global:i = ftgen(10, 0, 512, 10, 1, 1, 1, .9, 1, 1, .8, 1, .6, .7, .6, .5, .4, .3)  // 14 partials
LevelMap@global:i   = ftgen(99, 0, 128, -17, 0, 1, 45, 2, 60, 3, 70, 4, 75, 5, 80, 6, 83, 7, 86, 8, 89, 9, 91, 10)  // which table to use at each level

instr 604                                    // amplitude controlled timbre mapping
  level:i = p4                                 // in dB, where 96 is full scale
  freq:i = cpspch(p5)

  wave:i = table(level, LevelMap)            // picks one of tables 1 to 10
  env:k = linen(ampdbfs(level - 96), p3 * 0.1, p3, p3 * 0.1)
  outall(oscil(env, freq, wave))
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  dB  pch
i 604  0     1    50  8.00
i 604  +     .    55  .
i 604  +     .    65  .
i 604  +     .    72  .
i 604  +     .    77  .
i 604  +     .    81  .
i 604  +     .    84  .
i 604  +     .    88  .
i 604  +     .    90  .
i 604  +     .    89  .
</CsScore>
</CsoundSynthesizer>
