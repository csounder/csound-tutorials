<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-shakerrcb-modern.csd: Shaker, a Study by Dr. B
// Richard Boulanger. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// Initialize the global variables.

// Instrument #1
instr 1
  freq:k = line:k(p4, p3, 440)
  a1:a = shaker(10000, freq, 8, 0.999, 100, 0)
  outall a1 / 6302
endin

instr 2
  freq:k = line:k(p4, p3, 440)
  beans:k = line:k(p5, p3, 8)
  a1:a = shaker(10000, freq, beans, 0.98, 2, 0)
  outall a1 / 6302
endin
</CsInstruments>
<CsScore>
i 2 0 3 440  10
i 2 + 3 4000 1
e
i 1 0 1 440
i 1 + 1 4000
s
i 1 0 3 440  100
i 1 + 3 4000 1000

e
</CsScore>
</CsoundSynthesizer>
