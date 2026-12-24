<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-gogobel-modern.csd: Gogo Bell
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 256, 1, "marmstk1.wav", 0, 0, 0)
Tab2@global:i = ftgen(2, 0, 128, 10, 1)

instr 1

  freq:k = 200
  hrd:i = 0.5
  pos:i = p4
  vibf:k = 6.0
  vamp:k = 0.3

  sig:a = gogobel(0.9, freq, hrd, pos, 1, 6.0, 0.3, 2)
  outs sig * 0.73, sig * 0.73
endin
</CsInstruments>
<CsScore>
// audio file
// sine wave for the vibrato

i 1 0.5 0.5 0.01
i 1 +   0.5 0.561
i 1 +   0.5 0.9
e
</CsScore>
</CsoundSynthesizer>
