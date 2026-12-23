<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3806-modern.csd: Fifty Attacks in One Second
// James Mobberley. From The Csound Book, CD-ROM chapter 38. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Grand@global:i = ftgen(4, 0, 262144, 1, "grand.flac", 0, 0, 0)  // PIANO, A3 (3.17 SECONDS)

instr 2                      // fifty piano attacks
  seed p7
  icount:i = 0
  while icount < p4 do
  where:i = icount / p4      // 0 at the first note, 1 after the last
  istart:i = p3 * where
  beg:i = random:i(-12, 12)  // a different glissando every time
  end:i = random:i(-12, 12)
  ipan:i = random:i(0, 1)
  ipan2:i = random:i(0, 1)
  // the attack sharpens: from a hairpin to a hard edge
  rise:i = 0.5 - 0.49 * where
  event_i "i", 3, istart, p5, beg, end, rise, p6 * (0.4 + 0.6 * where), ipan, ipan2
  icount = icount + 1
  od
endin

instr 3                      // one attack, with loscil
  kpitch:k = linseg:k(p4, p3, p5)
  env:k = linseg:k(0, p3 * p6, p7, p3 * (1 - p6), 0)
  sig:a loscil 1, 220 * semitone(kpitch), 4, 220
  sig = sig * env
  kpan:k = linseg:k(p8, p3, p9)
  outch 1, sig * (1 - kpan), 2, sig * kpan
endin
</CsInstruments>
<CsScore>
// FIFTY ATTACKS OF .2 SECONDS IN ONE SECOND, TWICE
//ins  strt  dur  attacks  each  amp  seed
i 2    0     1    50       .2    .3   1
i 2    2     1    50       .2    .3   2

// THE FIRST ONE IN SLOW MOTION
//ins  strt  dur  attacks  each  amp  seed
i 2    4     6    50       .2    .5   1

// 500 ATTACKS IN 10 SECONDS
//ins  strt  dur  attacks  each  amp  seed
i 2    11    10   500      .3    .25  3
</CsScore>
</CsoundSynthesizer>
