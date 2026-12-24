<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-j202.csd: Study 2.2: Phase of a Pan
; Jacob Joaquin. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
iphase    =         p4
kosc1     oscil     1, 1, 2, iphase
aosc1     oscil     .854, 262, 1
          outs      aosc1 * sqrt(1-kosc1), aosc1 * sqrt(kosc1)
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1
f 2 0 2 -2 0 1

i 1 0 2 0
i 1 3 2 .5
</CsScore>
</CsoundSynthesizer>
