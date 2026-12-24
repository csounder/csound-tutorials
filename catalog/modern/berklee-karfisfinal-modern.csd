<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-karfisfinal-modern.csd: Final Orchestra Project
// Olivier Karfis. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

// final  orchestra project

// new panned plucked instrument with
// choice of dynamic panning, stretch factor and pitch
// foscil based instrument with choice of dynamic panning
// modulating carrier and modulator and pitch modulation
// noise based istrument with dynamic panning, choise of band
// width, and modular pitch glissando

instr 1

  method:i = p4                                 // type of pluck
  ipitch:i = cpspch(p5)                         // pitch of the pluck opcode

  strtpos:i = p6                                // panning information
  pantime:i = p7
  stereopos:i = p8

  amp:i = ampdb(p9)                             // amplitude id db of pluck signal

  parm1:i = p10                                 // roughness and stretch factors
  parm2:i = p11

  locapan:k = line:k(strtpos, pantime, stereopos) // panning effect with start,rate and end
  loca:k = sqrt(limit(locapan, 0, 1))           // transforms into linear stereo

  sound:a = pluck(amp, ipitch, ipitch, 1, method, parm1, parm2)

  outs (sound * loca) / 60681, (sound * (1 - loca)) / 60681

endin

instr 2

  pitchatk:i = p4                               // pitch glissando start time
  pitchrelease:i = p5                           // pitch release time
  ipitch:i = cpspch(p6)                         // pitch of the foscil note

  strtpos:i = p7                                // panning information
  pantime:i = p8
  stereopos:i = p9

  amp:i = ampdb(p10)                            // amplitude id dB of pluck signal

  atk:i = p11                                   // amplitude envelope attack
  irelease:i = p12                              // and its release time

  pitchenv:k = linseg:k(0, pitchatk, ipitch, p3, ipitch, pitchrelease, 0)
  ampenv:k = linseg:k(0, atk, amp, p3, amp, irelease, 10)

  mod1:k = oscil:k(1, 6, 1)                     // modulator's modulation
  mod:k = mod1 + 6

  car1:k = oscil:k(1, 5, 1, 0.5)                // carrier's modulation
  car:k = car1 + 5

  locapan:k = line:k(strtpos, pantime, stereopos) // panning effect with start,rate and end
  loca:k = sqrt(limit(locapan, 0, 1))           // transforms into linear stereo

  sound:a = foscil(ampenv, pitchenv, car, mod, 1, 1)

  outs (sound * loca) / 60681, (sound * (1 - loca)) / 60681

endin

instr 3

  ptchstrt:i = cpspch(p4)
  gliss:i = p5
  note:i = cpspch(p6)
  kbw:k = p7
  strtpos:i = p8
  pantime:i = p9
  stereopos:i = p10
  amp:i = p11

  cfs:k = line:k(ptchstrt, gliss, 1)            // pitch glissando
  locapan:k = line:k(strtpos, pantime, stereopos) // stereo positioning
  loca:k = sqrt(limit(locapan, 0, 1))           // linear panning

  declick:k = linen:k(p11, 3, p3, 0.1)          // declicker algorithm ??????

  anoise:a = rand:a(10000)
  apitch:a = anoise * declick

  pitch1:a = reson(apitch, note * cfs, kbw, 1)  // reson filter pitch and bw

  fin:a = balance(pitch1, anoise)               // restores gain to score's p11 value

  outs (fin * (1 - loca)) / 60681, (fin * loca) / 60681

endin
</CsInstruments>
<CsScore>
// FINAL PROJECT SCORE

// score for the final.orc file

t 0 50

// INTRUMENT 1 : PLUCK INSTRUMENT

//ins strt dur imethod ipitch istrtpos ipantime istereopos kamp iparm1 iparm2
i 1   13   .5  4       6.0    .1       .5       1          0    .1     5
i 1   +    .   4       6.0    1        .5       .1         0    .      4
i 1   +    .   4       6.0    .1       .5       .5         0    .      3
i 1   +    .   4       6.0    .1       .5       .7         0    .      2
i 1   +    .   4       6.0    .8       .5       .8         0    .      4
i 1   +    .   4       6.0    .3       .5       1          0    .      1
i 1   +    .   4       5.0    1        .5       .3         0    .3     8
i 1   +    .   4       5.02   .1       .5       .4         60   .      6
i 1   +    .   4       7.03   .1       .5       .5         60   .      5
i 1   +    .   4       5.05   .1       .5       1          60   .8     10
i 1   +    .   4       7.11   .1       .5       .7         55   .      8
i 1   +    .   4       5.01   .1       .5       .8         65   .      6
i 1   +    .   4       7.11   1        .5       1          60   .      5
i 1   +    .   4       8.0    .1       .5       .3         65   .2     6
i 1   +    .   4       8.03   1        .5       .4         65   .      7
i 1   +    .   4       8.10   .1       .5       .5         67   .      8
i 1   +    .   4       6.10   .1       .5       .6         60   .9     9
i 1   +    .   4       8.02   1        .5       .1         60   .      10

// INSTRUMENT 2 : FOSCIL INSTRUMENT

//ins strt dur patk prel pitch strtpos pantime stereopos iamp atk release
i 2   0    10  3    2    4.00  .5      10      .1        80   1   5
i 2   +    5   3    2    4.00  .5      5       1         40   1   5
i 2   +    .   1    2    4.00  .5      5       1         40   2   0
i 2   +    .   3    1    4.00  1       4       .5        50   1   0

// INSTRUMENT 3 ; NOISE PANNING

// ins  strt     dur  ipchstrt igliss     inote kbw istrtpos  ipantime istereopos iamp

i 3 2 2 4.0 2  8.0 20 0.1 1   0.5 40
i 3 4 3 3.0 3  3.7 20 1   2.5 0.5 50
i 3 + 2 8.0 5  6.0 5  1   2   0.1 55
i 3 + 1 5.0 .5 3.0 20 .1  1   1   45

i 3 + 8 3.0 3 3.7 20 1 2.5 0.5 50
e
</CsScore>
</CsoundSynthesizer>
