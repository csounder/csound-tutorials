<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3206-modern.csd: Random Cycles, Faster
// Robert L. Cooper. From The Csound Book, CD-ROM chapter 32. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Cymbal@global:i = ftgen(1, 0, 262144, 1, "cym.flac", 0, 0, 1)  // ONE OF THE TWO CYMBALS

instr 1
  // panning function
  k1:k = linseg:k(0.5, p3 * 0.1, 1, p3 * 0.7, 0.1, p3 * 0.1, 1, p3 * 0.1, 0.5)
  // how often the frequency changes
  k2:k = expseg:k(4, p3 * 0.5, 4.3, p3 * 0.3, 4.8, p3 * 0.2, 4.5)
  // random frequencies
  k3:k = randh:k(1.5, k2, p4)
  a1:a = oscil:a(p5, (k3 * 1.3) * 1.1, 1)
  outch 1, a1 * k1  // panning
  outch 2, a1 * (1 - k1)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  seed  amp
i 1    0     12   .2    .5
i 1    3     9    .7    .4
</CsScore>
</CsoundSynthesizer>
