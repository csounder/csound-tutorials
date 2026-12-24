<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-noisepan1i-modern.csd: Gliding Noise
// Olivier Karfis. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

// pan noise instrument 1

instr 1

  strtnote:i = cpspch(p4)
  gliss:i = p5
  note:i = cpspch(p6)
  ptchstrt:i = note - strtnote
  kbw:k = p7
  strtpos:i = p8
  pantime:i = p9
  stereopos:i = p10
  amp:i = ampdbfs(p11)
  rvgain:i = p12

  cfs:k = line:k(ptchstrt, gliss, 0)            // pitch glissando
  loca:k = line:k(strtpos, pantime, stereopos)  // start time in
  anoise:a = rand:a(10000)
  apitch:a = reson(anoise, note - cfs, kbw, 1)  // reson filter pitch and bw
  fin:a = gain(apitch, amp)

  outs fin * loca, fin * (1 - loca)
  grvsig@global:a = fin * p12

endin

instr 99                                        // stereo reverb instrument

  grvbsig@global:a init 0

  dur:i = p3
  rvbtime:i = p4

  sig:a = reverb(grvbsig, rvbtime)
  outs sig, sig
endin
</CsInstruments>
<CsScore>
// noisepani2.sco with reverb

//ins strt dur ipchstrt igliss inote kbw istrtpos ipantime istereopos iamp  revsend
i 1   0    2   4.0      2      10.0  20  0.1      1        0.5        -24.9 .5
i 1   2.   3   3.0      3      3.7   20  1        2.5      0.5        -24.9 .
i 1   5.2  6   8.0      5      6.0   5   1        6        0.1        -24.9 .
i 1   11.3 1   5.0      .5     3.0   20  .1       1        1          -24.9 .
i 1   12.4 5   5.7      4      5.9   10  1        5        .1         -24.9 .

//ins strt dur rvbtime
i 99  0    20  4.0
e
</CsScore>
</CsoundSynthesizer>
