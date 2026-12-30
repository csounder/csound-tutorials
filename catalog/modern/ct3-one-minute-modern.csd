<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-one-minute-modern.csd: One Minute Piece
// Sherman. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grvb@global:a init 0

instr 1                                                   // chords

  dur:i = p3
  amp:i = ampdb(p4)
  frq:i = cpspch(p5)
  rise:i = 0.1
  dec:i = 0.03

  env:a = linen:a(amp, rise, dur, dec)

  sig1:a = oscil:a(env, frq, 1)
  sig2:a = oscil:a(env, frq * 1.004, 1)
  sig3:a = oscil:a(env, frq * 0.996, 1)

  lfopan:k = oscil:k(0.5, 0.5, 1)
  lfopan = lfopan + 0.5

  leftoutput:a = sig1 + (sig2 * lfopan) + (sig3 * (1 - lfopan)) // aleft and aright mix the 3 panned signals
  rightoutput:a = sig1 + (sig2 * (1 - lfopan)) + (sig3 * lfopan) // to easily scale their output
  outs (leftoutput * 0.2) / 14895, (rightoutput * 0.2) / 14895
endin

instr 5                                                   // spaceship noise

  dur:i = p3
  amp:i = ampdb(p4)
  frq:i = cpspch(p5)
  rise:i = 15
  dec:i = 0.001

  env:a = linen:a(amp, rise, dur, dec)
  vib:a = oscil:a(env, 10, 1)

  sig1:a = oscil:a(env, frq + vib, 1)

  apan:a = linseg:a(1, 2, 0, 2, 0.5)

  outs ((sig1 * apan) * 0.4) / 14895, ((sig1 * 1 - apan) * 0.4) / 14895
endin

instr 2                                                   // hihat
  amp:i = ampdb(p4)
  dur:i = p3
  rvbsnd:i = p5

  env:k = linen:k(amp, 0.0001, dur / 1.3, 0.2)
  krand:k = random:k(90, 80)
  sig1:a = foscil(env, krand, 55, 3.4, 4 + (amp / 500), 1)
  outs (sig1 * 0.6) / 14895, (sig1 * 0.2) / 14895
  grvb = grvb + sig1 * rvbsnd
endin

instr 3                                                   // BD
  vol:i = p4
  env:k = linseg:k((vol * 35), 0.25, 0)
  anoise:a = rand:a(env)

  kcf:k = expon:k((300 + (vol * 2)), 0.05, 20)
  filtl:a = reson(anoise, kcf, (150 + (vol * 2)), 2)
  filth:a = areson(filtl, kcf, 150, 2)
  outs (filth * 0.35) / 14895, (filth * 0.35) / 14895
endin

instr 4                                                   // snare
  vol:i = (p4)

  env:k = linseg:k((vol * 100), 0.3, 0)
  anoise:a = rand:a(env)

  kcf:k = expon:k((2000 + (vol * 15)), 0.3, 200)
  filt:a = reson(anoise, kcf, (1500 + (vol * 50)), 2)
  outs (filt * 0.3) / 14895, (filt * 0.5) / 14895
endin

instr 121                                                 // melody
  dur:i = p3
  amp:i = ampdb(p4)
  frq:i = cpspch(p5)
  fun:i = p6
  fadetime:i = p9
  ipan:i = p10                                            // (0 to 1)

  kpluck:k = linseg:k(amp, 0.4, 1)
  sig1:a = pluck(kpluck, frq * 1.003, frq / 2, 3, 1)

  depth:k = linseg:k(0, 0.3, 0, p7, p8)                   // p7=vib delay time
  vib:k = oscil:k(depth, 5, 1)
  decay:k = linseg:k(amp, (p3 - 0.5), amp, 0.5, 0)        // p8=vib depth

  sig2:a = oscil:a(decay, frq + vib, 1)
  sig3:a = oscil:a(decay, frq + vib, 4)

  fade:k = linseg:k(1, 0.5, 1, fadetime, 0)
  func1:a = fade * (sig3)
  func2:a = (1 - fade) * (sig2)
  outs ((sig1 + func1 + func2) * (ipan)) / 14895, ((sig1 + func1 + func2) * (1 - ipan)) / 14895

endin

instr 199                                                 // reverb

  rvbl:a, rvbr:a freeverb grvb, grvb, 0.8, 0
  outs rvbl / 14895, rvbr / 14895
  grvb = 0.6
endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1 .15  // sine
f 2 0 2048 10 1 0.5 0.3 0.25 0.2 0.167 0.14 0.125 .111  // Sawtooth
f 3 0 2048 10 1 0 0.3 0 0.2 0 0.14 0 .111  // Square
f 4 0 2048 10 1 1 1 1 0.7 0.5 0.3 0.1  // Pulse

