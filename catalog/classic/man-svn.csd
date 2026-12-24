<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-svn.csd: Nonlinear State Variable Filter
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
as        vco2      0dbfs, 100
kcf       expseg    20, p3/2, 20000, p3/2, 20
ahp, alp, abp, abr svn       as, kcf, p5, p6, p7, p8
          outall    alp*p4
          endin
</CsInstruments>
<CsScore>
// x - .2x^3 + .3x^5 - .1x^7
f 1 0 16385 3 -1 1 0 1 0 -.2 0 .3 0 -.1
f 2 0 8193 4 1 1
i 1 0 10 0.1 10 0    0 0  ; linear
i 1 + 10 0.1 10 0.25 0 0  ; 25% drive
i 1 + 10 0.1 10 0.75 0 0  ; 75% drive
</CsScore>
</CsoundSynthesizer>
