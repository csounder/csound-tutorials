<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-j402.csd: Study 4.2: Sync with a Phasor
; Jacob Joaquin. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
idur      =         p3
iamp      =         p4
ipch      =         cpspch(p5)
isync     =         p6

aenv1     linseg    1, idur * .5, isync, idur * .5, 1

aphasor   phasor    ipch

atable    table3    aphasor  * 8192 * aenv1, 1, 0, 0, 1
          outall    atable * iamp
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 7 -1 8192 1

i 1 0 4 .763 6.00 8
i 1 4 4 .763 6.05 16
</CsScore>
</CsoundSynthesizer>
