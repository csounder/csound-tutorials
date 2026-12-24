<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-svn-modern.csd: Nonlinear State Variable Filter
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16385, 3, -1, 1, 0, 1, 0, -.2, 0, .3, 0, -.1)
Tab2@global:i = ftgen(2, 0, 8193, 4, 1, 1)

instr 1
  as:a = vco2(0dbfs, 100)
  kcf:k = expseg:k(20, p3 / 2, 20000, p3 / 2, 20)
  ahp:a, alp:a, abp:a, abr:a svn as, kcf, p5, p6, p7, p8
  outall alp * p4
endin
</CsInstruments>
<CsScore>
// x - .2x^3 + .3x^5 - .1x^7
i 1 0 10 0.1 10 0    0 0  // linear
i 1 + 10 0.1 10 0.25 0 0  // 25% drive
i 1 + 10 0.1 10 0.75 0 0  // 75% drive
</CsScore>
</CsoundSynthesizer>
