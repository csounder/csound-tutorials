<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-winkelfm-modern.csd: FM in Two Rooms
// Winkelman. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 9, 1, 1, 0, 1.1, .2, 0)  // USE 1.1 .1 0 IF THIS STINKS
Tab2@global:i = ftgen(2, 0, 512, 7, 0, 256, 1, 256, 0)

instr 1
  k1:k = linseg:k(p4 * 0.1, p3 * 0.2, p4, p3 * 0.8, p4 * 0.2)
  k2:k = linseg:k(4, 0.2, 2, p3 - 0.2, 1.9)
  gk3@global:k = oscil:k(1, p6 / p3, 2)
  k4:k = linseg:k(p5, p3 * 0.1, p5 * 1.1, p3 * 0.9, p5 * 0.95)
  ga1@global:a = foscili(k1, k4, 3, 1.007, k2, 1)
  // outs1    ga1*gk3
  // outs2    ga1*(1-gk3)                   ;TRYING TO GET DELAY ON BOTH SIDES
  // outs2    ga1*(1-gk3)
endin

instr 3
  k1:k = linseg:k(p4 * 0.1, p3 * 0.2, p4, p3 * 0.8, p4 * 0.2)
  // k1       linen     p4,.2,p3,.2
  k2:k = linseg:k(4, 0.2, 2, p3 - 0.2, 1.9)
  gk3 = oscil:k(1, p6 / p3, 2)
  k4:k = linseg:k(p5, p3 * 0.1, p5 * 0.95, p3 * 0.9, p5 * 1.1)
  ga2@global:a = foscili(k1, k4, 3, 1.007, k2, 1)
  // outs1    ga2*gk3
  // outs2    ga2*(1-gk3)                   ;TRYING TO GET DELAY ON BOTH SIDES
  // outs2    ga1*(1-gk3)
endin

instr 2
  a1:a = reverb(ga1 + ga2, 0.5)
  outs1 a1 * (1 - gk3)
  outs2 a1 * gk3
endin
</CsInstruments>
<CsScore>
i 2 0 45.2  // REVERB GUY

i 1 0    15 .00916 40    1
i 3 0    15 .00916 40.25 1
i 1 .2   15 .00763 41    1
i 3 .2   15 .00916 39.25 1
i 1 11   15 .00916 45    1
i 1 11.2 15 .00763 46    1
i 3 11   15 .00916 45.25 1
i 3 11.2 15 .00916 44.25 1
i 1 21   15 .00916 87    1
i 1 21.2 15 .00763 87.5  1
i 3 21   15 .00916 86    1
i 3 21.2 15 .00763 85    1
i 1 30   15 .00916 102   1
i 1 30.2 15 .00916 103   1
i 3 30   15 .00916 102   1
i 3 30.2 15 .00916 101   1
s

i 1 0   .2  .00916 50  1  // P6 = PAN FUNCTION IN ORC /P3
i 1 0.2 .   .      >   3
i 1 0.4 .   .      >   5
i 1 0.6 .   .      >   7
i 1 0.8 .   .      >   9
i 1 1   .2  .00916 >   1
i 1 1.2 .   .      >   3
i 1 1.4 .   .      >   5
i 1 1.6 .   .      >   7
i 1 1.8 .   .      >   9
i 1 2   .2  .0916  >   1
i 1 2.2 .   .      >   3
i 1 2.4 .   .      >   5
i 1 2.6 .   .      >   7
i 1 2.8 .   .      500 9
i 2 0   3.5
s

i 1 0    .3  .0916 600 1
i 1 .7   4.3 .     500 1
i 1 5.5  .2  .     400 .1
i 1 6    .5  .     300 .1
i 1 7    1   .     200 2
i 1 8    2   .     100 15
i 1 10   .2  .0916 50  1
i 1 10.2 .   .     100 3
i 1 10.4 .   .     200 5
i 1 10.6 .   .     300 7
i 1 10.8 .   .     400 9
i 1 11   10  .     500 11

i 2 0 22
s
</CsScore>
</CsoundSynthesizer>
