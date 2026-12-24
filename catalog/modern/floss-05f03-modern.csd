<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05f03-modern.csd: A Voice and a Guitar Through Seven Shapes
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gNat@global:i = ftgen(1, 0, 2049, -7, -1, 2048, 1)
gDist@global:i = ftgen(2, 0, 2049, -7, -1, 1024, -0.1, 0, 0.1, 1024, 1)
gCheb1@global:i = ftgen(3, 0, 513, 3, -1, 1, 0, 1)
gCheb2@global:i = ftgen(4, 0, 513, 3, -1, 1, -1, 0, 2)
gCheb3@global:i = ftgen(5, 0, 513, 3, -1, 1, 0, 3, 0, 4)
gCheb4@global:i = ftgen(6, 0, 513, 3, -1, 1, 1, 0, 8, 0, 4)
gCheb5@global:i = ftgen(7, 0, 513, 3, -1, 1, 3, 20, -30, -60, 32, 48)
gFox@global:i = ftgen(8, 0, -121569, 1, "fox.wav", 0, 0, 1)
gGuit@global:i = ftgen(9, 0, -235612, 1, "ClassGuit.wav", 0, 0, 1)

instr 1
  TrnsFnc:i = p4
  Env:k = linseg:k(0, 0.01, 1, p3 - 0.2, 1, 0.01, 0)
  aL:a, aR:a soundin "ClassGuit.wav"
  IndxL:a = (aL + 1) / 2
  WavShpL:a = tablei:a(IndxL, TrnsFnc, 1)
  IndxR:a = (aR + 1) / 2
  WavShpR:a = tablei:a(IndxR, TrnsFnc, 1)
  outs (WavShpL * Env) * 0.85, (WavShpR * Env) * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 7 1  // natural though waveshaping
i 1 + . 2  // rather heavy distortion
i 1 + . 3  // chebychev for 1st partial
i 1 + . 4  // chebychev for 2nd partial
i 1 + . 5  // chebychev for 3rd partial
i 1 + . 6  // chebychev for 4th partial
i 1 + . 7  // after dodge/jerse p.136
i 1 + . 8  // fox
i 1 + . 9  // guitar
</CsScore>
</CsoundSynthesizer>
