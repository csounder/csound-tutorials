<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3102-modern.csd: A Voice in FOG
// after Michael Clarke. From The Csound Book, CD-ROM chapter 31. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Speech@global:i = ftgen(1, 0, 262144, 1, "speech.wav", 0, 0, 0)  // THE SOUND FILE
Rise@global:i   = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)  // THE RISE OF EVERY GRAIN

instr 1       // fog transforms a sound file
  size:i = ftlen(1)
  len:i = p4  // length of the sound, in seconds
  // A2: pitch, from 3 times the original to .2
  a2:a = linseg:a(1, p3 * 0.12, 1, p3 * 0.2, 3, p3 * 0.2, 0.7, p3 * 0.23, 0.2, p3 * 0.15, 1, p3 * 0.1, 1)
  // K2: the speed. 1 is the original
  k2:k = linseg:k(1, p3 * 0.1, 1, p3 * 0.1, 0.15, p3 * 0.35, 0.3, p3 * 0.25, 0.1, p3 * 0.1, 1, p3 * 0.1, 1)
  a5:a = phasor:a(k2 / len)
  // A1: a random variation, largest in the middle
  krnd:k = linseg:k(0, p3 * 0.12, 0, p3 * 0.4, 0.12, p3 * 0.3, 0.02, p3 * 0.08, 0, p3 * 0.1, 0)
  a1:a = randi:a(krnd, 9)
  spd:a = (a5 - a1) * len * sr / size
  dens:k = linseg:k(60, p3 * 0.15, 60, p3 * 0.3, 18, p3 * 0.35, 45, p3 * 0.2, 60)
  sig:a = fog(p5, dens, a2, spd, 0, 0, 0.01, 0.05, 0.02, 60, 1, 2, p3, 0, 1)
  sig2:a = fog(p5, dens * 0.97, a2 * 1.004, spd, 0, 0, 0.01, 0.05, 0.02, 60, 1, 2, p3, 0.5, 1)
  env:k = linseg:k(0, 0.05, 1, p3 - 1.05, 1, 1, 0)
  outch 1, sig * env, 2, sig2 * env
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  length  amp
i 1    0     40   5.9     .38
</CsScore>
</CsoundSynthesizer>
