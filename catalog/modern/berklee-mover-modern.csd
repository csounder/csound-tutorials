<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-mover-modern.csd: Sound Mover, Reverb Mover
// Altin. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 262144, -1, "drumloop.aif", 0, 4, 1)  // UNNORMALIZED SOUND FILE
Tab2@global:i = ftgen(2, 0, 8192, -7, 0, 8192, .5)  // LINE LEFT -> CENTER
Tab3@global:i = ftgen(3, 0, 8192, -7, 1, 8192, .5)  // LINE RIGHT-> CENTER
Tab4@global:i = ftgen(4, 0, 8192, -7, .5, 8192, 0)  // LINE CENTER -> LEFT
Tab5@global:i = ftgen(5, 0, 8192, -7, .5, 8192, 1)  // LINE CENTER ->RIGHT
Tab6@global:i = ftgen(6, 0, 4, -7, .5, 4, .5)  // CENTER LINE
Tab7@global:i = ftgen(7, 0, 8192, 8, 0.000000, 1586, 0.750000, 1719, 0.111675, 673, 0.800000, 806, 0.101523, 1204, 0.659898, 2204, 0.000000)  // SPLINER CURVE
Tab9@global:i = ftgen(9, 0, 9, -2, 0, 1, .5, .75, .3, 0, .87, 1, .5)  // SET OF NON-CONTINOUS VALUES
Tab10@global:i = ftgen(10, 0, 256, 7, 0.440, 118, 0.000, 138, 0.500)  // LINES CENTER->LEFT->CENTER
Tab11@global:i = ftgen(11, 0, 256, 7, 0.500, 118, 1.000, 138, 0.500)  // LINES CENTER->RIGHT->CENTER
Tab12@global:i = ftgen(12, 0, 256, 7, 0.500, 40, 0.000, 39, 0.470, 41, 1.000, 30, 0.500, 37, 0.000, 69, 0.580)
Tab13@global:i = ftgen(13, 0, 256, -7, 5, 40, 1, 39, 5, 41, 1, 30, 5, 37, 1, 69, 5)
Tab14@global:i = ftgen(14, 0, 256, -7, 1, 256, 10)

grvbl@global:a init 0
grvbr@global:a init 0
grvbrm@global:a init 0
gleft@global:a init 0
gright@global:a init 0
gleft2@global:a init 0
gright2@global:a init 0
// movers
instr 1                            // sound mover
  dur:i = p3
  itab:i = p6
  diststrt:i = p4
  diststop:i = p5

  apan:a = oscil:a(1, 1 / dur, itab)
  gleft = sqrt(apan)
  gright = sqrt(1 - apan)
  gdist@global:k = line:k(diststrt, dur, diststop)
endin

instr 2                            // reverb mover
  dur:i = p3
  itab:i = p4

  apan:a = oscil:a(1, dur, itab)
  gleft2 = sqrt(apan)
  gright2 = sqrt(1 - apan)

endin

// sound sources
instr 10
  amp:i = p4
  freq:i = p5
  itab:i = p6
  rvbgain:i = p7
  rmgain:i = p8

  sig:a loscil amp, freq, itab, 440, 1, 20, 88000 // looping oscil !!be sure to check the ss dir!!

  grvbrm = grvbrm + sig * rmgain   // send output to the global room reverb.
  dummy:a delayr 4                 // delay line for doppler

  echo:a = deltapi(gdist / 250)
  delayw sig

  dist:k = 1 / (gdist * gdist)
  ctrl:k = 96000 / (gdist * gdist + 4) // cutoff freq for the distance
  filt:a = tone(echo, ctrl)        // distance filter
  filt = tone(filt, ctrl)          // more filtering
  filt = filt * dist               // amplitude scaling
  left:a = filt * gleft            // add global movement for left...
  right:a = filt * gright          // ...and right sides
  grvbl = grvbl + left * rvbgain   // send signal to global left and...
  grvbr = grvbr + right * rvbgain  // ...global right reverbs

  outs left, right

endin

// reverbs
instr 98
  hz1:i = 1 / p6
  hz2:i = 1 / p7
  hz3:i = 1 / p8
  hz4:i = 1 / p9
  hz5:i = 1 / p10
  hz6:i = 1 / p11
  a1:a = grvbl
  sig:a = a1 * p4
  lp1:a = alpass(sig, p5, hz1)
  lp2:a = alpass(lp1, (p5 * 0.909), hz2)
  lp3:a = alpass(lp2, (p5 * 0.877), hz3)
  lp4:a = alpass(lp3, (p5 * 0.768), hz4)
  lp5:a = alpass(lp4, (p5 * 0.643), hz5)
  lp6:a = alpass(lp5, (p5 * 0.531), hz6)
  envl:a = linen:a(lp6, 0.003, p3, 0.1)
  envl = envl * 1 / gdist

  a1 = grvbr
  lp1 = alpass(sig, p5, hz1)
  lp2 = alpass(lp1, (p5 * 0.909), hz2)
  lp3 = alpass(lp2, (p5 * 0.877), hz3)
  lp4 = alpass(lp3, (p5 * 0.768), hz4)
  lp5 = alpass(lp4, (p5 * 0.643), hz5)
  lp6 = alpass(lp5, (p5 * 0.531), hz6)
  envr:a = linen:a(lp6, 0.003, p3, 0.1)
  envr = envr * 1 / gdist
  outs envl, envr
  grvbl = 0
  grvbr = 0
endin

instr 99
  hz1:i = 1 / p6
  hz2:i = 1 / p7
  hz3:i = 1 / p8
  hz4:i = 1 / p9
  hz5:i = 1 / p10
  hz6:i = 1 / p11
  a1:a = grvbrm
  sig:a = a1 * p4
  lp1:a = alpass(sig, p5, hz1)
  lp2:a = alpass(lp1, (p5 * 0.909), hz2)
  lp3:a = alpass(lp2, (p5 * 0.877), hz3)
  lp4:a = alpass(lp3, (p5 * 0.768), hz4)
  lp5:a = alpass(lp4, (p5 * 0.643), hz5)
  lp6:a = alpass(lp5, (p5 * 0.531), hz6)
  env:a = linen:a(lp6, 0.003, p3, 0.1)
  env = env * 1 / sqrt(gdist)
  left:a = env * gleft2
  right:a = env * gright2
  outs left, right
  grvbrm = 0

endin

instr 100
  dur:i = p3
  rvbtime:i = p4
  hfrqroll:i = p5                  // 0 ->1: 0 = none, 1 = all

  rvbl:a = reverb2(grvbl, rvbtime, hfrqroll)
  rvbl = rvbl * 1 / gdist
  rvbr:a = reverb2(grvbr, rvbtime, hfrqroll)
  rvbr = rvbr * 1 / gdist

  outs rvbl, rvbr
  grvbl = 0
  grvbr = 0

endin
</CsInstruments>
<CsScore>
//  MOVER     P4    P5            P6
//  controls     diststrt  diststop  table
i 1 0 2 1 1  2
i 1 + 2 1 1  5
i 1 + 2 1 1  3
i 1 + 2 1 15 4

i 2 0 15 6
//  sound             p4   p5        p6    p7       p8
// controls    amp freq   table rvblr  rvbrm
i 10 0 8 1 440 1 .4 .1
// REVERB
// CONTROLS -- SEE REVERB INSTR
// I98 0.0 10 1.00 0.6 12.0 29.7 43.1 74.73 249 418 1

// I99 0.0 15 1.00 0.3 12.0 29.7 43.1 74.73 249 418 1
// i100 0    12 10    0
e
</CsScore>
</CsoundSynthesizer>
