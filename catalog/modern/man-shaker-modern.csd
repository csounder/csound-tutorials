<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-shaker-modern.csd: Shaker
// Menno Knevel. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// by Menno Knevel

instr 1

  num:k = p5
  freq:k = line:k(p4, p3, 440)
  a1:a = shaker(0.5, freq, 8, 0.999, num)
  outs a1 * 0.76, a1 * 0.76

endin
</CsInstruments>
<CsScore>
// frq #
i 1 0 1 440  3
i 1 2 1 440  300
i 1 4 1 440  3000
i 1 6 2 4000 100
</CsScore>
</CsoundSynthesizer>
