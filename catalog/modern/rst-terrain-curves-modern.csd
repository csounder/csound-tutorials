<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-terrain-curves-modern.csd: Walk along Eight Curves
// Unknown author. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsine@global:i = ftgen(0, 0, 2^12, 10, 1)
gScurves@global:S[] = fillarray:S("ELLIPSE ", "LEMNISKATE ", "LIMACON ", "CORNOID ", "TRISEXTIC ", "SCARABEUS ", "FOLIUM ", "TALBOT ")

instr 1
  dclk:k init 0
  dclk = linsegr:k(0, 0.1, 1, p3 - 0.02, 1, 0.9, 0)
  param:k init 0
  rot:k init 0
  rot = linseg:k(0, p3, 6.28)  // rotate the curve slowly
  param = linseg:k(0, p3, 4)   // increase curveparameter

  sig1:a = wterrain2(0.5, 110, 0.5, 0.5, 0.8, 0.4, rot, gsine, gsine, p4, param)
  // let the point for right running backwards for a little stereo effect
  sig2:a = wterrain2(0.5, -110, 0.5, 0.5, 0.8, 0.4, rot, gsine, gsine, p4, param)
  sig1 = dcblock(sig1)
  sig2 = dcblock(sig2)
  sig1 *= dclk
  sig2 *= dclk
  aL:a, aR:a reverbsc sig1, sig2, 0.6, 15000, 44100, 0.5, 1
  outs aL, aR

endin
</CsInstruments>
<CsScore>
i 1 0 40 0  // ELLIPSE

e
</CsScore>
</CsoundSynthesizer>
