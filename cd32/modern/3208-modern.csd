<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3208-modern.csd: The Same, Filtered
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
  // change the center frequency over time
  k2:k = expseg:k(100, p3 * 0.2, 450, p3 * 0.2, 50, p3 * 0.1, 250, p3 * 0.3, 500, p3 * 0.2, 275)
  // change the bandwidth over time
  k3:k = expseg:k(50, p3 * 0.1, 30, p3 * 0.2, 50, p3 * 0.1, 75, p3 * 0.3, 25, p3 * 0.2, 15)
  // loop set to forward and backwards
  a1:a = loscil(p4, k1, 1, 120, 2, 15000, 50000, 2, 10000, 50000)
  a2:a = reson(a1, k2, k3, 1)  // filter the result of A1
  a3:a = balance(a2, a1)       // scale the result for amplitude
  outall a3
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp
i 1    0     20   .6
</CsScore>
</CsoundSynthesizer>
