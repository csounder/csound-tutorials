<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-louisnelson-modern.csd: Three Instruments and a Reverb
// Louis Nelson. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 7, 0, 24, 1, 300, .2, 700, 0)
Tab3@global:i = ftgen(3, 0, 1024, 7, 0, 24, .7, 10, .5, 290, .2, 700, 0)
Tab4@global:i = ftgen(4, 0, 1024, 7, 1, 1024, 1)

instr 1
  k1:k = expseg:k(0.005, (p3) / 2, 440, (p3) / 2, 0.005)
  k2:k = linseg:k(0, (p3) * 0.1, 1, (p3) * 0.2, 0.8, (p3) * 0.4, 0.6, (p3) * 0.3, 0)
  a1:a = oscil:a(0.192 * k2, 440 + k1, 1)
  gar1@global:a = a1
  outall a1
endin

// p3: duration
// p4: carrier amplitude
// p5: carrier frequency
// p6: carrier envelope
// p7: modulator amplitude
// p8: modulator/carrier frequency ratio
// p9: modulator envelope

instr 2
  amp2:k = oscil:k(p7, 1 / p3, p9)
  sig2:a = oscil:a(amp2, p8 * p5, 1)
  amp1:k = oscil:k(p4, 1 / p3, p6)
  sig1:a = oscil:a(amp1, p5 + sig2, 1)
  gar2@global:a = sig1
  outall sig1
endin

instr 3
  vrate:k = linseg:k(0.005, p3 / 4, 0.005, p3 / 2, 1, p3 / 4, 0.005)
  vdpth:k = linseg:k(0.005, p3 / 4, 0.005, p3 / 2, 1, p3 / 4, 0.005)
  vib:k = oscil:k(p5 * vdpth, p6 * vrate, 1)
  kport:k = phasor:k(1 / p3)
  env:k = expseg:k(1, p3 / 2, 0.5, p3 / 2, 1)
  rngmod:a = foscil(ampdbfs(p7), p8, p9, p10, p11, 1)
  sig:a = oscil:a(rngmod * env, cpsoct(p4 + vib + (p12 * kport)), 1)
  gar3@global:a = sig
  outall sig
end:
endin

instr 4
  gir1@global:i = 0
  gir2@global:i = 0
  gir3@global:i = 0
  kr1:k = phasor:k(0.2)
  mix:a = 0.2 * kr1 * (gar1 + gar2 + gar3)
  rev:a = reverb(mix, 1)
  outall rev
endin
</CsInstruments>
<CsScore>
i 4 0 70
// instr st dur
i 1 0 4
i 1 4 .1
i 1 + .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .

//instr st dur camp pitch ceg mamp rat meg
i 2     5  3   .192 440   2   6000 12  3
i 2     5  3   .192 440   2   7000 1   4

i 1 11 4
i 1 15 .1
i 1 +  .
i 1 .  .
i 1 .  .
i 1 .  .
i 1 .  .
i 1 .  .
i 1 .  .
i 1 .  .
i 1 .  .
i 1 .  .

i 2 16 3 .192 550 2 5000 12 3
i 2 16 3 .192 550 2 7000 1  4

//     p1   p2   p3   p4   p5   p6   p7   p8   p9   p10  p11  p12
//ins str dur pch vwd vrt rmp rcp rcr rmd rdx prt
i 3   15  4   8.0 .1  10  -18 220 1   1   1   0
i 3   19  .   8.0 <   <   <   <   <   <   <   .9
i 3   23  .   9.0 .2  5   -24 200 .5  1.5 2   0

i 2 23 4 .0961 660 2 7000 1 4

i 3 27 .1 14.0 .2 0 -12 200 .5 1.5 2 0
i 3 +  .  13.0 .  . .   .   .  .   .
i 3 .  .  12.0 .  . .   .   .  .   .
i 3 .  .  11.0 .  . .   .   .  .   .
i 3 .  .  10.0 .  . .   .   .  .   .
i 3 .  .  9.0  .  . .   .   .  .   . .
i 3 .  .  8.0  .  . .   .   .  .   . .
i 3 .  .  7.7  .  . .   .   .  .   . .
i 3 .  .  7.0  .  . .   .   .  .   . .
i 3 .  .  6.7  .  . .   .   .  .   . .
i 3 .  .  6.0  .2 0 -12 200 .5 1.5 2 0

i 2 28 3 .192 660 2 4000 12 3

