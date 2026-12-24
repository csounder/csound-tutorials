<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-j503.csd: Study 5.3: Sequencer with Envelopes
; Jacob Joaquin. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

idur      =         p3
iamp      =         p4
iwave     =         p5
ifpch     =         p6
ifenv     =         p7
ifacc     =         p8

ilength   =         ftlen(ifpch)
ilenv     =         ftlen(ifenv)

aclock    phasor    1/idur
kclock    downsamp  aclock

ktpch     table     kclock * ilength, ifpch, 0, 0, 1
atenv     table     aclock * ilenv * ilength, ifenv, 0, 0, 1
atacc     table     aclock * ilength, ifacc, 0, 0, 1

kpch      =         cpspch(ktpch)
avco1     vco       1, kpch, iwave, .5, 1, 1/(cpspch(7.00))
avco2     vco       1, kpch*.994, iwave, .5, 1, 1/(cpspch(7.00))
avco      =         (avco1 + avco2) * .5 * iamp * atenv * atacc

agate     linseg    0, .015625, 1, idur - .03125, 1, .015625, 0
          outs      avco * agate, avco * agate
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1

f 100 0 8 -2 7.00 7.03 7.02 7.06 7.05 7.09 7.08 7.12
f 101 0 4 -2 6.04 6.08 6.11 7.04

f 200 0 8192 -7 0 4096 1 4096 0
f 201 0 256 -5 .001 64 1 192 .001

f 300 0 8 -2 2 1 2 1 1 2 0 1
f 301 0 4 -2 2 1 1 1
f 302 0 8 -2 2 0 1 0 1 0 2 0

t 0 90

i 1 0 4 .305 2 101 200 301
i 1 + 2 .305 1 100 200 300
i 1 + 2 .305 1 101 201 301
i 1 + 2 .305 1 100 201 300
i 1 + 2 .305 2 100 201 302

e
</CsScore>
</CsoundSynthesizer>
