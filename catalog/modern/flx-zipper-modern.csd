<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-zipper-modern.csd: Zipper Noise
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// increase or decrease to hear the difference more or less evident

instr 1  // envelope at k-time
  Sine:a = poscil:a(0.5, 800)
  Env:k = transeg:k(0, 0.1, 5, 1, 0.1, -5, 0)
  aOut:a = Sine * Env
  outs aOut, aOut
endin

instr 2  // envelope at a-time
  Sine:a = poscil:a(0.5, 800)
  Env:a = transeg:a(0, 0.1, 5, 1, 0.1, -5, 0)
  aOut:a = Sine * Env
  outs aOut, aOut
endin

instr 3  // envelope at k-time with a-time interpolation
  Sine:a = poscil:a(0.5, 800)
  Env:k = transeg:k(0, 0.1, 5, 1, 0.1, -5, 0)
  aOut:a = Sine * a(Env)
  outs aOut, aOut
endin
</CsInstruments>
<CsScore>
i 1 0 1
s  // end of section
i 2 0 1
s
i 3 0 1
</CsScore>
</CsoundSynthesizer>
