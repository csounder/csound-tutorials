<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rcb-retrigger.csd: Restart a Note at Random
; Unknown author. From The Csound Catalog: Processing Studies. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

gacmb     init      0
garvb     init      0

          instr     1

idur      =         p3
iamp      =         p4
ichrd     =         p5
ipan      =         p6

krnd      rand      4
krndg     rand      .1
kdcyl     line      1, idur, 0
kdcyr     oscil     .5, 6, 30
kdcy      =         kdcyr+.5
kpan      line      ipan, idur, .5

start:
irnd      =         4 + i(krnd)
irndi     =         int(irnd)
igap      =         .12+ i(krndg)
ibw       =         1000*i(krndg)
          timout    0, igap, contin
          reinit    start

contin:

ifreq     table     irndi, ichrd
icps      =         cpspch(ifreq)

kenv1     expseg    .001, .005, 1, igap - .01, 1, .005, .001
kenv2     expseg    .001, .005, 1, igap*.5-.01, 1, .005, .001
kbw       line      0, igap, 2*ibw

a1        diskin    "perotin.aif", 1.01
a2        diskin    "perotin.aif", .98, .1

a1        =         a1 * kenv1
a2        =         a2 * kenv2

aflt      butterbr  a1+a2, icps, kbw

          outs      (aflt*kdcy*kdcyl*kpan)*2.5, (aflt*kdcy*kdcyl*(1-kpan))*2.5
          endin

; same thing, but with inverted random number

          instr     2

idur      =         p3
iamp      =         p4
ichrd     =         p5
ipan      =         p6

krnd      rand      4
krndg     rand      .1
kdcyl     line      1, idur, 0
kdcyr     oscil     .5, 12, 30
kdcy      =         kdcyr+.5
kpan      line      ipan, idur, .5

start:
irnd      =         4 - i(krnd)
irndi     =         int(irnd)
igap      =         .15- i(krndg)
ibw       =         1000*i(krndg)
          timout    0, igap, contin
          reinit    start

contin:

ifreq     table     irndi, ichrd
icps      =         cpspch(ifreq)

kenv1     expseg    .001, .005, 1, igap - .01, 1, .005, .001
kenv2     expseg    .001, .005, 1, igap*.5-.01, 1, .005, .001
kbw       line      ibw, igap, 0

a1        diskin    "perotin.aif", 1.01
a2        diskin    "perotin.aif", .98, .1

a1        =         a1*kenv1
a2        =         a2*kenv2

aflt      butterbr  a1+a2, icps, kbw

          outs      (aflt*kdcy*kdcyl*kpan)*2.5, (aflt*kdcy*kdcyl*(1-kpan))*2.5
          endin
</CsInstruments>
<CsScore>
f 1 0 8 -2 6.11 7.02 7.09 7.11 8.06 8.11 9.02 9.09
f 2 0 8 -2 7.00 7.02 7.09 7.11 8.04 8.00 8.09 8.11
f 3 0 8 -2 6.11 7.02 7.07 8.06 8.04 8.11 7.02 7.07
f 4 0 8 -2 6.09 7.02 7.07 8.06 8.04 8.09 7.02 7.07
f 5 0 8 -2 6.07 7.02 7.07 8.06 8.04 8.07 7.02 7.07
f 6 0 8 -2 6.11 7.02 7.09 8.02 8.06 8.11 9.02 9.09
f 7 0 8 -2 6.06 7.02 7.09 8.02 8.06 9.06 9.02 9.09
f 8 0 8 -2 6.07 7.02 7.07 8.02 8.07 9.07 9.02 9.07
f 9 0 8 -2 7.04 7.07 8.06 8.04 9.04 9.07 10.06 10.07
f 10 0 8 -2 7.11 7.07 8.06 7.11 8.11 9.07 10.06 10.07
f 11 0 8 -2 7.10 7.07 8.06 7.10 9.04 9.07 10.06 10.07
f 12 0 8 -2 7.09 7.07 8.06 7.09 9.04 9.07 10.06 10.07

f 30 0 4096 10 1
t 0 120
s
t 0 120

; instr start dur amp   chrd pan
i 1     0     3   10000 1    0
i .     +     5   .     2    .
i .     +     3   .     1    .
i .     +     5   .     2    .
i .     +     3   .     1    .
i .     +     5   .     2    .
i .     +     3   .     1    .
i .     +     1.5 .     6    .
i .     +     1.5 .     7    .
i .     +     2   .     8    .
i .     +     4   .     3    .
i .     +     .   .     .    .
i .     +     .   .     4    .
i .     +     .   .     .    .
i .     +     .   .     5    .
i .     +     .   .     .    .
i .     +     .   .     .    .
i .     +     .   .     .    .
i .     +     3   .     1    .
i .     +     5   .     2    .
i .     +     3   .     1    .
i .     +     5   .     2    .

;   same thing off   1 beat
i 1 1    3     10000 1 .3
i . +    5     .     2 .
i . +    3     .     1 .
i . +    5     .     2 .
i . +    3     .     1 .
i . +    5     .     2 .
i . +    3     .     1 .
i . +    1.5   .     6 .
i . +    1.5   .     7 .
i . +    2     .     8 .
i . +    4     .     3 .
i . +    .     .     . .
i . +    .     .     4 .
i . +    .     .     . .
i . +    .     .     5 .
i . +    .     .     . .
i . +    .     .     . .
i . +    .     .     . .
i . +    3     .     1 .
i . +    5     .     2 .
i . +    3     .     1 .
i . +    5     .     2 .

; other stereo side,

i 2 0 3   10000 1 1
i . + 5   .     2 .
i . + 3   .     1 .
i . + 5   .     2 .
i . + 3   .     1 .
i . + 5   .     2 .
i . + 3   .     1 .
i . + 1.5 .     6 .
i . + 1.5 .     7 .
i . + 2   .     8 .
i . + 4   .     3 .
i . + .   .     . .
i . + .   .     4 .
i . + .   .     . .
i . + .   .     5 .
i . + .   .     . .
i . + .   .     . .
i . + .   .     . .
i . + 3   .     1 .
i . + 5   .     2 .
i . + 3   .     1 .
i . + 5   .     2 .

; delayed 1

i 2 1 3   10000 1 .7
i . + 5   .     2 .
i . + 3   .     1 .
i . + 5   .     2 .
i . + 3   .     1 .
i . + 5   .     2 .
i . + 3   .     1 .
i . + 1.5 .     6 .
i . + 1.5 .     7 .
i . + 2   .     8 .
i . + 4   .     3 .
i . + .   .     . .
i . + .   .     4 .
i . + .   .     . .
i . + .   .     5 .
i . + .   .     . .
i . + .   .     . .
i . + .   .     . .
i . + 3   .     1 .
i . + 5   .     2 .
i . + 3   .     1 .
i . + 5   .     2 .
</CsScore>
</CsoundSynthesizer>
