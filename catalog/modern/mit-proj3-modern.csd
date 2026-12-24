<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-proj3-modern.csd: One Set of Pitches, Many Timbres
// Beth Leibowitz. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 256, 10, 1)
Tab2@global:i = ftgen(2, 0, 257, 7, 0, 256, 1)

// beth leibowitz mid-term project
// an FM instrument with time dependent index of modulation
// and score controlled fc/fm ratio

instr 1

  ifc:i = p6 * cpspch(p5)                               // carrier frequency
  ifm:i = p7 * cpspch(p5)                               // modulation frequency
  ndx:k = envlpx:k(11, p3 / 2, p3, p3 / 2, 2, 1, 0.01)  // F2 is straight line
  amp:k = envlpx:k(0.183, 0.1 * p3, p3, 0.2 * p3, 2, 0.8, 0.01)
  mod:a = oscil:a(ndx * ifm, ifm, 1)                    // F1 is simple sine wave
  sig:a = oscil:a(amp, ifc + mod, 1)
  sigo:a = tone(sig, 9000)                              // i don't want foldover as an added factor.
  outall sigo
endin
</CsInstruments>
<CsScore>
// BETH LEIBOWITZ
// Mid-term project -- the score for my fm instrument
// A SINGLE SET OF PITCHES, MANY TIMBRES

i 1 0  7 0 7.07 1 1
i 1 6  . . .    1 2
i 1 12 . . .    1 3
i 1 18 . . .    2 3
i 1 24 . . .    2 5
i 1 30 . . .    4 5
i 1 36 . . .    4 7
i 1 42 . . .    5 7
i 1 +  . . .    6 7
i 1 .  . . .    6 1
i 1 .  . . .    3 1
i 1 .  . . .    1 1

i 1 0  7 0 7.10 1 1
i 1 6  . . .    1 2
i 1 12 . . .    1 3
i 1 18 . . .    2 3
i 1 24 . . .    2 5
i 1 30 . . .    4 5
i 1 36 . . .    4 7
i 1 42 . . .    5 7
i 1 +  . . .    6 7
i 1 .  . . .    6 1
i 1 .  . . .    3 1
i 1 .  . . .    1 1

i 1 0  7 0 7.02 1 1
i 1 6  . . .    1 2
i 1 12 . . .    1 3
i 1 18 . . .    2 3
i 1 24 . . .    2 5
i 1 30 . . .    4 5
i 1 36 . . .    4 7
i 1 42 . . .    5 7
i 1 +  . . .    6 7
i 1 .  . . .    6 1
i 1 .  . . .    3 1
i 1 .  . . .    1 1
e
</CsScore>
</CsoundSynthesizer>
