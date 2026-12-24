<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-03a06-modern.csd: Random at Three Speeds
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by joachim heintz

seed 0                                     // each time different seed
gSine@global:i = ftgen(0, 0, 2^10, 10, 1)  // sine table

instr 1                                    // i-rate random
  Pch:i = random:i(300, 600)
  Amp:a = linseg:a(0.5, p3, 0)
  Sine:a = poscil:a(Amp, Pch, gSine)
  outs Sine, Sine
endin

instr 2                                    // k-rate random: noisy
  Pch:k = random:k(300, 600)
  Amp:a = linseg:a(0.5, p3, 0)
  Sine:a = poscil:a(Amp, Pch, gSine)
  outs Sine, Sine
endin

instr 3                                    // k-rate random with interpolation: sliding pitch
  Pch:k = randomi:k(300, 600, 3)
  Amp:a = linseg:a(0.5, p3, 0)
  Sine:a = poscil:a(Amp, Pch, gSine)
  outs Sine, Sine
endin

instr 4                                    // a-rate random: white noise
  aNoise:a = random:a(-0.1, 0.1)
  outs aNoise, aNoise
endin
</CsInstruments>
<CsScore>
i 1 0   .5
i 1 .25 .5
i 1 .5  .5
i 1 .75 .5
i 2 2   1
i 3 4   2
i 3 5   2
i 3 6   2
i 4 9   1
</CsScore>
</CsoundSynthesizer>
