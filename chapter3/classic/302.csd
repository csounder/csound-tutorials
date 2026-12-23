<CsoundSynthesizer>
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
; 302.csd: A Clarinet in Four Sections
; John ffitch. From The Csound Book, chapter 3. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     303
iamp      =         p4
ifrq      =         cpspch(p5)
ivibfrq   =         p6
ivibamt   =         p7
istiff    =         p8
kv        linseg    0, .5, 0, 1, 1, p3-.5, 1
a1        wgclar    iamp, ifrq, istiff, .1, .1, .2, ivibfrq, kv*ivibamt, 1, 50
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine

; ins  strt  dur  amp   pch   vfrq  vamt  stiff
i 303  0     2    0.46  7.00  4     0.3   1
i 303  2     1    0.61  7.04  5     0.4   2
i 303  3     1    0.76  7.07  6     0.5   3
s
; ins  strt  dur  amp   pch   vfrq  vamt  stiff
i 303  0     4    0.92  8.00  7     0.6   4
s
; ins  strt  dur  amp   pch   vfrq  vamt  stiff
i 303  0     2    0.46  8.00  4     0.3   1
i 303  2     1    0.61  7.07  5     0.4   2
i 303  3     1    0.76  7.04  6     0.5   3
s
; ins  strt  dur  amp   pch   vfrq  vamt  stiff
i 303  0     4    0.92  7.00  7     0.6   4
</CsScore>
</CsoundSynthesizer>
