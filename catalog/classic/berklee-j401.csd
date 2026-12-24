<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-j401.csd: Study 4.1: An Oscillator from Two Opcodes
; Jacob Joaquin. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
iamp      =         p4
ifreq     =         p5

aphasor   phasor    ifreq

atable    table     aphasor * 8192, 1, 0, 0, 1
          outall    atable * iamp
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1

i 1 0 2 .854 262
</CsScore>
</CsoundSynthesizer>