// hihat INTRO

//ins strt dur  amp rvrbsend
i 2   0    .2   30  .7
i .   +    .    49
i .   +    .1   20
i .   +    .    30
i .   +    .    40
i .   +    .    43
i .   +    .    46
i .   +    .    35
i .   +    .    49
i .   +    .066 20
i .   +    .    30
i .   +    .    40
i .   +    .    43
i .   +    .    46
i .   +    .    35
i .   +    .    49
i .   +    .05  30
i .   0    .    30
i .   +    .    49
i .   +    .1   20
i .   +    .    30
i .   +    .    40
i .   +    .    43
i .   +    .    46
i .   +    .    35
i .   +    .    49
i .   +    .066 20
i .   +    .    30
i .   +    .    40
i .   +    .    43
i .   +    .    46
i .   +    .    35
i .   +    .    49
i .   +    .05  30

s

// REVERB
// ins strt dur
i 199 0 122

t 0 120

// HIHAT LOOP
{ 32 CNT
//ins strt            dur amp(1-100) verb
i 2   [0.07+($CNT*4)] 1   57         .4
i 2   [1.07+($CNT*4)] 1   55         .4
i 2   [2.07+($CNT*4)] 1   63         .4
i 2   [3.07+($CNT*4)] .72 60         .4
i 2   [3.81+($CNT*4)] .28 53         .4
}

// 1st BD hit

i 3 0 .5 120

// BD AND SNARE LOOP

// ins        strt    dur  amp(1-100)
{ 8 CNT
i 4 [2     +($CNT*16)]  .5  60
i 3 [4.8   +($CNT*16)]  .3  20
i 3 [5     +($CNT*16)]  .5  50
i 4 [6     +($CNT*16)]  .5  60
i 4 [6.7   +($CNT*16)]  .5  45
i 4 [7.45  +($CNT*16)]  .5  20
i 4 [8.2   +($CNT*16)]  .5  10
i 4 [8.93  +($CNT*16)]  .5  5
i 4 [9.72  +($CNT*16)]  .5  2
i 3 [7.8   +($CNT*16)]  .15 20
i 3 [8     +($CNT*16)]  .5  50
i 4 [10    +($CNT*16)]  .5  60
i 3 [12    +($CNT*16)]  .5  55
i 3 [12.6  +($CNT*16)]  .5  45
i 3 [13.4  +($CNT*16)]  .5  30
i 3 [14.4  +($CNT*16)]  .5  15
i 3 [15.6  +($CNT*16)]  .5  5
i 4 [15    +($CNT*16)]  .1  1
i 4 [15.1  +($CNT*16)]  .   >
i 4 [15.2  +($CNT*16)]  .   >
i 4 [15.3  +($CNT*16)]  .   >
i 4 [15.4  +($CNT*16)]  .   >
i 4 [15.5  +($CNT*16)]  .   >
i 4 [15.6  +($CNT*16)]  .   >
i 4 [15.7  +($CNT*16)]  .   >
i 4 [15.8  +($CNT*16)]  .   >
i 4 [15.9  +($CNT*16)]  .   >
i 4 [16    +($CNT*16)]  .   >
i 4 [16.1  +($CNT*16)]  .   >
i 4 [16.2  +($CNT*16)]  .   >
i 4 [16.3  +($CNT*16)]  .   >
i 4 [16.4  +($CNT*16)]  .   >
i 4 [16.6  +($CNT*16)]  .   >
i 4 [16.7  +($CNT*16)]  .   >
i 4 [16.8  +($CNT*16)]  .   >
i 4 [17    +($CNT*16)]  .   >
i 4 [17.1  +($CNT*16)]  .   >
i 4 [17.2  +($CNT*16)]  .   >
i 4 [17.3  +($CNT*16)]  .   >
i 4 [17.4  +($CNT*16)]  .   >
i 4 [17.5  +($CNT*16)]  .   23
i 3 [16     +($CNT*16)] .5  50
}

// SPACE SHIP NOISE

// ins strt dur amp frq

i 5 0 16 70 7.00
i 5 . .  65 7.07
i 5 . .  50 8.035

i 5 32 16 75 6.00
i 5 50 6  75 9.00
i 5 56 6  75 10.00
i 5 62 6  75 4.00
i 5 68 6  75 8.00
i 5 72 6  75 11.00
i 5 76 6  75 4.03
i 5 79 6  75 2.07
i 5 85 6  75 6.00
i 5 90 6  75 3.00

