<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-j101.csd: Study 1.1: DC Offset
; Jacob Joaquin. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
ibias     =         p4
aosc      oscil     .305, 440, 1
aosc      =         aosc + ibias
          outall    aosc
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1

i 1 0 2 0
i 1 3 2 .305
</CsScore>
</CsoundSynthesizer>
