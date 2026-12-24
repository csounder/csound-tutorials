<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-pleasure2-modern.csd: Pleasure, Second Layer
// Yevgen Stupka. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 256, 7, 1, 126, 1, 2, .2, 126, .2, 2, 1)
Tab4@global:i = ftgen(4, 0, 256, 7, 0, 128, 1, 128, 0)

instr 2

  k4:k = line:k(p8, p3, p9)
  k3:k = line:k(p10, p3, p11)
  k2:k = oscil:k(p5, k3 / p3, 2)          // p5= freq mod depth
  k1:k = oscil:k(1, k3 / p3, 4)           // p6= mod freq
  panL:k = linseg:k(0, p13, p15, p17, 0)  // p7= audio freq
  panR:k = linseg:k(0, p14, p16, p18, 0)  // p10= from howfast?
  a2:a = oscil:a(k2, k4, 1)               // p11= to howfast?
  a1:a = oscil:a(panR * k1, a2 + p7, 1)   // p12=
  a3:a = oscil:a(panL * (1 - k1), a2 + p7, 1)
  outs a1 / 11299, a3 / 11299
endin
</CsInstruments>
<CsScore>
// p1                  p5

i 2 0  14 . 100 220 111 333 40 20 . 4 6 10000 10000 10 8
i 2 10 12 . 80  552 420 552 69 60 . 3 3 8000  8000  7  7
e
</CsScore>
</CsoundSynthesizer>
