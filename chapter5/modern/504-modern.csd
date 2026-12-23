<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 504-modern.csd: A Macro with an Argument
// John ffitch. From The Csound Book, chapter 5. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Full@global:i   = ftgen(1, 0, 4096, 10, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1)  // 16 harmonics
Hollow@global:i = ftgen(2, 0, 4096, 10, 16, 0, 14, 0, 12, 0, 10, 0, 8, 0, 6, 0, 4, 0)  // odd harmonics
Thin@global:i   = ftgen(3, 0, 4096, 10, 16, 0, 0, 13, 0, 0, 10, 0, 0, 7, 0, 0, 4, 0, 0, 1)  // every third harmonic

instr 504
  amp:i = p4
  freq:i = cpspch(p5)
  ratio3:i = p6
  ratio2:i = p7
  cutoff:i = p8 * p9

  env:k = linen(amp, 0.3, p3, 0.3)
  swell:k = linseg(0, p3 * 0.9, amp, p3 * 0.1, 0)
  osc1:a = oscil(env, freq, Full)
  osc2:a = oscil(env, freq * ratio2, Hollow)
  osc3:a = oscil(swell, freq * ratio3, Thin)
  outall(butterlp(osc1 + osc2 + osc3, cutoff))
endin
</CsInstruments>
<CsScore>
#define ARG(A) #6.345 1.03 $A. 234.9#

// ins  strt  dur  amp   pch   rat3  rat2 factor cutoff
i 504  0     1    0.69  8.00  $ARG(2.0)
i 504  +     4    0.72  8.04  $ARG(5.0)
</CsScore>
</CsoundSynthesizer>
