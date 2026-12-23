<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 507.csd: A Section Kept in Another File
; John ffitch. From The Csound Book, chapter 5. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     507
i1        =         cpsoct(p5)
k1        expseg    .000000003, .05, p4, p3-.05, .000000003
k2        linseg    1.69, .1, 1.75, p3-.1, 1.69
a1        foscil    k1, i1, 1, 2.01, k2, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1 ; sine

; ins  strt  dur  amp  oct
i 507  0     2    0.3  9.2
s
f0 1
s                        ; define a section...
#include "section1"
s                        ; ... and repeat it
#include "section1"
s
</CsScore>
</CsoundSynthesizer>
