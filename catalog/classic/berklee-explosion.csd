<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-explosion.csd: Explosion
; Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; explosion.orc

          instr     2

kfreq     expon     1300, p3, 20
aboom     randi     .305, 750
asweep    oscili    aboom, kfreq, 1
kpan      linseg    0, .25, 1, 1, 0, .25, 1, .25, 0, 2, .5, 2.25, .5
athunder  oscili    aboom, 80, 1
          outs      (asweep * kpan) + (athunder * .9), (asweep * (1 - kpan)) + (athunder * .9)
          endin
</CsInstruments>
<CsScore>
; explosion.sco

f 1 0 16384 10 1

i 2 0 6
e
</CsScore>
</CsoundSynthesizer>
