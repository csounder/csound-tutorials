<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-j501.csd: Study 5.1: Sequencer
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

ilength   =         ftlen(ifpch)

aclock    phasor    1/idur
kclock    downsamp  aclock

ktpch     table     kclock * ilength, ifpch, 0, 0, 1

kpch      =         cpspch(ktpch)
avco1     vco       1, kpch, iwave, .5, 1, 1/(cpspch(7.00))
avco2     vco       1, kpch*.994, iwave, .5, 1, 1/(cpspch(7.00))
avco      =         (avco1 + avco2) * .5 * iamp

agate     linseg    0, .015625, 1, idur - .03125, 1, .015625, 0
          outs      avco * agate, avco * agate
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1

f 100 0 8 -2 7.00 7.03 7.02 7.06 7.05 7.09 7.08 7.12

t 0 90

i 1 0 4 .305 2 100
i 1 + 2 .305 1 100
i 1 + 2 .305 1 100

e
</CsScore>
</CsoundSynthesizer>
