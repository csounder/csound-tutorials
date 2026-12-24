<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-01c03-modern.csd: Twenty to Twenty Thousand
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(0, 0, 2^10, 10, 1)  // table with a sine wave

instr 1
  freq:k = expseg:k(p4, p3, p5)
  asin:a = poscil:a(0.2, freq, gSine)
  aout:a = linen:a(asin, 0.01, p3, 0.01)
  outs aout * 4.2, aout * 4.2
endin
</CsInstruments>
<CsScore>
i 1 0 5  1000 1000
i 1 6 20 20   20000
</CsScore>
</CsoundSynthesizer>
