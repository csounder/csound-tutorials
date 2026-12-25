<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-fof2-voices.csd: A Vowel from Three Notes
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.9.8_fof2

gifn      ftgen     1, 0, 16384, 11, 1
gishape   ftgen     10, 0, 8192, 19, 0.5, 0.5, 270, 0.5

          instr     1

kamp      =         p4    ; ampiezza

; formanti
kform1    line      p6, p3, p7

; larghezza di banda delle formanti
kbn1      line      p8, p3, p9

kfund     =         p5    ; frequenza fondamentale
koct      =         0     ; indice di ottavizzazione
; 0.003,0.02,0.007 valori consigliati per la sintesi vocale
kris      =         0.003
kdur      =         0.02
kdec      =         0.007
iolaps    =         1000  ; massimo numero di fof
ifna      =         1     ; funzione sinusoide
ifnb      =         10    ; funzione attack,decay
idur      =         p3    ; durata di fof

; vibrato con componente random
kvib      jitter    4, .5, 20
kphs      =         0     ; No phase modulation (constant kphs)

kgliss    line      0, p3, .8

; inviluppo
kadsr     adsr      .3, 1, .4, .2

a1        fof2      kamp*kadsr, kfund+kvib, kform1, koct, kbn1, kris, kdur, kdec, iolaps, ifna, ifnb, idur, kphs, kgliss

          outs      a1, a1

          endin
</CsInstruments>
<CsScore>
; p4 = ampiezza
; p5 = frequenza base
; p6,p7 = glissando tra formanti
; p8,p8 = larghezza di banda delle formanti

i 1 0 4 .8 60 650 400 80 70
s
i 1 0 4 .8 120 650 400 80 70
s
i 1 0 4 .8 240 650 400 80 70
s
i 1 0 4 .8 480 650 400 80 70
s
</CsScore>
</CsoundSynthesizer>
