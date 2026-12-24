<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-zucco-bandpass.csd: Three Widths of a Band-Pass
; Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.6.8_Bandpass filter(nogui)

          instr     1

klfo      poscil    3, 5, 1             ; lfo
a1        buzz      1, 110+klfo, 100, 1
a2        buzz      1, 220+klfo, 100, 1
asum      sum       a1, a2              ; somma di due signal buzz
kfreq     randomi   1000, 4000, 1       ; curva random per filtro
kband     =         p4                  ; larghezza di banda
afilt     butterbp  asum, kfreq, kband  ; filtro passabanda
aout      balance   afilt, asum         ; bilanciamento audio dei due segnali
          outall    aout*.7

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1

i 1 0 10 10
s
i 1 0 10 100
s
i 1 0 10 1000
s
</CsScore>
</CsoundSynthesizer>
