<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-exp-modern.csd: Bright below, Dark above
// White. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1025, 7, 0, 1025, 1)
Tab2@global:i = ftgen(2, 0, 1025, 09, 1, 1, 1, 5, -1, 1)
Tab3@global:i = ftgen(3, 0, 1025, 10, 1)

instr 1                                                   // mel from proj
  i1:i = (8.5 - log(cpspch(p4))) / (3 + (cpspch(p4) / 1000))
  i2:i = cpspch(p4)
  k1:k = envlpx:k(p5, p3 * 0.2, p3, p3 * 0.2, 1, 0.5, 0.01) // FN1
  // k2            linseg    1000,p3/5,2000,p3/5,3000,p3/5,4000,p3/5,5000,p3/5,10000
  // k2            linseg    0,p3/10,4,.3*p3,2,.4*p3,2,p3*.2,.01
  k3:k = oscili:k(i1 / 18, 0.05, 3)
  a1:a = foscili(k1, i2 + k3, 1, 3, i1, 2)
  a2:a = reson(a1, 640, 55, 1)
  // a2            comb      a1,1,2
  // a2            delay1    a1
  outs a2, a2
endin
</CsInstruments>
<CsScore>
// F2 0 1025 09   1 1 1 .2 1 1 3 -1 1  really harsh biting good sound

i 1 0  1 7.00  1.81
i 1 2  . 7.07  .
i 1 3  . 8.00  .
i 1 4  . 8.07  .
i 1 5  . 9.00  .
i 1 6  . 9.04  .
i 1 7  . 9.07  .
i 1 8  . 9.10  .
i 1 9  . 10.00 .
i 1 10 . 10.02 .
i 1 11 . 10.04 .
i 1 12 . 10.05 .

e
</CsScore>
</CsoundSynthesizer>
