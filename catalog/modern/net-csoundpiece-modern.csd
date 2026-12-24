<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-csoundpiece-modern.csd: Piece for Csound
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // SINE
Tab2@global:i = ftgen(2, 0, 1024, 5, 1, 1024, .001)  // EXPONENTIAL DECAY
Tab3@global:i = ftgen(3, 0, 1024, 7, 1, 1024, 0)  // LINEAR DECAY
Tab4@global:i = ftgen(4, 0, 1024, 20, 2)  // HANNING
Tab5@global:i = ftgen(5, 0, 1024, 20, 6)  // GAUSSIAN
Tab6@global:i = ftgen(6, 0, 1024, 21, 10, 1, 2)  // WEIBULL

grvbsig@global:a init 0
gaol@global:a init 0
gaor@global:a init 0

instr 1                                    // Random 64Hz to 1024Hz step generator:-)
  dur:i = p3
  levl:i = p4                              // Output level
  rate:i = p5                              // Rate
  iseed:i = p6                             // Seed
  tabl:i = p7                              // Table for volume envelope
  lowest:i = p8                            // lowest frequency
  number:i = p9                            // max number of steps
  step:i = p10                             // steps in freq

  k0:k = linseg:k(0, 0.1, 1, p3 - 0.2, 1, 0.1, 0) // Overall env
  k1:k = randh:k(number / 2, rate, iseed)  // 'Sample and hold'
  k2:k = int(k1 + number / 2 + 1)          // Convert to whole numbers
  a3:a = oscil:a(1, rate, tabl)            // Read table for volume envelope
  a4:a = oscil:a(a3, lowest + step * k2, 1) // Generate random notes 128Hz apart
  kpan:k = line:k(0, dur * 0.7, 1)
  aol:a = a4 * k0 * levl * kpan
  aor:a = a4 * k0 * levl * (1 - kpan)
  outs aol * k0, aor * k0                  // Output and envelope
  soundz:a = aol * k0 + aor * k0
  grvbsig = grvbsig + soundz
endin

instr 2                                    // Random 64Hz to 1024Hz step generator:-)
  dur:i = p3
  levl:i = p4                              // Output level
  rate:i = p5                              // Rate
  iseed:i = p6                             // Seed
  tabl:i = p7                              // Table for volume envelope
  lowest:i = p8                            // lowest frequency
  number:i = p9                            // max number of steps
  step:i = p10                             // steps in freq

  k0:k = linseg:k(0, 0.2, 1, p3 - 0.2, 1, 0.2, 0) // Overall env
  k1:k = randh:k(number / 2, rate, iseed)  // 'Sample and hold'
  k2:k = int(k1 + number / 2 + 1)          // Convert to whole numbers
  a3:a = oscil:a(1, rate, tabl)            // Read table for volume envelope
  a4:a = oscil:a(a3, lowest + step * k2 / 2, 1) // Generate random notes 64Hz apart
  kpan:k = line:k(0, dur * 0.8, 1)
  aol:a = a4 * k0 * levl * kpan
  aor:a = a4 * k0 * levl * (1 - kpan)
  outs aol * k0, aor * k0                  // Output and envelope
  stuff:a = aol * k0 + aor * k0
  grvbsig = grvbsig + stuff
endin

instr 3                                    // Begin: Untitled1
  kpan:k = p8
  amp:a = expseg:a(0.5, p3 - 0.01, 1, 0.01, 0.1)
  env1:k = linseg:k(0.0153, p5, 0.0151, p3, 0.0145, p6, 0.0153)
  sig1:a = oscili:a(env1, p7, p4)
  rtl:k = sqrt(2) / 2 * cos(kpan) + sin(kpan)
  rtr:k = sqrt(2) / 2 * cos(kpan) - sin(kpan)
  aol:a = (sig1 * amp) * rtl
  aor:a = (sig1 * amp) * rtr
  gaol = gaol + aol
  gaor = gaor + aor
  outs aol * amp, aor * amp
endin

instr 4                                    // Random 64Hz to 1024Hz step generator:-)
  dur:i = p3
  levl:i = p4                              // Output level
  rate:i = p5                              // Rate
  iseed:i = p6                             // Seed
  tabl:i = p7                              // Table for volume envelope
  lowest:i = p8                            // lowest frequency
  number:i = p9                            // max number of steps
  step:i = p10                             // steps in freq

  k0:k = linseg:k(0, 0.1, 1, p3 - 0.2, 1, 0.1, 0) // Overall env
  k1:k = randh:k(number / 2, rate, iseed)  // 'Sample and hold'
  k2:k = int(k1 + number / 2 + 1)          // Convert to whole numbers
  a3:a = oscil:a(1, rate, tabl)            // Read table for volume envelope
  a4:a = oscil:a(a3, lowest + step * k2, 1) // Generate random notes 128Hz apart
  kpan:k = line:k(0, dur * 0.7, 1)
  aol:a = a4 * k0 * levl * kpan
  aor:a = a4 * k0 * levl * (1 - kpan)
  outs aol * k0, aor * k0                  // Output and envelope
  soundz:a = aol * k0 + aor * k0
  grvbsig = grvbsig + soundz
endin

