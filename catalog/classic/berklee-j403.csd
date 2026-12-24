<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-j403.csd: Study 4.3: A Phasor as Drummer
; Jacob Joaquin. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
idur      =         p3
iamp      =         p4
ipch      =         cpspch(p5)
irate     =         p6

aphasor   phasor    irate
atable    table     aphasor * 8191, 2

aosc1     oscil     iamp, ipch, 1, -1
aosc1     =         aosc1 * atable
          outall    aosc1
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1 0 0 0 0 0 .5 0 0 .3 0 0 0 .2 0 0 .1
f 2 0 8192 -7 0 192 1 200 .6 7800 0

i 1 0 2 .305 7.00 4
i 1 + . .    7.05 3
i 1 + . .    7.02 8
i 1 + . .    7.07 6
i 1 + . .    7.00 .5

i 1 12 2 .305 7.07 4
i 1 +  . .    .    4
i 1 +  . .    .    4
i 1 +  . .    .    4
i 1 +  . .    .    3
i 1 +  . .    .    2
i 1 +  . .    .    2
i 1 +  . .    .    8
i 1 +  . .    .    3
i 1 +  . .    .    12

i 1 12 2 .305 7.072 2
i 1 +  . .    .     3
i 1 +  . .    .     8
i 1 +  . .    .     6
i 1 +  . .    .     6
i 1 +  . .    .     3
i 1 +  . .    .     6
i 1 +  . .    .     3
i 1 +  . .    .     12
i 1 +  . .    .     4

e
</CsScore>
</CsoundSynthesizer>
