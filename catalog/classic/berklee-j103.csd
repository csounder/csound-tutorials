<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-j103.csd: Study 1.3: Bias on a Vibrato
; Jacob Joaquin. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1
aosc1     oscil     .854, 262, 1
          outall    aosc1
          endin

          instr     2
ibias     =         p4
kosc1     oscil     .5, 4, 2
kosc1     =         kosc1 + ibias
aosc1     oscil     .854, 262 + (262 * kosc1), 1
          outall    aosc1
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1
f 2 0 2 -2 1 -1

i 1 0 2
i 2 2 2 0

i 1 4 2
i 2 6 2 .5
</CsScore>
</CsoundSynthesizer>
