<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3104-modern.csd: Around Eight Speakers
// after Michael Clarke. From The Csound Book, CD-ROM chapter 31. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Marimba@global:i = ftgen(1, 0, 65536, 1, "marimba.wav", 0, 0, 0)  // ONE MARIMBA NOTE
Rise@global:i    = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)  // THE RISE OF EVERY GRAIN

gglob@global:a init 0

instr 1   // a sound moves around eight speakers
  // the source: one stream of grains
  src:a = fog(0.5, p4, p5, a(0), 0, 0, 0.001, 0.3, 0.1, 60, 1, 2, p3, 0, 1)
  // the path: turns per second, and the distance. 1 is the circle of speakers
  turn:k = linseg:k(0, p3 * 0.6, p6 * p3 * 0.6, p3 * 0.4, p6 * p3 * 1.3)
  dist:k = linseg:k(p7, p3 / 2, p8, p3 / 2, p7)
  // doppler shift: the time from the source to the middle, with speakers at 5 meters
  src = vdelay3(src, a(port(dist, 0.05, p7) * 5 / 344 * 1000), 200)
  // chowning: direct sound 1/d, global reverb 1/d * 1/sqrt(d)
  dry:a = src / dist
  gglob = gglob + src / dist / sqrt(dist) * 0.25
  // which two of the eight speakers, and how much of each
  pos:k = frac(turn) * 8
  from:k = int(pos)
  bet:k = (pos - from) * 1.5708
  kto:k = (from + 1) % 8
  // speaker 0 is in front, 2 at the right, 4 behind, 6 at the left.
  // with eight speakers: nchnls = 8, outch kfrom+1, adry*cos(kbet), kto+1, adry*sin(kbet)
  // here, two channels: every speaker has its place between left and right
  kr1:k = 0.5 + 0.5 * sin(from * 0.7854)
  kr2:k = 0.5 + 0.5 * sin(kto * 0.7854)
  left:a = dry * (cos(bet) * sqrt(1 - kr1) + sin(bet) * sqrt(1 - kr2))
  right:a = dry * (cos(bet) * sqrt(kr1) + sin(bet) * sqrt(kr2))
  outch 1, left, 2, right
endin

instr 99  // global reverb
  al:a, ar:a reverbsc gglob, gglob, 0.82, 9000
  outch 1, al, 2, ar
  gglob = 0
endin
</CsInstruments>
<CsScore>
// ON THE CIRCLE
//ins  strt  dur  dens  pitch  turns  dist1  dist2
i 1    0     14   9     1      .25    1      1

// FROM FAR AWAY, FASTER
//ins  strt  dur  dens  pitch  turns  dist1  dist2
i 1    14.5  14   13    1.5    .5     5      1
//ins  strt  dur
i 99   0     32
</CsScore>
</CsoundSynthesizer>
