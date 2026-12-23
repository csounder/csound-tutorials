<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3202-modern.csd: Fast Panning, with a Filter
// Robert L. Cooper. From The Csound Book, CD-ROM chapter 32. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  // panning
  k1:k = expseg:k(0.5, p3 * 0.1, 1, p3 * 0.2, 0.1, p3 * 0.2, 0.5, p3 * 0.1, 1, p3 * 0.1, 0.1, p3 * 0.1, 1, p3 * 0.1, 0.2, p3 * 0.1, 0.7)
  a1:a = soundin("buzz.flac", 0)
  a2:a = reson(a1, 400, 20, 1)  // filter the sample
  a3:a = balance(a2, a1)        // balance the output
  outch 1, p4 * a3 * k1
  outch 2, p4 * a3 * (1 - k1)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp
i 1    0     1    1.3

// AND THE SAME IN THREE SECONDS
//ins  strt  dur  amp
i 1    2     1    1.3
i 1    4     3    1.3
</CsScore>
</CsoundSynthesizer>
