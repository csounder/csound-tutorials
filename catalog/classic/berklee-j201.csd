<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-j201.csd: Study 2.1: Phase and Click
; Jacob Joaquin. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
iphase    =         p4

kenv1     linseg    1, p3 *.75, 1, p3 *.25, 0
aosc1     oscil     .977 * kenv1, 262, 1, iphase
          outall    aosc1
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1

i 1 1 1 0
i 1 3 1 .0625
i 1 5 1 .125
i 1 7 1 .1875
i 1 9 1 .25
</CsScore>
</CsoundSynthesizer>
