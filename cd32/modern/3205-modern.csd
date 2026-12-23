<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3205-modern.csd: Random Cycles
// Robert L. Cooper. From The Csound Book, CD-ROM chapter 32. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Cymbal@global:i = ftgen(1, 0, 262144, 1, "cym.flac", 0, 0, 1)  // ONE OF THE TWO CYMBALS

instr 1
  // the largest random value
  k2:k = expseg:k(1, p3 * 0.2, 0.4, p3 * 0.3, 0.7, p3 * 0.3, 0.5, p3 * 0.2, 1)
  k1:k = randh:k(k2, p4)  // a random frequency, in steps
  a1:a = oscili:a(p5, k1, 1)
  outall a1
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  rate  amp
i 1    0     10   1     .3
i 1    2     10   1     .3
i 1    5     10   1     .3
</CsScore>
</CsoundSynthesizer>
