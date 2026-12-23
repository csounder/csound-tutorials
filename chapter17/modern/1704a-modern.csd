<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1704a-modern.csd: Popcorn that Can Overlap
// Russell Pinkston. From The Csound Book, chapter 17. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1704                                   // one pop, which also schedules the next one
  time:i = p5                                  // since the first pop
  total:i = p6

  // the longest possible gap: 5 seconds at the ends, .035 in the middle
  far:i = abs(2 * time / total - 1)
  longest:i = 0.035 * (5 / 0.035) ^ far
  chance:i = random(0, 1)
  gap:i = 0.035 + chance * longest
  if time + gap < total then
    schedule(p1, gap, p3, p4, time + gap, total)
  endif

  env:a = expseg(0.0001, 0.005, 1, p3 - 0.005, 0.0001)
  pop:a = reson(rand:a(p4, 2), 300 + 200 * chance, 50 + 100 * chance, 2) * env
  pan:i = random(0.2, 0.8)
  outch(1, pop * sqrt(1 - pan), 2, pop * sqrt(pan))
endin
</CsInstruments>
<CsScore>
i 1704  0  .2  .54  0  30
f0 31                      // keep going until the last pop
</CsScore>
</CsoundSynthesizer>
