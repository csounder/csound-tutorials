<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3103-modern.csd: A Marimba Comes into Focus
// after Michael Clarke. From The Csound Book, CD-ROM chapter 31. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Marimba@global:i = ftgen(1, 0, 65536, 1, "marimba.wav", 0, 0, 0)  // ONE MARIMBA NOTE
Rise@global:i    = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)  // THE RISE OF EVERY GRAIN

instr 1       // a marimba comes into focus
  far:i = p5  // how far away we start
  // K3: the amount of chance goes to 0
  k3:k = linseg:k(far, p3 * 0.65, 0, p3 * 0.35, 0)
  a1:a = randi:a(1, 11, p6)
  // A3: the density, from a cloud to separate strokes
  a3:a = expseg:a(p7, p3 * 0.65, 7, p3 * 0.35, 5)
  a3 = a3 * (1 + 0.6 * a1 * k3)
  // A6: the pitch envelope A8, with the same chance
  a8:a = linseg:a(p8, p3 * 0.65, 1, p3 * 0.35, 1)
  a6:a = a8 * p4 * (1 + 0.8 * a1 * k3)
  // A5: the speed control is static. every grain starts at the stroke
  a5:a = a(p9 * k3)
  // the grains get longer, and then they are whole marimba notes
  dur:k = linseg:k(0.03, p3 * 0.65, 0.7, p3 * 0.35, 0.7)
  ris:k = linseg:k(0.012, p3 * 0.6, 0.001, p3 * 0.4, 0.001)
  dec:k = linseg:k(0.012, p3 * 0.65, 0.25, p3 * 0.35, 0.25)
  // A7: the amplitude envelope
  a7:a = linseg:a(0, p3 * 0.2, 0.5, p3 * 0.45, 1, p3 * 0.3, 1, p3 * 0.05, 0)
  sig:a = fog(a7 * 0.3, a3, a6, a5, 0, 0, ris, dur, dec, 120, 1, 2, p3, 0, 1)
  outch 1, sig * (1 - p10), 2, sig * p10
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  pitch   chance  seed  dens  pch1  place  pan
i 1    0     14   1       .5      .11   50    3     .06    .3
i 1    4     13   1.5     .7      .37   70    .4    .1     .75
i 1    8     14   .75     .4      .62   40    2     .04    .1
i 1    12    14   1.1892  .8      .83   90    .6    .12    .6
</CsScore>
</CsoundSynthesizer>
