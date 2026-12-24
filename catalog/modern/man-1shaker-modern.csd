<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-1shaker-modern.csd: Shaker
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.

// Instrument #1
instr 1
  freq:k = line:k(p4, p3, 440)
  a1:a = shaker(10000, freq, 8, 0.999, 100, 0)
  outall a1 / 32768
endin
</CsInstruments>
<CsScore>
i 1 0 1 440
i 1 + 1 4000

e
</CsScore>
</CsoundSynthesizer>
