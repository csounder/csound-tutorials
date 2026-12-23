<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3101-modern.csd: A Voice Dissolves
// after Michael Clarke. From The Csound Book, CD-ROM chapter 31. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 16384, 10, 1)  // SINE
Rise@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)  // THE RISE OF EVERY GRAIN

instr 1  // a voice becomes six streams, and a voice again
  // how far we are from the voice: 0, 1, 0
  far:k = linseg:k(0, p3 * 0.2, 0, p3 * 0.2, 1, p3 * 0.2, 1, p3 * 0.2, 0, p3 * 0.2, 0)
  // K14 -> K19: like a voice at both ends, equal in the middle
  k14:k = 1 + (0.6 - 1) * far
  k15:k = 0.45 + (0.6 - 0.45) * far
  k16:k = 0.35 + (0.6 - 0.35) * far
  k17:k = 0.4 + (0.6 - 0.4) * far
  k18:k = 0.14 + (0.6 - 0.14) * far
  k19:k = 0.1 + (0.6 - 0.1) * far
  // A5: the common fundamental, with vibrato
  vib:a = poscil:a(p4 * 0.012, 5.5)
  a5:a = p4 + vib
  // A20 -> A25: each stream multiplies the fundamental on its own path
  a20:a = expseg:a(1, p3 * 0.2, 1, p3 * 0.25, 0.02, p3 * 0.2, 0.05, p3 * 0.15, 1, p3 * 0.2, 1)
  a21:a = expseg:a(1, p3 * 0.25, 1, p3 * 0.15, 0.08, p3 * 0.25, 0.015, p3 * 0.15, 1, p3 * 0.2, 1)
  a22:a = expseg:a(1, p3 * 0.22, 1, p3 * 0.2, 0.05, p3 * 0.15, 0.012, p3 * 0.23, 1, p3 * 0.2, 1)
  a23:a = expseg:a(1, p3 * 0.3, 1, p3 * 0.2, 0.03, p3 * 0.2, 0.12, p3 * 0.12, 1, p3 * 0.18, 1)
  a24:a = expseg:a(1, p3 * 0.18, 1, p3 * 0.2, 0.1, p3 * 0.2, 0.025, p3 * 0.24, 1, p3 * 0.18, 1)
  a25:a = expseg:a(1, p3 * 0.26, 1, p3 * 0.14, 0.04, p3 * 0.3, 0.09, p3 * 0.12, 1, p3 * 0.18, 1)
  // A30 -> A35: and its own path for the formant
  a30:a = linseg:a(1, p3 * 0.25, 1, p3 * 0.25, 1.9, p3 * 0.3, 1, p3 * 0.2, 1)
  a31:a = linseg:a(1, p3 * 0.25, 1, p3 * 0.25, 0.55, p3 * 0.3, 1, p3 * 0.2, 1)
  a32:a = linseg:a(1, p3 * 0.25, 1, p3 * 0.15, 0.4, p3 * 0.4, 1, p3 * 0.2, 1)
  a33:a = linseg:a(1, p3 * 0.25, 1, p3 * 0.35, 1.6, p3 * 0.2, 1, p3 * 0.2, 1)
  a34:a = linseg:a(1, p3 * 0.25, 1, p3 * 0.25, 0.7, p3 * 0.3, 1, p3 * 0.2, 1)
  a35:a = linseg:a(1, p3 * 0.25, 1, p3 * 0.2, 0.3, p3 * 0.35, 1, p3 * 0.2, 1)
  // K40: one octave lower by the end
  k40:k = linseg:k(0, p3 * 0.4, 0, p3 * 0.4, 1, p3 * 0.2, 1)
  // the grains are longer when you can hear them one by one
  dur:k = 0.02 + 0.08 * far
  dec:k = 0.007 + 0.04 * far
  a9:a = fof(k14, a5 * a20, 609 * a30, k40, 100 * (1 - 0.9 * far), 0.003, dur, dec, 200, 1, 2, p3)
  a10:a = fof(k15, a5 * a21, 1000 * a31, k40, 100 * (1 - 0.9 * far), 0.003, dur, dec, 200, 1, 2, p3)
  a11:a = fof(k16, a5 * a22, 2450 * a32, k40, 120 * (1 - 0.9 * far), 0.003, dur, dec, 200, 1, 2, p3)
  a12:a = fof(k17, a5 * a23, 2700 * a33, k40, 130 * (1 - 0.9 * far), 0.003, dur, dec, 200, 1, 2, p3)
  a13:a = fof(k18, a5 * a24, 3240 * a34, k40, 135 * (1 - 0.9 * far), 0.003, dur, dec, 200, 1, 2, p3)
  a14:a = fof(k19, a5 * a25, 4400 * a35, k40, 140 * (1 - 0.9 * far), 0.003, dur, dec, 200, 1, 2, p3)
  // K41 and K42: the odd and the even streams go their own ways
  k41:k = linseg:k(1, p3 * 0.2, 1, p3 * 0.2, 0.2, p3 * 0.2, 0.8, p3 * 0.2, 0, p3 * 0.2, 0)
  k42:k = linseg:k(1, p3 * 0.25, 1, p3 * 0.2, 0.9, p3 * 0.2, 0.1, p3 * 0.2, 0, p3 * 0.15, 0)
  env:k = linseg:k(0, 0.5, 1, p3 - 2, 1, 1.5, 0)
  odd:a = (a9 + a11 + a13) * env * p5
  even:a = (a10 + a12 + a14) * env * p5
  outch 1, odd * k41 + even * k42, 2, odd * (1 - k41) + even * (1 - k42)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  freq  amp
i 1    0     30   220   .3
</CsScore>
</CsoundSynthesizer>
