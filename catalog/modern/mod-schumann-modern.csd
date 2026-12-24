<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-schumann-modern.csd: From the Resonance of the Earth
// Matthew Skala. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// nominal value for lowest Schumann resonance in Hz
gbasefreq@global:i = 7.83

gleft@global:a init 0
gright@global:a init 0

// basic waveforms
gsintbl@global:i = ftgen(1, 0, 16384, 10, 1)

// clipping/compression function for output
gcliptbl@global:i = ftgen(10, 0, 4097, "tanh", -1, 1, 0)

// table to keep track of notes that are playing (and until when)
gplayingtbl@global:i = ftgen(20, 0, 2048, 2, 0)

// p1 p2      p3    p4             p5             p6
// i2 <start> <dur> <min_multiple> <max_multiple> <amplitude>

instr 2

  // look for a note to play
  inote:i = -1
  candidates:i = 0
  trynote:i = ceil(p4)
picknote:

  // check against other notes that are currently playing
  othernote:i = 2
checkother:
  oend:i = tablei:i(othernote, gplayingtbl, 0, 0, 0)
  if oend > p2 then

  // if within one unit of us, we can't play this note
  if abs(othernote - trynote) < 3 igoto nexttry

  // set up for Euclid's Algorithm
  ix:i = trynote
  iy:i = othernote
euclid:

  iz:i = ix % iy
  if iz == 0 igoto euclidfinished

  ix = iy
  iy = iz

  igoto euclid
euclidfinished:

  // GCD is in iy; if it's not 1, we can't play
  if iy != 1 igoto nexttry

  endif

  loop_le othernote, 1, 2000, checkother

  // at this point, itrynote is one we're allowed to play
  // select one such uniformly at random, incremental version
  candidates = candidates + 1
  if rnd(candidates) <= 1.0 then
  inote = trynote
  endif

nexttry:
  loop_le trynote, 1, p5, picknote

  // record the selected note, to block out other future ones that conflict
  // also print it, and do something visible if we couldn't pick a note
  if inote < 0 then
  endif
  end:i = p2 + p3
  tablew end, inote, gplayingtbl, 0, 0, 0

  // a bit of randomization to cut down on beating
  rnda:i = gauss(0.8)
  rndb:i = gauss(0.6)
  rndc:i = gauss(0.4)
  rndd:i = gauss(0.6)
  rnde:i = gauss(0.8)
  knote:k = linseg:k(inote + rnda, p3 / 4, inote + rndb, p3 / 4, inote + rndc, p3 / 4, inote + rndd, p3 / 4, inote + rnde)
  phase:i = rnd(1)

  // choose a random direction
  angle:i = gauss(3)
  lefta:i = cos(angle) + sin(angle)
  righta:i = cos(angle) - sin(angle)

  // generate enveloped sine wave
  env:k = linseg:k(0, p3 / 3, p6, p3 / 3, p6, p3 / 3, 0)
  osc:a = poscil3:a(env, knote * gbasefreq, gsintbl, phase)

  gleft = gleft + osc * lefta
  gright = gright + osc * righta

endin

instr 1000

  // tanh limiter
  left:a = table3:a(gleft * 0.04, gcliptbl, 1, 0.5, 0)
  right:a = table3:a(gright * 0.04, gcliptbl, 1, 0.5, 0)

  gleft = 0
  gright = 0

  outs left * 0.99, right * 0.99

endin
</CsInstruments>
<CsScore>
// P1 p2      p3    p4             p5             p6
// i2 <start> <dur> <min_multiple> <max_multiple> <amplitude>

// cloud 1
i 2.1 0   30 8 40  1
i 2.1 5   .  < <   .
i 2.1 10  .  < <   .
i 2.1 ^+3 .  < <   .
i 2.1 ^+3 .  < <   .
i 2.1 ^+3 .  < <   .
i 2.1 ^+3 .  < <   .
i 2.1 ^+3 .  < <   .
i 2.1 ^+3 .  < <   .
i 2.1 ^+2 .  < <   .
i 2.1 ^+2 .  < <   .
i 2.1 ^+2 .  < <   .
i 2.1 ^+2 .  < <   .
i 2.1 ^+2 .  < <   .
i 2.1 40  20 5 100 1

// cloud 2
i 2.2 45   15 12 38 1.0
i 2.2 ^+10 5  <  <  <

// cloud 3

// cloud 4

// cloud 10

// cloud 5

// cloud 11

// cloud 11+

// cloud 6

// cloud 12

// cloud 12+

// cloud 12++

// cloud 7

// cloud 8

// cloud 9

i 1000 0 36

e
</CsScore>
</CsoundSynthesizer>
