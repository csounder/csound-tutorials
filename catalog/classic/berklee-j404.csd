<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-j404.csd: Study 4.4: Another Clock
; Jacob Joaquin. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
idur      =         p3
iamp      =         p4
ipch      =         cpspch(p5)
ishape    =         p6

aclock    oscil     .5, ipch, ishape, -1
aclock    =         aclock + .5

atable    table     aclock * 8191, 1, 0, 0, 1
          outall    atable * iamp

          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1
f 2 0 8192 -7 -1 4096 1 4096 -1

i 1 0 2 .854 7.00 2
</CsScore>
</CsoundSynthesizer>
