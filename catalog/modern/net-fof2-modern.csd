<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-fof2-modern.csd: A Voice Changes Its Vowel
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// fof2.orc
// an example of vocal imitation with vowel changes and pitch changes

instr 1
  i14:i = 2.7
  i15:i = 0.3
  i16:i = 0.7
  i17:i = 0.78
  i18:i = 0.18
  // formant functions
  k40:k = linseg:k(325, p3 * 0.3, 600, p3 * 0.1, 370, p3 * 0.6, 238)
  k41:k = linseg:k(700, p3 * 0.3, 1050, p3 * 0.1, 1450, p3 * 0.6, 1741)
  k42:k = linseg:k(2550, p3 * 0.3, 2400, p3 * 0.1, 2300, p3 * 0.6, 2450)
  k43:k = linseg:k(2850, p3 * 0.3, 2700, p3 * 0.1, 2500, p3 * 0.6, 2900)
  k44:k = linseg:k(3100, p3 * 0.3, 3100, p3 * 0.1, 3100, p3 * 0.6, 4000)
  k36:k = linseg:k(p8, p14 - 0.1, p8, 0.1, p9, p15 - 0.1, p9, 0.1, p10, p16 - 0.1, p10, 0.1, p11, p17 - 0.1, p11, 0.1, p12, p18 - 0.1, p12, 0.1, p13, p19, p13) // fundamental
  i1:i = 1 / (i14 + i15 + i16 + i17 + i18)                // amplitude factor for all formants
  a1:a = linseg:a(0, 0.01, p4, p3 - (0.2 + 0.01), p4, 0.2, 0) // env
  // vibrato and random variations of fundamental
  k2:k = oscili:k(0.02, 5.1, 1)                           // vibrato
  a2:a = randi:a(0.01 * 0.5, 1 / 0.05)                    // fundamental frequency jitter
  a3:a = randi:a(0.01 * 0.5, 1 / 0.1111)
  a4:a = randi:a(0.01 * 0.5, 1 / 1.2186)
  a5:a = k36 * (1 + k2) * (1 + a2 + a3 + a4)              // adjusted fundamental frequency
  // FOF unit-generators
  // amp fund fma..b oct tex  band debat atten olps fa..b dur
  a9:a = fof(i14, a5, k40, 0, 77, 0.003, 0.01, 0.007, 10, 1, 1, p3)
  a10:a = fof(i15, a5, k41, 0, 88, 0.003, 0.01, 0.007, 10, 1, 1, p3)
  a11:a = fof(i16, a5, k42, 0, 122, 0.003, 0.01, 0.007, 10, 1, 1, p3)
  a12:a = fof(i17, a5, k43, 0, 127, 0.003, 0.01, 0.007, 10, 1, 1, p3)
  a13:a = fof(i18, a5, k44, 0, 137, 0.003, 0.01, 0.007, 10, 1, 1, p3)
  // summation of formants and output
  a15:a = a9 + a10 + a11 + a12 + a13
  outs (a15 * i1 * a1) / 2, (a15 * i1 * a1) / 2
endin
</CsInstruments>
<CsScore>
t 0 60
i 1 0 7.5 .763 100 .01 .007 130 190 200 110 100 190 1.5 .7 2.9 .2 .2 2.
f 0 .01
e
</CsScore>
</CsoundSynthesizer>
