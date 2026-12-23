<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1702-modern.csd: A Hybrid of Brass and Violin
// Fabio P. Bertolotti. From The Csound Book, CD-ROM chapter 17. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1        // the base of one sound and the supplement of another
  freq:k = cpspch(p4) / 261.6 // both sounds are a middle c
  bamp:k = p5  // base
  aamp:k = p6  // attack
  samp:k = p7  // sustain
  ramp:k = p8  // release
  smod1:k = p9 / p3
  smod2:k = p10 / p3
  if p11 == 2 goto two
  ab:a = adsyn(bamp, freq, smod1, "brass_base.het")
  aa:a = adsyn(aamp, freq, smod2, "violin_sup_a.het")
  as:a = adsyn(samp, freq, smod2, "violin_sup_s.het")
  ar:a = adsyn(ramp, freq, smod2, "violin_sup_r.het")
  goto finish
two:
  ab = adsyn(bamp, freq, smod1, "violin_base.het")
  aa = adsyn(aamp, freq, smod2, "brass_sup_a.het")
  as = adsyn(samp, freq, smod2, "brass_sup_s.het")
  ar = adsyn(ramp, freq, smod2, "brass_sup_r.het")
finish:
  tot:a = ab + aa + as + ar
  outall tot
endin

instr 2        // the original sounds
  sig:a = adsyn(p5, 1, p6 / p3, p4)
  outall sig
endin
</CsInstruments>
<CsScore>
// BRASS AND VIOLIN
//ins  strt  dur  file          amp  length
i 2    0     1    "brass.het"   1.2  1
i 2    1.4   1.2  "violin.het"  .8   1.2

// BASE OF THE BRASS, SUPPLEMENT OF THE VIOLIN
//ins  strt  dur  pch   base  attack  sustain  release  length1  length2  type
i 1    3     1.2  8.00  1.2   .8      .8       .8       1        1.2      1

// BASE OF THE VIOLIN, SUPPLEMENT OF THE BRASS
//ins  strt  dur  pch   base  attack  sustain  release  length1  length2  type
i 1    4.6   1.2  8.00  .8    1.2     1.2      1.2      1.2      1        2

// SHORT NOTES WITH A STRONG ATTACK, AND A LONG ONE WITH A WEAK ATTACK
//ins  strt  dur  pch   base  attack  sustain  release  length1  length2  type
i 1    6.2   .3   8.00  1.2   1.6     .4       .4       1        1.2      1
i 1    6.5   .3   8.04  1.2   1.6     .4       .4       1        1.2      1
i 1    6.8   .3   8.07  1.2   1.6     .4       .4       1        1.2      1
i 1    7.1   1.5  9.00  1.2   .2      1.2      .8       1        1.2      1
</CsScore>
</CsoundSynthesizer>
