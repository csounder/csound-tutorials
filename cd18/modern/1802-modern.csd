<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1802-modern.csd: Tape Transform and Structured Transform
// Michael A. Casey. From The Csound Book, CD-ROM chapter 18. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave

instr 1        // a sung vowel: excitation e through the formants s
  iexc:i = p4  // T1, transforms the excitation
  form:i = p5  // T2, transforms the formants
  jit:k = randi:k(0.01, 3)
  vib:k = oscil:k(0.01, 5.2 * iexc, 1)
  cps:k = linseg:k(110, p3 * 0.3, 131, p3 * 0.3, 123, p3 * 0.4, 98)
  cps = cps * iexc * (1 + vib + jit)
  aexc:a = buzz(1, cps, int(8000 / (cps + 20)), 1)
  morph:k = linseg:k(0, p3 * 0.35, 0, p3 * 0.3, 1, p3 * 0.35, 1)
  // the formants move from a to i
  a1:a = reson(aexc, (700 + (300 - 700) * morph) * form, 80 * form, 1)
  a2:a = reson(aexc, (1200 + (2200 - 1200) * morph) * form, 100 * form, 1)
  a3:a = reson(aexc, (2600 + (3000 - 2600) * morph) * form, 150 * form, 1)
  a4:a = reson(aexc, 3500 * form, 200 * form, 1)
  sig:a = a1 + a2 * 0.5 + a3 * 0.3 + a4 * 0.15
  env:k = linen:k(p6, 0.05 * p3, p3, 0.1 * p3)
  outall sig * env
endin
</CsInstruments>
<CsScore>
// THE ORIGINAL
//ins  strt  dur  excit  formant  amp
i 1    0     1.8  1      1        5

// TAPE TRANSFORM: PITCH, FORMANTS AND SPEED TOGETHER, THE MUNCHKIN EFFECT
//ins  strt  dur  excit  formant  amp
i 1    2.3   1.2  1.5    1.5      5

// STRUCTURED TRANSFORM: ONLY THE EXCITATION
//ins  strt  dur  excit  formant  amp
i 1    4     1.8  1.5    1        5

// ONLY THE FORMANTS
//ins  strt  dur  excit  formant  amp
i 1    6.3   1.8  1      1.5      5

// TAPE TRANSFORM DOWN
//ins  strt  dur  excit  formant  amp
i 1    8.6   2.7  .667   .667     5

// ONLY THE EXCITATION, DOWN
//ins  strt  dur  excit  formant  amp
i 1    11.8  1.8  .667   1        5
</CsScore>
</CsoundSynthesizer>
