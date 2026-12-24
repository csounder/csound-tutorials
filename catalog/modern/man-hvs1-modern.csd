<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-hvs1-modern.csd: One Knob, Many Parameters
// Stefano Cucchi, Menno Knevel. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

// after the original FLTK example by Gabriel Maldonado and Andres Cabrera
// by Stefano Cucchi and Menno Knevel

instr 1
  numLinesX:i = 16
  numParms:i = 3
  OutTab:i = ftgen(5, 0, 8, -2, 0)
  PosTab:i = ftgen(6, 0, 32, -2, 3, 2, 1, 0, 4, 5, 6, 7, 8, 9, 10, 11, 15, 14, 13, 12)
  SnapTab:i = ftgen(8, 0, 64, -2, 1, 1, 1, 2, 0, 0, 3, 2, 0, 2, 2, 2, 5, 2, 1, 2, 3, 4, 6, 1, 7, 0, 0, 0, 1, 3, 5, 3, 4, 4, 1, 5, 8, 1, 1, 5, 4, 3, 2, 3, 4, 5, 7, 6, 5, 7, 8, 9)
  k1:k = linseg:k(0, p3, 1)
  // kx,   inumParms,  inumPointsX,  iOutTab,  iPosTab,  iSnapTab  [, iConfigTab]
  hvs1 k1, numParms, numLinesX, OutTab, PosTab, SnapTab  // , iConfigTab

  k0:k = tab:k(0, 5)
  k1 = tab:k(1, 5)
  k2:k = tab:k(2, 5)

  osc1:a = oscil:a(k0 / 20, k1 * 100 + 200, 1)
  osc2:a = oscil:a(k1 / 20, k2 * 100 + 200, 1)
  osc3:a = oscil:a(k2 / 20, k0 * 100 + 200, 1)
  osc4:a = oscil:a(k1 / 20, k0 * 100 + 200, 1)
  osc5:a = oscil:a(k2 / 20, k1 * 100 + 200, 1)
  osc6:a = oscil:a(k0 / 20, k2 * 100 + 200, 1)
  outs (osc1 + osc2 + osc3) * 0.7, (osc4 + osc5 + osc6) * 0.7

endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