instr 50
  dur:i = p3
  gainl:i = p4
  timl:i = p5

  gainr:i = p6
  timr:i = p7

  fltl:a init 0
  fltr:a init 0
  amp:a = linseg:a(0, 0.005, 1, dur - 0.01, 1, 0.005, 0)
  dell:a = delay((gaol + fltl) * gainl, timl * 2)
  delr:a = delay((gaor + fltr) * gainr, timr * 2)
  gaol = 0
  gaor = 0
  outs dell * amp, delr * amp
endin

instr 98

  a1:a = reverb2(grvbsig, p4, p5)
  outs a1, a1

  grvbsig = 0

endin
</CsInstruments>
<CsScore>
// SCO
// Tables for volume envelopes (not pitches)

//  Start Leng Level Rate Seed   Table ilowest inumber istep
i 1 0     8    .0122 8    .00007 4     64      20      256
i 1 1     .    .0125 .    ~      .     .       .       .
i 1 2     .    .0128 .    ~      .     .       .       .
i 1 3     .    .0131 .    ~      .     .       .       .
i 1 4     .    .0134 .    ~      .     .       .       .
i 1 5     .    .0122 .    .99    .     64      .
i 1 0     30   .0122 2    .001   5     128     15      64
i 1 1     12   .     .    ~      .     .       .       .
i 1 2     15   .     .    ~      .     .       .       .
i 1 3     31   .     .    ~      .     .       .       .
i 1 4     31   .     .    ~      .     .       .       .
i 1 5     29   .     .    .85    .     .       .       .

//  Start Leng Level  Rate Seed  Table ilowest inumber istep
i 2 .2    8    .00916 7    .0009 4     128     20      64
i 2 1.2   20   .      .    ~     .     .       2       .
i 2 2.2   .    .      .    ~     .     .       2       .
i 2 3.2   .    .      .    ~     .     .       4       .
i 2 4.2   15   .      .    ~     .     .       4       .
i 2 5     .    .      .    .79   .     .       7       .
i 2 .2    8    .      .    .7    .     64      2       .
i 2 1.2   31   .      .    ~     .     .       20      .
i 2 2.2   .    .      .    ~     .     .       20      .
i 2 3.2   .    .      .    ~     .     .       4       .
i 2 4.2   25   .      .    ~     .     .       2       .
i 2 5     30   .      .    .95   .     1024    24      .

//  p1=Instr  p2:Start  p3:Duration  p4:User  p5:User  p6:User  p7:User
p8
i 3 5     8  1 0.9 0.9 64    0
i 3 7     14 . 0.5 0.9 128   1
i 3 13    4  . 0.9 0.9 192   1
i 3 17    1  . 0.7 0.9 224   0
i 3 17.3  1  . 0.7 0.9 256   0
i 3 17.5  1  . 0.9 0.9 272   1
i 3 17.6  1  . 0.9 0.9 336   1
i 3 17.8  1  . 0.8 0.9 128   0
i 3 8.4   9  . 0.7 0.9 384   1
i 3 9.4   6  . 0.6 0.9 341.3 0
i 3 10.5  6  . 0.5 0.8 512   0
i 3 11.55 7  . 0.8 0.9 544   0
i 3 12.6  7  . 0.9 0.9 272   1
i 3 13.65 8  . 0.9 0.9 192   0
i 3 14.7  8  . 0.9 0.9 128   0
i 3 15.75 8  . 0.6 0.8 341.3 1
i 3 16.8  9  . 0.7 0.8 384   0
i 3 17.85 9  . 0.8 0.4 496   1
i 3 18.9  9  . 0.6 0.9 544   0
i 3 19.95 10 . 0.9 0.5 682.6 1
i 3 21    10 . 0.9 0.1 672   0

i 4 10 8  .0122 8 .00007 4 64  20 512
i 4 +  .  .0125 . ~      . .   .  .
i 4 .  .  .0128 . ~      . .   .  .
i 4 .  .  .0131 . ~      . .   .  .
i 4 .  .  .0134 . ~      . .   .  .
i 4 .  .  .0122 . .99    . 64  .
i 4 .  30 .0122 2 .001   5 256 15 64
i 4 .  12 .     . ~      . .   .  .
i 4 .  15 .     . ~      . .   .  .
i 4 .  31 .     . ~      . .   .  .
i 4 .  31 .     . ~      . .   .  .
i 4 .  29 .     . .85    . .   .  .

//  Start Leng Level  Rate Seed  Table ilowest inumber istep
i 4 20    8    .00916 7    .0009 4     128     20      64
i 4 +     20   .      .    ~     .     .       2       .
i 4 .     .    .      .    ~     .     .       2       .
i 4 .     .    .      .    ~     .     .       4       .
i 4 .     15   .      .    ~     .     .       4       .
i 4 .     .    .      .    .79   .     .       7       .
i 4 .     8    .      .    .7    .     64      2       .
i 4 .     31   .      .    ~     .     .       20      .
i 4 .     .    .      .    ~     .     .       20      .
i 4 .     .    .      .    ~     .     .       4       .
i 4 .     25   .      .    ~     .     .       2       .
i 4 .     30   .      .    .95   .     448     24      .

i 50 0 286 9 .90 8 .90

// THIS IS FOR REVERB SETTINGS
// p1     p2   p3      p4      p5
//instr strt dur rvbtime hfdif
i 98    0    286 10      .7

e
</CsScore>
</CsoundSynthesizer>
