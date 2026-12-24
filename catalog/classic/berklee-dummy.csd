<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-dummy.csd: Four Ways to Change the Loudness
; Robert Walen. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kdistance line      ftlen(1), p3, .00001
kampmod   tablei    kdistance, 1
kamp      =         ampdb(p4)*kampmod
a1        oscil     kamp, cpspch(p5), 1
          outall    a1/32768

          endin

          instr     2
kdistance line      ftlen(1), p3, .00001
kampmod   tablei    kdistance, 1
kamp      =         ampdb(p4*kampmod)
a1        oscil     kamp, cpspch(p5), 1
          outall    a1/32768

          endin

          instr     3

kdistance line      0, p3, 1
asig      oscil     ampdb(p4*kdistance), cpspch(p5), 1
          outall    asig/32768

          endin

          instr     4

kdistance line      0, p3, 1
asig      oscil     ampdb(p4)*kdistance, cpspch(p5), 1
          outall    asig/32768

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

;      OPTION/SHIFT/3   FOR SCREENDUMP
i 1 .5 10 90 8.00
s
i 2 .5 10 90 8.00
s
i 3 .5 10 90 8.00
s
i 4 .5 10 90 8.00
e
</CsScore>
</CsoundSynthesizer>
