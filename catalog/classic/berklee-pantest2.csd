<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-pantest2.csd: Equal Power Pan
; Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

; oscili       amplitude,frequency,gen function,[phase]

aosc      oscili    .854, 80, 1               ; interpolating oscilator

kpanfreq  line      1, p3, 100

apanctrl1 oscili    .5, kpanfreq, 1, .707106  ; START oscili from 45¡ phase point in wavetable
apanoff   =         apanctrl1 + .5            ; do not allow negative phase
; display       apanoff,3

          outs      aosc * apanoff, aosc * (1 - apanoff)
          endin
</CsInstruments>
<CsScore>
; pantest.sco
f 1 0 16384 10 1
i 1 0 20
e
</CsScore>
</CsoundSynthesizer>
