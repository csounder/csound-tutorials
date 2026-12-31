<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-randompluck-modern.csd: Random Plucks
// Olivier Karfis. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 8, -2, 1, 10, 9, 8, 3, 5, 8, 4)  // GENERATES A TABLE WITH 32 POINTS

// stretchy pluck   working!

// new panned plucked instrument with
// choice of dynamic panning, stretch factor, pitch

instr 1

  method:i = p4                                           // type of pluck
  ipitch:i = cpspch(p5)                                   // pitch of the pluck opcode

  strtpos:i = p6                                          // panning information
  pantime:i = p7
  stereopos:i = p8

  amp:i = ampdb(p9)                                       // amplitude id db of pluck signal
  parm1:i = p10

  locapan:k = line:k(strtpos, pantime, stereopos)         // panning effect with start,rate and end
  loca:k = sqrt(limit(locapan, 0, 1))                     // transforms into linear fade

  lforate:i = p11
  iseed:i = p12

  index:k = randh:k(int(7), lforate, iseed)
  kpitch:k = table:k(abs(index), 2)
  stretch:i = i(kpitch) + 1
  print stretch

  sound:a = pluck(amp, ipitch, ipitch, 1, method, parm1, stretch) // random stretch

  outs ((sound * loca) / 11703)*0.403, ((sound * (1 - loca)) / 11703)*0.403 // outputs in linear stereo with position

endin
</CsInstruments>
<CsScore>
// RANDOM PLUCK

// TEST SCORE FOR THE RANDOMPLUCK.ORC FILE

// FROM 1 TO 32

t 0 60 8 120 12 60
//ins strt dur imethod ipitch istrtpos ipantime istereopos kamp iparm1 ilforate iseed
i 1   0    .5  4       7.1    .1       .5       1          80   .2     1        .1
i 1   +    .   4       6.1    1        .5       .5         80   .5     2        .2
i 1   +    .   4       8.1    .5       .3       1          80   .1     4        .3
i 1   +    .   4       5.1    1        .2       .1         80   .6     16       .4
i 1   +    .   4       6.1    1        .5       .5         80   .5     2        .5
i 1   +    .   4       8.1    .5       .3       1          80   .1     4        .3
i 1   +    .   4       5.1    1        .2       .1         80   .6     16       .6
i 1   +    .   4       6.1    1        .5       .5         80   .5     2        .2
i 1   +    .   4       8.1    .5       .3       1          80   .1     4        .7
i 1   +    .   4       5.1    1        .2       .1         80   .6     16       .8
i 1   +    .   4       6.1    1        .5       .5         80   .5     2        .2
i 1   +    .   4       8.1    .5       .3       1          80   .1     4        .3
i 1   +    .   4       5.1    1        .2       .1         80   .6     16       .4
i 1   +    .   4       6.1    1        .5       .5         80   .5     2        .5
i 1   +    .   4       8.1    .5       .3       1          80   .1     4        .3
i 1   +    .   4       5.1    1        .2       .1         80   .6     16       .6
i 1   +    .   4       6.1    1        .5       .5         80   .5     2        .2
i 1   +    .   4       8.1    .5       .3       1          80   .1     4        .7
i 1   +    .   4       5.1    1        .2       .1         80   .6     16       .8
i 1   +    .   4       6.1    1        .5       .5         80   .5     2        .2
i 1   +    .   4       8.1    .5       .3       1          80   .1     4        .3
i 1   +    .   4       5.1    1        .2       .1         80   .6     16       .4
i 1   +    .   4       6.1    1        .5       .5         80   .5     2        .5
i 1   +    .   4       8.1    .5       .3       1          80   .1     4        .3
i 1   +    .   4       5.1    1        .2       .1         80   .6     16       .6
i 1   +    .   4       6.1    1        .5       .5         80   .5     2        .2
i 1   +    .   4       8.1    .5       .3       1          80   .1     4        .7
i 1   +    .   4       5.1    1        .2       .1         80   .6     16       .8

e
</CsScore>
</CsoundSynthesizer>
