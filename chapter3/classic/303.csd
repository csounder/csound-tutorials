<CsoundSynthesizer>
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
; 303.csd: Bells and Electric Pianos, a Little Too Loud
; John ffitch. From The Csound Book, chapter 3. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     304
iamp      =         p4
ifrq      =         cpspch(p5)
ivibfrq   =         p6
ivibamt   =         p7
kv        linseg    0, .5, 0, 1, 1, p3-.5, 1
a1        fmbell    iamp, ifrq, 1, 1.2, kv*ivibamt, ivibfrq, 1, 1, 1, 1, 1
          outall    a1
          endin

          instr     305
iamp      =         p4
ifrq      =         cpspch(p5)
ivibfrq   =         p6
ivibamt   =         p7
kv        linseg    0, .5, 0, 1, 1, p3-.5, 1
a1        fmrhode   iamp, ifrq, 1, 1.2, kv*ivibamt, ivibfrq, 1, 1, 1, 1, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine

t 0 120
; ins  strt  dur  amp   pch   vfrq  vamt
i 304  0     9    0.46  7.00  5     0.5
i 304  1     7    0.4   7.04  4     0.6
i 304  2     6    0.37  7.07  6     0.7
i 304  3     5    0.34  8.00  7     0.8
; ins  strt  dur  amp   pch   vfrq  vamt
i 305  .5    5    0.46  9.00  5     0.8
i 305  1.5   6    0.4   8.07  4     0.7
i 305  2.5   7    0.37  8.04  6     0.6
i 305  3.5   9    0.34  8.00  7     0.9
</CsScore>
</CsoundSynthesizer>
