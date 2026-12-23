<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3201-modern.csd: Two Cymbals, One Reverberated
// Robert L. Cooper. From The Csound Book, CD-ROM chapter 32. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  // time varying reverb time
  k1:k = linseg:k(1, p3 * 0.5, 4.7, p3 * 0.5, 2.6)
  // automated panning
  k2:k = linseg:k(0, p3 * 0.5, 1, p3 * 0.5, 0)
  k3:k = expseg:k(1, p3 * 0.3, 0.5, p3 * 0.3, 0.1, p3 * 0.3, 0.7, p3 * 0.1, 0.5)
  a1:a, a2:a soundin "cym.flac", p4
  a3:a = reverb(a2, k1)
  // give the reverberated cymbal the level of the dry one
  a4:a = balance(a3, a1)
  // wait until the reverb has built up
  kin:k = linseg:k(0, 0.08, 0, 0.1, 1, 1, 1)
  a4 = a4 * kin
  outch 1, p5 * ((a4 * k2) + (a1 * k3))
  outch 2, p5 * ((a4 * (1 - k2)) + (a1 * (1 - k3)))
endin
</CsInstruments>
<CsScore>
//ins  strt  dur   skip  amp
i 1    0     2.64  0     .5
i 1    1     2.64  0     .5
i 1    1.5   2.64  0     .5
</CsScore>
</CsoundSynthesizer>
