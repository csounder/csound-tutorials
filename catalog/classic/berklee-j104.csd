<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-j104.csd: Study 1.4: Too Much Offset
; Jacob Joaquin. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
aosc1     oscil     .57, 440, 1
aosc1     =         aosc1 + -.285
          outall    aosc1
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1

i 1 0 4
</CsScore>
</CsoundSynthesizer>
