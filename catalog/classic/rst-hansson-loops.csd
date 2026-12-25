<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-hansson-loops.csd: Three Loops with Three Lengths
; Hansson. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         16
nchnls    =         2
0dbfs     =         1

gisine    ftgen     1, 0, 4096, 10, 1, 0, .2, 0, .1, 0, .01     ; sine wave with partials
giscale1  ftgen     2, 0, 8, -2, 7.04, 8.01, 8.02, 8.05, 8.08, 9.03, 9.05, 9.09 ; table with pitches
giscale2  ftgen     3, 0, 8, -2, 10.03, 9.01, 9.06, 9.03, 9.04, 9.10, 9.12, 10.00 ; table with pitches
giscale3  ftgen     4, 0, 8, -2, 6.07, 6.04, 7.02, 7.07, 7.02, 6.10, 7.07, 7.05 ; table with pitches
gitrig1   ftgen     5, 0, 8, 2, 1, 0, 1, 1, 1, 1, 1, 0          ; trigger points 1st layer
gitrig2   ftgen     6, 0, 8, 2, 1, 0, 1, 0, 1, 0, 1, 0          ; trigger points 2nd layer
gitrig3   ftgen     6, 0, 8, 2, 1, 1, 0, 1, 1, 0, 0, 1          ; trigger points 2nd layer

          instr     1

itempo    =         .06                                         ; tempo 2 b.p.s

kmetro    metro     60/itempo
ibeat1    =         3
iloopdur1 =         (ibeat1+1)*itempo

          if (kmetro == 1) then
start1a:                                                        ; start outer loop
          timout    0, iloopdur1, loop1a
          reinit    start1a

loop1a:
icount1   =         -1                                          ; in order to have icount begin on zero

start2a:                                                        ; start inner loop
          timout    0, itempo, loop2a
          reinit    start2a

loop2a:

icount1   =         icount1+1

ifreq1    table     icount1, giscale1
itrig1    table     icount1, gitrig1

          schedwhen itrig1, 8, 0, .95, 1, ifreq1

          rireturn

          if (icount1 == ibeat1) then                           ; restart outer loop after last beat
          reinit    start1a
          endif
          endif

ibeat2    =         2
iloopdur2 =         (ibeat2+1)*itempo

          if (kmetro == 1) then
start1b:                                                        ; start outer loop
          timout    0, iloopdur2, loop1b
          reinit    start1b

loop1b:

icount2   =         -1

start2b:                                                        ; start inner loop
          timout    0, itempo, loop2b
          reinit    start2b

loop2b:

ktime2    phasor    1/itempo
icount2   =         icount2+1

ifreq2    table     icount2, giscale2
itrig2    table     icount2, gitrig2

          schedwhen itrig2, 8, 0, .75, 1, ifreq2

          rireturn

          if (icount2 == ibeat2) then                           ; restart outer loop after last beat
          reinit    start1b
          endif
          endif

ibeat3    =         3
iloopdur3 =         (ibeat3+1)*itempo

          if (kmetro == 1) then
start1c:                                                        ; start outer loop
          timout    0, iloopdur3, loop1c
          reinit    start1c

loop1c:

icount3   =         -1

start2c:                                                        ; start inner loop
          timout    0, itempo, loop2c
          reinit    start2c

loop2c:

ktime3    phasor    1/itempo
icount3   =         icount3+1

ifreq3    table     icount3, giscale3
itrig3    table     icount3, gitrig3

          schedwhen itrig3, 8, 0, .75, 1, ifreq3

          rireturn

          if (icount3 == ibeat3) then                           ; restart outer loop after last beat
          reinit    start1c
          endif
          endif

          endin

          instr     8

icps      =         cpspch(p5)

aenv      expseg    .001, .01, .5, p3-.01, .001

a1        oscil     p4*aenv, icps, gisine

aleft     =         a1*.7
aright    =         a1*.3

          outs      aleft*.7, aright*.7

          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
