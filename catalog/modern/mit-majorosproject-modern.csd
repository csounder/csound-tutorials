<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-majorosproject-modern.csd: Three Illusions
// Majoros. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 256, 10, 1)  // SINUSOID
Tab3@global:i = ftgen(3, 0, 1024, 10, 1, 0, 2.1, 0, 1, 0, 1.3, 0, 0.5)  // ONE TIMBRE
Tab4@global:i = ftgen(4, 0, 1024, 10, 1, 0.5, 0.25, 0.125, 0.0625, 0.03125)  // ANOTHER

instr 1
  env:k = linen:k(p6, 0.04, p3, 0.02)
  if p8 == 0 goto hertz
  sig:a = oscil:a(env, cpspch(p5), 1)
  goto skiphertz
hertz:
  sig = oscil:a(env, p5, 1)
skiphertz:
  if p7 == -1 goto left
  if p7 == 1 goto right
  // a1, a2, a3, a4    pan asig, 0.5, 0.5, 2, 1
  // outs      a1, a2, a3, a4
  outs sig, sig
  goto end
left:
  // a1, a2, a3, a4    pan asig, 0, 0.5, 2, 1
  outs1 sig
  goto end
right:
  // a1, a2, a3, a4    pan asig, 1, 0.5, 2, 1
  outs2 sig
end:
  // outs      a1, a2, a3, a4
endin

instr 2
  fall1:k = line:k(octcps(12800), 8, octcps(100))
  fall2:k = cpsoct(fall1)
  env:k = linseg:k(0.01, 2, p6, 4, p6, 1.5, 0.1, 0.5, 0.01)
  sig:a = oscil:a(env, fall2, 1)
  // a1, a2, a3, a4         pan asig, 0.5, 0.5, 2, 1
  // outs      a1, a2, a3, a4
  outs sig, sig
endin

instr 3
  env:k = linen:k(p6, 0.0005 * p4 * p4 * p4, p3, 0.02)
  vib:k = oscil:k(3 * p4 - 10, cpspch(p5) / (50 * p4), 1)
  sig:a = oscil:a(env, cpspch(p5) + vib, p4)
  outs1 sig
  outs2 sig
endin
</CsInstruments>
<CsScore>
// F2 0 8193 9 0.25 1 0 ; first quadrant of a sinusoid

t 0 60 70 200

// First illusion -- separate stimuli to right and left ears
i 1 0  1 0 880 .153 1  0
i 1 2
i 1 4
i 1 6
i 1 8
i 1 10
i 1 1  1 0 440 .153 -1 0
i 1 3
i 1 5
i 1 7
i 1 9
i 1 11
i 1 1  1 0 440 .153 1  0
i 1 3
i 1 5
i 1 7
i 1 9
i 1 11
i 1 0  1 0 880 .153 -1 0
i 1 2
i 1 4
i 1 6
i 1 8
i 1 10

//  SECOND ILLUSION -- SIMILAR, BUT  FORMING SCALES
i 1 15     1        0  9.00     .153 1       1
i 1 +      .        .  8.02
i 1 +      .        .  8.09
i 1 +      .        .  8.05
i 1
i 1 +      .        .  8.09
i 1 +      .        .  8.02
i 1 +      .        .  9.00
i 1 15     1        0  8.00     .153 -1      1
i 1 +      .        .  8.11
i 1 +      .        .  8.04
i 1 +      .        .  8.07
i 1
i 1 +      .        .  8.04
i 1 +      .        .  8.11
i 1 +      .        .  8.00

// Third illusion -- actually raising the notes appears to lower them
i 1 25 6 0 100       .0153 0 0
i 1 .  . . 220       .0763
i 1 .  . . 484       .122
i 1 .  . . 1064.8    .
i 1 .  . . 2342.56   .0763
i 1 .  . . 5153.632  .0153
i 1 31 . . 200       .
i 1 .  . . 440       .0763
i 1 .  . . 968       .122
i 1 .  . . 2129.6    .
i 1 .  . . 4685.12   .0763
i 1 .  . . 10307.264 .0153

//FOURTH ILLUSION -- DESCENDING SHEPARD TONE
i 2      40       8  0          0       .153
i 2      41
i 2      42
i 2      43
i 2      44
i 2      45
i 2      46
i 2      47
i 2      48
i 2      49
i 2      50
i 2      51
i 2      52
i 2      53
i 2      54
i 2      55
i 2      56
i 2      57

// FIFTH ILLUSION -- CHANGES IN TIMBRE
// FIRST, THE ENTIRE LINE IN ONE TIMBRE
i 3 70 1 3 8.00 .153
i 3 +  . . 8.04
i 3 .  . . 8.07
i 3 .  . . 8.00
i 3 .  . . 8.04
i 3 .  . . 8.07
i 3 .  . . 8.00
i 3 .  . . 8.04
i 3 .  . . 8.07
i 3 .  . . 8.00
i 3 .  . . 8.04
i 3 .  . . 8.07
i 3 .  . . 8.00
i 3 .  . . 8.04
i 3 .  . . 8.07
i 3 .  . . 8.00
i 3 .  . . 8.04
i 3 .  . . 8.07
i 3 .  . . 8.00
i 3 .  . . 8.04
i 3 .  . . 8.07
i 3 .  . . 8.00
i 3 .  . . 8.04
i 3 .  . . 8.07
i 3 .  3 . 9.00

// Now with two distinct timbres, we will hear descending lines
i 3 100 1 3 8.00
i 3 +   . 4 8.04
i 3 .   . 3 8.07
i 3 .   . 4 8.00
i 3 .   . 3 8.04
i 3 .   . 4 8.07
i 3 .   . 3 8.00
i 3 .   . 4 8.04
i 3 .   . 3 8.07
i 3 .   . 4 8.00
i 3 .   . 3 8.04
i 3 .   . 4 8.07
i 3 .   . 3 8.00
i 3 .   . 4 8.04
i 3 .   . 3 8.07
i 3 .   . 4 8.00
i 3 .   . 3 8.04
i 3 .   . 4 8.07
i 3 .   . 3 8.00
i 3 .   . 4 8.04
i 3 .   . 3 8.07
i 3 .   . 4 8.00
i 3 .   . 3 8.04
i 3 .   . 4 8.07
i 3 .   3 3 8.00
i 3 124 3 4 8.00

// THAT'S ALL, FOLKS!
e
</CsScore>
</CsoundSynthesizer>
