<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-zucco-loop-envelope.csd: An Envelope that Repeats
; Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.3.4_loopseg

          instr     1

kfreq     =         p4  ; velocitï¿½ loop
ktrig     =         0   ; attiva loopseg
itime0    =         0   ; definisce segmenti
kvalue0   =         0
itime1    =         1
kvalue1   =         .5  ; ampiezza
itime2    =         1
kvalue2   =         0

ksig      loopseg   kfreq, ktrig, itime0, kvalue0, itime1, kvalue1, itime2, kvalue2

a1        oscil     ksig, 220, 1

          outall    a1

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1 0 1 0 1 0 1

i 1 0  4  2
i 1 5  5  .2
i 1 11 10 8
</CsScore>
</CsoundSynthesizer>
