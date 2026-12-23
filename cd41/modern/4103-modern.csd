<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 4103-modern.csd: A Talking Saxophone
// Ileana Perez Velazquez. From The Csound Book, CD-ROM chapter 41. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                                         // speech from an LPC analysis
  // p4, p5 where in the analysis the note starts and ends
  // p6 speed of the saxophone, p7 amplitude
  // p8 threshold: above this error the frame is noise
  time:k = line:k(p4, p3, p5)
  rmsr:k, rmso:k, err:k, cps:k lpread time, "talk.lpc", 32
  if err > p8 kgoto noise
  sig:a = diskin2:a("altosax.aif", p6, 0.1, 1)  // a saxophone for the vowels
  kgoto filt
noise:
  sig = rand:a(rmsr)                            // a noise for the consonants
filt:
  aout:a = lpreson(sig)                         // both go through the filter
  aout = gain(aout, rmso)
  env:a = linseg:a(0, 0.06, 1, p3 - 0.07, 1, 0.01, 0)
  outall aout * env * p7 / 32768
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  from  to  speed  amp  thresh
i 1    0     6    0     6   1      .55  .3

// SLOWER
//ins  strt  dur  from  to  speed  amp  thresh
i 1    6.5   12   0     6   1      .6   .3

// TWO SAXOPHONES
//ins  strt  dur  from  to  speed  amp  thresh
i 1    19    12   0     6   .5     .45  .3
i 1    19    12   0     6   .75    .35  .3
</CsScore>
</CsoundSynthesizer>
