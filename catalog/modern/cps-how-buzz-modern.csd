<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-how-buzz-modern.csd: Buzz
// Huey How. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // function table for instr 1

// untitled.csd
// Huey How
// July 14th, 2003
// composition using buzz opcode

instr 1

  dur:i = p3
  amp:i = ampdb(p4)
  frq:i = p5

  env:k = linseg:k(1, dur / 3, 0.75, dur / 3, 0.75, dur / 3, 0.0001)
  trans:k = line:k(p7, p3, p8)
  sig:a = buzz(amp, frq, trans, p6)
  sig = sig * env

  kpan:k = oscil:k(p9, p10, p11)

  outs (sig * (1 - kpan)) / 50412, (sig * kpan) / 50412

endin
</CsInstruments>
<CsScore>
// instr  str       dur    amp(p4)    frq(p5)   fn(p6) #harmStr(p7) #harmEnd(p8) ampOsc(p9) freqOsc(p10) fnOsc(p11)
// intro
i 1 0 3 87 80 1 1 2  1 0.5   1
i . 3 3 80 20 . . 30 . 0.125 .
s

// insert silence (replacing dummy-f)
i 1 0 4 0 1 1 1 1 1 1 1
s

// theme
i 1 0  22 80 60 1 1 2  1 1     1
i . 5  11 .  31 . . 65 . 0.125 .
i . 10 3  .  40 . . 25 . 2     .
i . 12 4  .  45 . . .  . 0.125 .
i . 13 5  .  53 . . .  . 0.875 .
i . 14 6  .  61 . . 45 . 4     .
s

// re-statement
i 1 0 8 80 60 1 1 2  1 1     1
i . 1 4 .  45 . . 25 . 0.125 .
i . 2 . .  53 . . .  . 0.875 .
i . 3 3 .  61 . . .  . 4     .
s

// variation I
i 1 0 4 80 61 1 1 25 1 4     1
i . 1 . .  53 . . .  . 0.875 .
i . 2 . .  45 . . .  . 0.125 .
i . 3 2 .  60 . . 2  . 1     .
s

// variation II
i 1 0 4 80 61 1 10 1 1 4     1
i . 2 . >  53 . .  . . 0.875 .
i . 5 . .  45 . .  . . 0.125 .
i . 8 1 85 60 . 20 2 . 1     .
s

// climax
i 1 0 4 85 122 1 50 1 1 4 1
// ending
i 1 0 10 80 60 1 1 2 1 0.5 1
e
</CsScore>
</CsoundSynthesizer>
