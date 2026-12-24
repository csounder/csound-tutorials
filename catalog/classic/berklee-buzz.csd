<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-buzz.csd: gbuzz
; Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
abuzz     gbuzz     .0305, 300, 70, 1, 1, 1
          outall    abuzz
          endin
</CsInstruments>
<CsScore>
; buzz.sco
f 1 0 32768 10 1
i 1 0 2
e
</CsScore>
</CsoundSynthesizer>
