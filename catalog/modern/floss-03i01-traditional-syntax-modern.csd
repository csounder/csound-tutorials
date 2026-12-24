<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-03i01-traditional-syntax-modern.csd: One Swell, Written Line by Line
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  Fade:k = linseg:k(0, p3 / 2, 1, p3 / 2, 0)
  Slide:k = expseg:k(400, p3 / 2, 800, p3 / 2, 600)
  aTone:a = poscil:a(Fade, Slide)
  outall aTone * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 5
</CsScore>
</CsoundSynthesizer>
