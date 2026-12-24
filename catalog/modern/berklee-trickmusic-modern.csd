<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-trickmusic-modern.csd: Trick Music
// Tavano. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)
Tab2@global:i = ftgen(2, 0, 2048, 10, 1, .5, .3, .25, .2, .167, .14, .125, .111)
Tab3@global:i = ftgen(3, 0, 4096, 7, 1, 4096, 0)  // glissando line
Tab4@global:i = ftgen(4, 0, 4096, 7, 0, 1024, 1, 2048, 1, 1024, 0)  // glissando env

// trickmusic.orc
// takes 9 minutes to run on a macintosh iici
// takes 8 seconds on a power macintosh G3/300 :)

instr 1

  pch:i = cpspch(p4)

  k1:k = line:k(100, p3, 0)
  a1:a = oscil:a(k1, pch + 1000, 1)
  a2:a = oscil:a(a1, pch, 1)

  outall (a1 * a2) / 51200

endin

instr 2

  pch:i = cpspch(p4)

  amp:k = linseg:k(0, 0.35, 5000, p3, 1000)
  a1:a = oscil:a(amp, pch, 2)
  a2:a = oscil:a(amp, pch * 0.995, 2)
  a3:a = oscil:a(amp, pch * 1.005, 2)

  outall (a1 + a2 + a3) / 51200

endin

// this was an attempt to make risset's endless glissando
// instrument, only this version has much less pitch mod

instr 3

  depth:i = 100  // set to 3900 for original risset
  pch:i = cpspch(p4)
  ampenv:k = linen:k(1500, 1, p3, 1)

  lin1:k = oscil:k(depth, 0.5, 3)
  env1:k = oscil:k(ampenv, 0.5, 4)
  a1:a = oscil:a(env1, pch + lin1, 1)

  lin2:k = oscil:k(depth, 0.5, 3, 0.142)
  env2:k = oscil:k(ampenv, 0.5, 4, 0.142)
  a2:a = oscil:a(env2, pch + lin2, 1)

  lin3:k = oscil:k(depth, 0.5, 3, 0.284)
  env3:k = oscil:k(ampenv, 0.5, 4, 0.284)
  a3:a = oscil:a(env3, pch + lin3, 1)

  lin4:k = oscil:k(depth, 0.5, 3, 0.427)
  env4:k = oscil:k(ampenv, 0.5, 4, 0.427)
  a4:a = oscil:a(env4, pch + lin4, 1)

  lin5:k = oscil:k(depth, 0.5, 3, 0.569)
  env5:k = oscil:k(ampenv, 0.5, 4, 0.569)
  a5:a = oscil:a(env5, pch + lin5, 1)

  lin6:k = oscil:k(depth, 0.5, 3, 0.711)
  env6:k = oscil:k(ampenv, 0.5, 4, 0.711)
  a6:a = oscil:a(env6, pch + lin6, 1)

  lin7:k = oscil:k(depth, 0.5, 3, 0.853)
  env7:k = oscil:k(ampenv, 0.5, 4, 0.853)
  a7:a = oscil:a(env7, pch + lin7, 1)

  lin8:k = oscil:k(depth, 0.5, 3, 0.996)
  env8:k = oscil:k(ampenv, 0.5, 4, 0.996)
  a8:a = oscil:a(env8, pch + lin8, 1)

  lin9:k = oscil:k(depth, 0.5, 3, 0.879)
  env9:k = oscil:k(ampenv, 0.5, 4, 0.879)
  a9:a = oscil:a(env9, pch + lin9, 1)

  lin10:k = oscil:k(depth, 0.5, 3, 0.781)
  env10:k = oscil:k(ampenv, 0.5, 4, 0.781)
  a10:a = oscil:a(env10, pch + lin10, 1)

  sig:a = a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9 + a10
  outall sig / 51200

endin
</CsInstruments>
<CsScore>
// trickmusic.sco

t 0 80

i 1 0    1.5 9.08
i 1 1.5  2.5 9.07
i 1 4    1.5 9.03
i 1 5.5  2.5 9.01
i 1 8    1.5 9.03
i 1 9.5  2.5 9.04
i 1 12   1.5 9.01
i 1 13.5 1.5 9.04
i 1 15   2   9.03
i 1 16   1.5 8.08
i 1 17.5 5.5 8.07

i 2 0    1.5 9.05
i 2 1.5  2.5 9.04
i 2 4    1.5 9.00
i 2 5.5  2.5 8.10
i 2 8    1.5 9.00
i 2 9.5  2.5 9.01
i 2 12   1.5 8.10
i 2 13.5 1.5 9.01
i 2 15   2   9.00
i 2 16   1.5 8.04
i 2 17.5 5.5 8.03

i 3 0 24 10.04

i 2 23.5 .5 5.05

s

t 0 80

i 1 0    1.5 9.05
i 1 1.5  2.5 9.04
i 1 4    1.5 9.00
i 1 5.5  2.5 8.10
i 1 8    1.5 9.00
i 1 9.5  2.5 9.01
i 1 12   1.5 8.10
i 1 13.5 1.5 9.01
i 1 15   2   9.00
i 1 16   4   8.05
i 1 20   4   8.08
i 1 24   4   8.05
i 1 28   4   8.08

i 2 0    1.5 8.08
i 2 1.5  2.5 8.07
i 2 4    1.5 8.03
i 2 5.5  2.5 8.01
i 2 8    1.5 8.03
i 2 9.5  2.5 8.04
i 2 12   1.5 8.01
i 2 13.5 1.5 8.04
i 2 15   2   8.03
i 2 16   4   8.05
i 2 20   4   8.01
i 2 20   12  8.05
i 2 28   4   8.01

i 3 0 34 10.04
i 3 0 34 8.04

i 2 0   9.5 5.05
i 2 9.5 5.5 5.01
i 2 15  5   5.05
i 2 20  4   5.06
i 2 24  4   5.05
i 2 28  4   5.06
e
</CsScore>
</CsoundSynthesizer>
