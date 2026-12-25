<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-three-sines.csd: The Sum of Three Oscillators
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap2.2

          instr     1

a1        poscil    1, 220, 1   ; variabile a1 con frequenza 220 e funzione 1
a2        poscil    1, 440, 2   ; variabile a2 con frequenza 440 e funzione 2
a3        poscil    1, 880, 3   ; variabile a3 con frequenza 880 e funzione 3
asomma    sum       a1, a2, a3  ; variabile asomma in cui sommiamo a1,a2,a3

          outall    asomma*.3   ; uscita audio mono della variabile asomma

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1  ; una sola fondamentale
f 2 0 4096 10 1 1  ; fondamentale + seconda armonica
f 3 0 4096 10 1 0 1  ; fondamentale + terza armonica

i 1 0 4  ; instr 1 con attacco immediato e durata di 4 secondi
i 1 5 4  ; attacco al quinto secondo e durata di 4 secondi
</CsScore>
</CsoundSynthesizer>
