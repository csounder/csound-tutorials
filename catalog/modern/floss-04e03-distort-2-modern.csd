<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04e03-distort-2-modern.csd: Two Sines into One Distortion
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(1, 0, 1025, 10, 1)
gTanh@global:i = ftgen(2, 0, 257, "tanh", -10, 10, 0)

instr 1
  Amt:k = line:k(0, p3, 1)                  // rising distortion amount
  Sig:a = poscil:a(1, 200, gSine)           // a sine
  Sig2:a = poscil:a(Amt * 0.8, 400, gSine)  // a sine an octave above
  Dst:a = distort(Sig + Sig2, Amt, gTanh)   // distort a mixture of the two sines
  outall (Dst * 0.1) * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 4
</CsScore>
</CsoundSynthesizer>
