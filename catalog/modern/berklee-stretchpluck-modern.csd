<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-stretchpluck-modern.csd: Funky Pluck
// Olivier Karfis. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

// stretchy pluck   working!

// new panned plucked instrument with
// choice of dynamic panning, stretch factor and pitch

instr 1

  method:i = p4                          // type of pluck
  ipitch:i = cpspch(p5)                  // pitch of the pluck opcode

  strtpos:i = p6                         // panning information
  pantime:i = p7
  stereopos:i = p8

  amp:i = ampdbfs(p9)                    // amplitude id db of pluck signal

  parm1:i = p10                          // roughness and stretch factors
  parm2:i = p11

  locapan:k = line:k(strtpos, pantime, stereopos) // panning effect with start,rate and end
  loca:k = sqrt(limit(locapan, 0, 1))    // transforms into linear stereo

  sound:a = pluck(amp, ipitch, ipitch, 1, method, parm1, parm2)

  outs (sound * loca)*0.457, (sound * (1 - loca))*0.457  // outputs in stereo with
  // dynamic panning
endin
</CsInstruments>
<CsScore>
// FUNKY PLUCK

// test score for the wahpluck.orc file

//ins strt dur imethod ipitch istrtpos ipantime istereopos kamp  iparm1 iparm2
i 1   0    .5  4       6.0    .1       .5       1          -11.4 .1     10
i 1   +    .   4       6.0    1        .5       .1         -6.4  .      9
i 1   +    .   4       6.0    .1       .5       .5         -1.4  .      8
i 1   +    .   4       5.0    .1       .3       1          -6.4  .4     7
i 1   +    .   4       6.0    .1       .5       .7         -11.4 .      6
i 1   +    .   4       6.0    .8       .5       .8         -1.4  .      5
i 1   +    .   4       6.0    .3       .5       1          -11.4 .      4
i 1   +    .   4       5.0    1        .5       .3         -6.4  .3     3
i 1   +    .   4       5.02   .1       .5       .4         -1.4  .      2
i 1   +    .   4       7.03   .1       .5       .5         -1.4  .      1
i 1   +    .   4       5.05   .1       .5       1          -21.4 .8     2
i 1   +    .   4       7.11   .1       .5       .7         -11.4 .      3
i 1   +    .   4       5.01   .1       .5       .8         3.6   .      4
i 1   +    .   4       7.11   1        .5       1          -1.4  .      5
i 1   +    .   4       8.0    .1       .5       .3         -6.4  .2     6
i 1   +    .   4       8.03   1        .5       .4         -6.4  .      7
i 1   +    .   4       8.10   .1       .5       .5         -4.4  .      8
i 1   +    .   4       6.10   .1       .5       .6         -1.4  .9     9
i 1   +    .   4       8.02   1        .5       .1         -11.4 .      10
// I2   0     7.5  1         5.00     .5       7.5        1       60   0    0
// I2   7.5   7.5  1         5.00     .5       7.5        .1      60   0     0
e
</CsScore>
</CsoundSynthesizer>
