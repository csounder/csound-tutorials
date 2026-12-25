<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-terrain-curves.csd: Walk along Eight Curves
; Unknown author. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisine    ftgen     0, 0, 2^12, 10, 1
gScurves[] fillarray "ELLIPSE ", "LEMNISKATE ", "LIMACON ", "CORNOID ", "TRISEXTIC ", "SCARABEUS ", "FOLIUM ", "TALBOT "

          instr     1
kdclk     init      0
kdclk     linsegr   0, 0.1, 1, p3-0.02, 1, 0.9, 0
kparam    init      0
krot      init      0
krot      linseg    0, p3, 6.28  ; ROTATE THE CURVE SLOWLY
kparam    linseg    0, p3, 4     ; INCREASE CURVEPARAMETER

asig1     wterrain2 0.5, 110, 0.5, 0.5, 0.8, 0.4, krot, gisine, gisine, p4, kparam
; LET THE POINT FOR RIGHT RUNNING BACKWARDS FOR A LITTLE STEREO EFFECT
asig2     wterrain2 0.5, -110, 0.5, 0.5, 0.8, 0.4, krot, gisine, gisine, p4, kparam
asig1     dcblock   asig1
asig2     dcblock   asig2
          asig1*=kdclk
          asig2*=kdclk
aL, aR    reverbsc  asig1, asig2, 0.6, 15000, 44100, 0.5, 1
          outs      aL, aR

          endin
</CsInstruments>
<CsScore>
i 1 0 40 0  ; ELLIPSE

e
</CsScore>
</CsoundSynthesizer>
