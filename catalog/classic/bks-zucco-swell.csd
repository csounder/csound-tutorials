<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-zucco-swell.csd: A Tone that Comes and Goes
; Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap3.2
          instr     1
kamp      linseg    0, p3/2, .5, p3/2, 0  ; inviluppo di ampiezza
a1        oscil     kamp, 440, 1          ; il parametro ampiezza prende come argomento l'inviluppo kamp
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1 1

i 1 0 8
</CsScore>
</CsoundSynthesizer>
