<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-zucco-additive-tables.csd: Eight Partials that Jump
; Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Esempio Cap.6.2_simple_additive_table_B

          instr     1

iamp      =         p4
ibasefreq =         p5                              ; frequenza base
iamptab   =         p6                              ; tabella ampiezze
ipartial  =         p7                              ; tabella parziali

k1        randomh   1, 7, 4                         ; indice della tabella letto in modo casuale
k2        randomh   1, 7, 5                         ; simile ad un arpeggio di armonici con rate indipendente
k3        randomh   1, 7, 6
k4        randomh   1, 7, 1
k5        randomh   1, 7, .5
k6        randomh   1, 7, .6
k7        randomh   1, 7, .7

; tabella delle parziali
kfreqtable1 table     k1, ipartial
kfreqtable2 table     k2, ipartial
kfreqtable3 table     k3, ipartial
kfreqtable4 table     k4, ipartial
kfreqtable5 table     k5, ipartial
kfreqtable6 table     k6, ipartial
kfreqtable7 table     k7, ipartial

; tabella ampiezze
iamptable1 table     1, iamptab
iamptable2 table     2, iamptab
iamptable3 table     3, iamptab
iamptable4 table     4, iamptab
iamptable5 table     5, iamptab
iamptable6 table     6, iamptab
iamptable7 table     7, iamptab

; otto oscillatori
a1        poscil    iamp*2, ibasefreq, 1            ; frequenza fondamentale
a2        poscil    iamp*iamptable1, ibasefreq*kfreqtable1, 1
a3        poscil    iamp*iamptable2, ibasefreq*kfreqtable2, 1
a4        poscil    iamp*iamptable3, ibasefreq*kfreqtable3, 1
a5        poscil    iamp*iamptable4, ibasefreq*kfreqtable4, 1
a6        poscil    iamp*iamptable5, ibasefreq*kfreqtable5, 1
a7        poscil    iamp*iamptable6, ibasefreq*kfreqtable6, 1
a8        poscil    iamp*iamptable7, ibasefreq*kfreqtable7, 1

aout      sum       a1, a2, a3, a4, a5, a6, a7, a8  ; somma degli oscillatori
aout      =         aout/8
kenv      mxadsr    1, .5, .8, .2

          outs      aout*kenv, aout*kenv            ; uscita con inviluppo

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1
f 3 0 -7 -2 .9 .8 .7 .6 .5 .4 .3 .2  ; ampiezze parziali

f 2 0 -7 -2 1 1.1 1.2 1.3 1.4 1.5 1.6 1.7  ; parziali
f 4 0 -7 -2 1 2 3 4 5 6 7 8
f 5 0 -7 -2 1 1.2 1.4 1.6 1.8 2 2.4 2.6
f 6 0 -7 -2 1 2 4 5 7 8 10 11
f 7 0 -7 -2 1 1.3 1.5 1.7 1.9 2.11 3.13 4.15

i 1 0 10 .6 440 3 2
s
i 1 0 10 .6 440 3 4
s
i 1 0 10 .6 440 3 5
s
i 1 0 10 .6 440 3 6
s
i 1 0 10 .6 440 3 7
s
</CsScore>
</CsoundSynthesizer>
