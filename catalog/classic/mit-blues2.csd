<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-blues2.csd: Blues with a Shadow
; Schaphor. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
amp       linen     .153, p3/2, p3, p3/2
a1        oscili    amp, cpspch(p5), 1
a2        oscili    amp, (3*cpspch(p5))/5, 1
          outall    a1+a2
          endin

          instr     2
amp       linen     .0763, p3/2, p3, p3/2
a1        oscili    amp, cpspch(p5), 1
a2        oscili    amp, (3*cpspch(p5))/5, 1
a3        oscili    amp, cpspch(p5+.01), 1
a4        oscili    amp, (3*cpspch(p5+.01))/5, 1
a5        oscili    amp, cpspch(p5+.03), 1
a6        oscili    amp, (3*cpspch(p5+.03))/5, 1
a7        oscili    amp, cpspch(p5+.04), 1
a8        oscili    amp, (3*cpspch(p5+.04))/5, 1
          outall    a1+a2+a3+a4+a5+a6+a7+a8
          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1
t 0 80
i 1 0    1   0 8.06
i 2 0    1   0 8.02
i 1 1    1   0 8.09
i 2 1    1   0 8.02
i 1 2    1   0 8.11
i 2 2    1   0 8.02
i 1 3    2.5 0 9
i 2 3    3   0 8.04
i 1 5.5  .5  0 8.11
i 1 6    3   0 8.09
i 2 6    3   0 8.02
i 1 9    3   0 8.09
i 2 9    3   0 8
i 1 12   1   0 8.06
i 2 12   1   0 8.02
i 1 13   1   0 8.09
i 2 13   1   0 8.02
i 1 14   1   0 8.11
i 2 14   1   0 8.02
i 1 15   2.5 0 9
i 2 15   3   0 8.04
i 1 17.5 .5  0 8.11
i 1 18   6   0 8.09
i 2 18   6   0 8.02
i 1 24   2.5 0 9
i 2 24   3   0 8
i 1 26.5 .5  0 8.11
i 1 27   3   0 8.09
i 2 27   3   0 8.02
i 1 30   2.5 0 9
i 2 30   3   0 8
i 1 32.5 .5  0 8.11
i 1 33   3   0 8.09
i 2 33   3   0 8.02
i 1 36   2.5 0 9
i 2 36   3   0 8
i 1 38.5 .5  0 8.11
i 1 39   2   0 8.09
i 2 39   3   0 8.02
i 1 41   1   0 8.11
i 1 42   6   0 8.11
i 2 42   6   0 8.04
e
</CsScore>
</CsoundSynthesizer>