// BASSLINE
{ 2 CNT
// ins strt    dur amp     frq     fn  vibdelay vibdepth    fadetime pan (o to 1)
i 121 [31.00+($CNT*64)] 1  73 5.08 2 2 4 3 .6
i 121 [32.00+($CNT*64)] 10 73 6.00 2 2 4 3

i 121 [47.00+($CNT*64)] 1  73 5.08 2 2 4 3 .4
i 121 [47.70+($CNT*64)] 1  66 6.08 2 2 4 3
i 121 [48.10+($CNT*64)] 10 73 6.00 2 2 4 3
}
i 121 63.00 1  73 5.08 2 2 4 3 .6
i 121 64.00 10 73 6.00 2 2 4 3

i 121 79.00 1  73 5.08 2 2 4 3 .4
i 121 79.70 1  66 6.08 2 2 4 3
i 121 80.10 10 73 6.00 2 2 4 3

// CHORDS
{ 7 CNT
//ins strt           dur amp(1-100) frequency
i 1   [16+($CNT*16)] 4   80         7.00
i 1   [16+($CNT*16)] .   75         7.07
i 1   [16+($CNT*16)] .   60         8.035
i 1   [20+($CNT*16)] 4   80         7.03
i 1   [20+($CNT*16)] .   75         7.10
i 1   [20+($CNT*16)] .   60         8.065
i 1   [24+($CNT*16)] 8   70         6.09
i 1   [24+($CNT*16)] .   65         7.04
i 1   [24+($CNT*16)] .   60         8.005
}

// MELODY
// ins strt  dur amp     frq     fn  vibdelay vibdepth    fadetime pan (o to 1)
i 121 80.5  .2 73 8.09  2 2 4 3 .5
i 121 80.75 .2 71 8.09  2 2 4 3 .
i 121 81    .2 69 8.09  2 2 4 3 .
i 121 81.25 .2 73 8.035 2 2 4 3 .

i 121 82    .2 73 8.05  2 2 4 3 .7
i 121 82.25 .2 73 8.025 2 2 4 3 .
i 121 82.5  .2 73 8.06  2 2 4 3 .
i 121 82.75 .2 73 8.005 2 2 4 3 .

i 121 83.25 .2 73 8.00 2 2 4 3 .3
i 121 83.50 .2 73 8.00 2 2 4 3 .
i 121 83.75 .2 73 8.00 2 2 4 3 .

i 121 84.00 .7 73 8.05 2 2 4 3
i 121 84.50 .2 73 8.00 2 2 4 3
i 121 84.75 .2 73 8.00 2 2 4 3
i 121 85.00 .2 73 8.00 2 2 4 3
i 121 85.32 .2 73 8.00 2 2 4 3
i 121 85.50 .2 73 8.00 2 2 4 3

i 121 89   6 65 8.005 2 2 4 2   .4
i 121 89.1 6 65 8.035 2 2 4 2   >
i 121 89.2 6 65 7.09  2 2 4 2.5 >
i 121 89.3 6 65 8.11  2 2 8 1   .6

i 121 92.00 .2  73 7.06  2 2 4 3
i 121 92.50 .2  73 7.06  2 2 4 3
i 121 92.75 .2  73 7.06  2 2 4 3
i 121 93.05 .2  73 8.025 2 2 4 3
i 121 93.25 .15 73 8.028 2 2 4 3
i 121 93.40 .4  73 8.035 2 2 4 3
i 121 93.75 .2  73 8.01  2 2 4 3
i 121 94.00 .2  73 8.035 2 2 4 3
i 121 94.35 .2  73 7.11  2 2 4 3

i 121 102.00 .2  68 7.06  2 2 4 3 .7
i 121 102.50 .2  68 7.06  2 2 4 3
i 121 102.75 .2  68 7.06  2 2 4 3
i 121 103.05 .2  68 8.025 2 2 4 3
i 121 103.25 .15 68 8.028 2 2 4 3
i 121 103.40 .4  68 8.035 2 2 4 3
i 121 103.75 .2  68 8.01  2 2 4 3
i 121 104.00 .2  68 8.035 2 2 4 3
i 121 104.35 .2  68 7.11  2 2 4 3

i 121 108.00 .2  64 7.06  2 2 4 3 .4
i 121 108.50 .2  .  7.06  2 2 4 3
i 121 108.75 .2  .  7.06  2 2 4 3
i 121 109.05 .2  .  8.025 2 2 4 3
i 121 109.25 .15 .  8.028 2 2 4 3
i 121 109.40 .4  .  8.035 2 2 4 3
i 121 109.75 .2  .  8.01  2 2 4 3
i 121 110.00 .2  .  8.035 2 2 4 3
i 121 110.35 .2  .  7.11  2 2 4 3

e
</CsScore>
</CsoundSynthesizer>
