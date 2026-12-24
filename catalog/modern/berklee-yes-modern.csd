<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-yes-modern.csd: Yes
// Friendenreich. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, .5, .8, .22, .578, .66, .345, .9, .89, .89)  // use GEN10 to compute a sine wave
Tab2@global:i = ftgen(2, 0, 512, 10, 1)

instr 1
  k1:k = linseg:k(0, p3 * 0.1, 1000, p3 * 0.3, 800, p3 * 0.4, 600, p3 * 0.2, 0)
  k2:k = expseg:k(p4, p3 * 0.5, p5, p3 * 0.5, p6)
  k3:k = linseg:k(0, p3 * 0.1, 1000, p3 * 0.3, 800, p3 * 0.4, 600, p3 * 0.2, 0)
  k4:k = expseg:k(p4, p3 * 0.5, p5, p3 * 0.5, p6)
  a1:a = oscil:a(k1, k2, 1)
  a2:a = oscil:a(k3, k4 / 220, 2)
  a3:a delayr 1, 1
  delayw a1
  outall (a1 * a2 / 100 * a3 / 5000) / 1725
endin
</CsInstruments>
<CsScore>
// P4=START FREQ
// P5=MAX FREQ
// P6=END FREQ

//  inst  srt  dur
i 1 0 6 440   880   440
i 1 + . <     <     <
i 1 + . <     <     <
i 1 + . <     <     <
i 1 + . <     <     <
i 1 + . <     <     <
i 1 + . <     <     <
i 1 + . <     <     <
i 1 + . <     <     <
i 1 + . 10000 20000 5000
e
</CsScore>
</CsoundSynthesizer>
