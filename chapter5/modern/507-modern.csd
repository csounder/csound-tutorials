<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 507-modern.csd: A Section Kept in Another File
// John ffitch. From The Csound Book, chapter 5. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 4096, 10, 1)  // sine

instr 507
  amp:i = p4
  freq:i = cpsoct(p5)

  env:k = expseg(0.000000003, 0.05, amp, p3 - 0.05, 0.000000003)
  index:k = linseg(1.69, 0.1, 1.75, p3 - 0.1, 1.69)
  outall(foscil(env, freq, 1, 2.01, index, Sine))
endin
</CsInstruments>
<CsScore>
// ins  strt  dur  amp  oct
i 507  0     2    0.3  9.2
s
f0 1
s                        // define a section...
#include "section1"
s                        // ... and repeat it
#include "section1"
s
</CsScore>
</CsoundSynthesizer>
