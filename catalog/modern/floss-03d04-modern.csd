<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-03d04-modern.csd: Six Waves from GEN10
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by joachim heintz

gSine@global:i = ftgen(0, 0, 2^10, 10, 1)
gSaw@global:i = ftgen(0, 0, 2^10, 10, 1, 1 / 2, 1 / 3, 1 / 4, 1 / 5, 1 / 6, 1 / 7, 1 / 8, 1 / 9)
gSquare@global:i = ftgen(0, 0, 2^10, 10, 1, 0, 1 / 3, 0, 1 / 5, 0, 1 / 7, 0, 1 / 9)
gTri@global:i = ftgen(0, 0, 2^10, 10, 1, 0, -1 / 9, 0, 1 / 25, 0, -1 / 49, 0, 1 / 81)
gImp@global:i = ftgen(0, 0, 2^10, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1)

instr 1  // plays the sine wavetable
  Sine:a = poscil:a(0.2, 400, gSine)
  Env:a = linen:a(Sine, 0.01, p3, 0.05)
  outs Env * 4.3, Env * 4.3
endin

instr 2  // plays the saw wavetable
  Saw:a = poscil:a(0.2, 400, gSaw)
  Env:a = linen:a(Saw, 0.01, p3, 0.05)
  outs Env * 4.3, Env * 4.3
endin

instr 3  // plays the square wavetable
  Squ:a = poscil:a(0.2, 400, gSquare)
  Env:a = linen:a(Squ, 0.01, p3, 0.05)
  outs Env * 4.3, Env * 4.3
endin

instr 4  // plays the triangular wavetable
  Tri:a = poscil:a(0.2, 400, gTri)
  Env:a = linen:a(Tri, 0.01, p3, 0.05)
  outs Env * 4.3, Env * 4.3
endin

instr 5  // plays the impulse wavetable
  Imp:a = poscil:a(0.2, 400, gImp)
  Env:a = linen:a(Imp, 0.01, p3, 0.05)
  outs Env * 4.3, Env * 4.3
endin

instr 6  // plays a sine and uses the first half of its shape as envelope
  Env:a = poscil:a(0.2, 1 / 6, gSine)
  Sine:a = poscil:a(Env, 400, gSine)
  outs Sine * 4.3, Sine * 4.3
endin
</CsInstruments>
<CsScore>
i 1 0  3
i 2 4  3
i 3 8  3
i 4 12 3
i 5 16 3
i 6 20 3
</CsScore>
</CsoundSynthesizer>