i 3 31 .1 14.0 .2 0 -12 200 .5 1.5 2 0
i 3 +  .  13.0 .  . .   .   .  .   .
i 3 .  .  12.0 .  . .   .   .  .   .
i 3 .  .  11.0 .  . .   .   .  .   .
i 3 .  .  10.0 .  . .   .   .  .   .
i 3 .  .  9.0  .  . .   .   .  .   . .
i 3 .  .  8.0  .  . .   .   .  .   . .
i 3 .  .  7.7  .  . .   .   .  .   . .
i 3 .  .  7.0  .  . .   .   .  .   . .
i 3 .  .  6.7  .  . .   .   .  .   . .
i 3 .  .  6.0  .2 0 -12 200 .5 1.5 2 0

i 2 32 3 .192 550 2 5000 12 3
i 2 32 3 .192 550 2 7000 1  4
i 2 32 3 .192 880 2 3000 12 3
i 2 32 3 .192 880 2 7000 1  4

i 3 40 .1 14.0 .2 0 -12 200 .5 1.5 2 0
i 3 +  .  13.0 .  . .   .   .  .   .
i 3 .  .  12.0 .  . .   .   .  .   .
i 3 .  .  11.0 .  . .   .   .  .   .
i 3 .  .  10.0 .  . .   .   .  .   .
i 3 .  .  9.0  .  . .   .   .  .   . .
i 3 .  .  8.0  .  . .   .   .  .   . .
i 3 .  .  7.7  .  . .   .   .  .   . .
i 3 .  .  7.0  .  . .   .   .  .   . .
i 3 .  .  6.7  .  . .   .   .  .   . .
i 3 .  .  6.0  .2 0 -12 200 .5 1.5 2 0

//     p1   p2   p3   p4   p5   p6   p7   p8   p9   p10  p11  p12
//ins str dur pch vwd vrt rmp rcp rcr rmd rdx prt
i 3   40  4   8.0 .1  10  -18 220 1   1   1   0
i 3   44  .   8.0 <   <   <   <   <   <   <   .9
i 3   48  .   9.0 .2  5   -24 200 .5  1.5 2   0

i 3 52 .1 14.0 .2 0 -12 200 .5 1.5 2 0
i 3 +  .  13.0 .  . .   .   .  .   .
i 3 .  .  12.0 .  . .   .   .  .   .
i 3 .  .  11.0 .  . .   .   .  .   .
i 3 .  .  10.0 .  . .   .   .  .   .
i 3 .  .  9.0  .  . .   .   .  .   . .
i 3 .  .  8.0  .  . .   .   .  .   . .
i 3 .  .  7.7  .  . .   .   .  .   . .
i 3 .  .  7.0  .  . .   .   .  .   . .
i 3 .  .  6.7  .  . .   .   .  .   . .
i 3 .  .  6.0  .2 0 -12 200 .5 1.5 2 0

i 3 53 .1 14.0 .2 0 -12 200 .5 1.5 2 0
i 3 +  .  13.0 .  . .   .   .  .   .
i 3 .  .  12.0 .  . .   .   .  .   .
i 3 .  .  11.0 .  . .   .   .  .   .
i 3 .  .  10.0 .  . .   .   .  .   .
i 3 .  .  9.0  .  . .   .   .  .   . .
i 3 .  .  8.0  .  . .   .   .  .   . .
i 3 .  .  7.7  .  . .   .   .  .   . .
i 3 .  .  7.0  .  . .   .   .  .   . .
i 3 .  .  6.7  .  . .   .   .  .   . .
i 3 .  .  6.0  .2 0 -12 200 .5 1.5 2 0

i 3 54 .1 14.0 .2 0 -12 200 .5 1.5 2 0
i 3 +  .  13.0 .  . .   .   .  .   .
i 3 .  .  12.0 .  . .   .   .  .   .
i 3 .  .  11.0 .  . .   .   .  .   .
i 3 .  .  10.0 .  . .   .   .  .   .
i 3 .  .  9.0  .  . .   .   .  .   . .
i 3 .  .  8.0  .  . .   .   .  .   . .
i 3 .  .  7.7  .  . .   .   .  .   . .
i 3 .  .  7.0  .  . .   .   .  .   . .
i 3 .  .  6.7  .  . .   .   .  .   . .
i 3 .  .  6.0  .2 0 -12 200 .5 1.5 2 0

i 2 55 5 .192 220 2 4000 12 3

e
</CsScore>
</CsoundSynthesizer>
