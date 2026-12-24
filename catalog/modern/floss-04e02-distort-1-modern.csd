<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04e02-distort-1-modern.csd: Slowly into Distortion
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(1, 0, 1025, 10, 1)              // sine function
gTanh@global:i = ftgen(2, 0, 257, "tanh", -10, 10, 0)  // tanh function

instr 1
  Sig:a = poscil:a(1, 200, gSine)                      // a sine wave
  Amt:k = line:k(0, p3, 1)                             // rising distortion amount
  Dst:a = distort(Sig, Amt, gTanh)                     // distort the sine tone
  outall (Dst * 0.1) * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 4
</CsScore>
</CsoundSynthesizer>
