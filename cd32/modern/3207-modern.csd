<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3207-modern.csd: A Cymbal without Gravity
// Robert L. Cooper. From The Csound Book, CD-ROM chapter 32. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Cymbal@global:i = ftgen(1, 0, 262144, 1, "cym.flac", 0, 0, 1)  // ONE OF THE TWO CYMBALS

instr 1
  // change the frequency of the sample over p3
  k1:k = expseg:k(100, p3 * 0.1, 90, p3 * 0.2, 100, p3 * 0.1, 95, p3 * 0.1, 100, p3 * 0.2, 90, p3 * 0.1, 100, p3 * 0.1, 95, p3 * 0.1, 100)
  // loop set to forward and backwards
  a1:a = loscil(p4, k1, 1, 120, 2, 15000, 50000, 2, 10000, 50000)
  outall a1
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp
i 1    0     20   .6
</CsScore>
</CsoundSynthesizer>
