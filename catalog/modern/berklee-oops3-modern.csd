<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-oops3-modern.csd: Oops
// Friendenreich. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, .5, .8, .22, .578, .66, .345, .9, .89, .89)  // USE GEN10 TO COMPUTE A SINE WAVE
Tab2@global:i = ftgen(2, 0, 512, 10, 1)

instr 1
  k1:k = linseg:k(0, p3 * 0.4, 1000, p3 * 0.3, 800, p3 * 0.1, 700, p3 * 0.2, 0)
  k2:k = expseg:k(p4, p3 * 0.4, p5, p3 * 0.6, p6)
  k3:k = linseg:k(0, p3 * 0.1, 1000, p3 * 0.3, 500, p3 * 0.4, 900, p3 * 0.2, 0)
  k4:k = expseg:k(p4, p3 * 0.6, p5, p3 * 0.4, p6)
  a1:a = oscil:a(k1, k2, 1)
  a2:a = oscil:a(k3, k4 / 220, 2)
  a3:a delayr 0.001, 1
  delayw a1
  a4:a = reverb(a1 + a2 + a3, 4.5)
  outs (a1 + a2 / 100 + a3 / 1000 + a4 / 100) / 13107, (a1 + a4 / 1000) / 13107
endin

instr 2
  k1:k = linseg:k(0, p3 * 0.4, 100, p3 * 0.3, 80, p3 * 0.1, 70, p3 * 0.2, 0)
  k2:k = expseg:k(p4, p3 * 0.4, p5, p3 * 0.6, p6)
  k3:k = linseg:k(0, p3 * 0.1, 100, p3 * 0.3, 50, p3 * 0.4, 90, p3 * 0.2, 0)
  k4:k = expseg:k(p4, p3 * 0.6, p5, p3 * 0.4, p6)
  a1:a = oscil:a(k1, k2, 1)
  a2:a = oscil:a(k3, k4 / 220, 2)
  a3:a delayr 0.001, 1
  delayw a1
  a4:a = reverb(a1 + a2 + a3, 4.5)
  outs (a1 + a2 / 100 + a3 / 1000 + a4 / 100) / 13107, (a1 + a4 / 1000) / 13107
endin

instr 3
  k1:k = linseg:k(0, p3 * 0.4, 10000, p3 * 0.3, 8000, p3 * 0.1, 7000, p3 * 0.2, 0)
  k2:k = expseg:k(p4, p3 * 0.4, p5, p3 * 0.6, p6)
  k3:k = linseg:k(0, p3 * 0.1, 10000, p3 * 0.3, 5000, p3 * 0.4, 9000, p3 * 0.2, 0)
  k4:k = expseg:k(p4, p3 * 0.6, p5, p3 * 0.4, p6)
  a1:a = oscil:a(k1, k2, 1)
  a2:a = oscil:a(k3, k4 / 220, 2)
  a3:a delayr 0.001, 1
  delayw a1
  a4:a = reverb(a1 + a2 + a3, 4.5)
  outs (a1 + a2 / 100 + a3 / 1000 + a4 / 100) / 13107, (a1 + a4 / 1000) / 13107
endin
</CsInstruments>
<CsScore>
// P4=START FREQ
// P5=MAX FREQ
// P6=END FREQ

//  inst  srt  dur
i 1 0   8 440   880   440
i 1 +   . <     <     <
i 1 +   . <     <     <
i 1 +   . 10000 20000 5000
i 2 .5  8 10000 20000 5000
i 2 +   . <     <     <
i 2 +   . <     <     <
i 2 +   . 20000 10000 20000
i 3 3.1 8 20000 10000 20000
i 3 +   . <     <     <
i 3 +   . <     <     <
i 3 +   . 440   880   440

e
</CsScore>
</CsoundSynthesizer>
