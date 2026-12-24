<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-vowelfiltbuzzvib-modern.csd: Vowel Filters on a Melody
// Jennifer DeGruttola. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

instr 1
  attack:i = 0.3
  irelease:i = 0.3
  dur:i = p3
  re1:i = p12 * p3
  del1:i = p11 * p3
  sus:i = p3 * (del1 + re1)
  iamp:i = ampdbfs(p4)
  freq:i = p5
  sweepstart:i = p6
  sweepend:i = p7
  bandwidth:i = p8
  nnh:i = sr / 2 / freq
  fun:i = 1
  k3:k = linseg:k(0, del1, p10, sus, p10, re1, 0)
  k2:k = oscil:k(k3, p9, 1)
  kamp:k = linen:k(iamp, attack, dur, irelease)
  sweep:k = line:k(sweepstart, dur, sweepend)
  sig:a = buzz(1, freq + k2, nnh, fun)
  filt:a = reson(sig, sweep, bandwidth)
  avoice:a = kamp * filt

  outall avoice
endin
</CsInstruments>
<CsScore>
//ins strt dur amp freq sweepstrt sweepend bandwdth vrate vdp vdel vrel
i 1   0    3   -30 220  650       650      100      5.5   7   .6   .4
i 1   0    3   -38 220  1100      1100     100      5.5   7   .6   .4
i 1   0    3   -43 220  2860      2860     100      5.5   7   .6   .4
i 1   0    3   -42 220  3300      3300     100      5.5   7   .6   .4
i 1   0    3   -49 220  4500      4500     100      5.5   7   .6   .4

// ins e
i 1 3 3 -30 220 500  500  100 5.5 7 .6 .4
i 1 3 3 -39 220 1750 1750 100 5.5 7 .6 .4
i 1 3 3 -40 220 2450 2450 100 5.5 7 .6 .4
i 1 3 3 -44 220 3350 3350 100 5.5 7 .6 .4
i 1 3 3 -53 220 5000 5000 100 5.5 7 .6 .4

// ins i
i 1 6 3 -30 220 330  330  100 5.5 7 .6 .4
i 1 6 3 -44 220 2000 2000 100 5.5 7 .6 .4
i 1 6 3 -41 220 2800 2800 100 5.5 7 .6 .4
i 1 6 3 -40 220 3650 3650 100 5.5 7 .6 .4
i 1 6 3 -49 220 5000 5000 100 5.5 7 .6 .4

// ins  o
i 1 9 3 -30 220 400  400  75 5.5 7 .6 .4
i 1 9 3 -42 220 840  840  75 5.5 7 .6 .4
i 1 9 3 -66 220 2800 2800 75 5.5 7 .6 .4
i 1 9 3 -64 220 3250 3250 75 5.5 7 .6 .4
i 1 9 3 -71 220 4500 4500 75 5.5 7 .6 .4

// ins u
i 1 12 3 -30 220 280  280  75 5.5 7 .6 .4
i 1 12 3 -58 220 650  650  75 5.5 7 .6 .4
i 1 12 3 -78 220 2200 2200 75 5.5 7 .6 .4
i 1 12 3 -80 220 3450 3450 75 5.5 7 .6 .4
i 1 12 3 -82 220 4500 4500 75 5.5 7 .6 .4
</CsScore>
</CsoundSynthesizer>
