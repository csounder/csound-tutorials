<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-02_41_1.csd: Brass with a Random Shake
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:     02_41_1.ORC
; timbre:    brass
; synthesis: additive, same building blocks units(02)
; basic instrument with added random frequency variation(41)
; source:    #200 Brass-like Sounds through Independent Control of
; Harmonics, Risset(1969) /i1 and 17/
; coded:     jpg 8/93

          instr     1         ; *****************************************************************
idur      =         p3
iamp      =         p4
ifq1      =         p5
irise     =         p6        ; steep rise (.5 to 3 ms)
idec      =         p7        ; steep decay (4 to 11 ms)
ifundr    =         p8 * .06  ; 6% of fundamental

afqr      randi     ifundr, 10
aenv      linen     iamp, irise, idur, idec
a1        oscili    aenv, ifq1 + afqr, 1
          outall    a1 * 8
          endin
</CsInstruments>
<CsScore>
; ACCCI: 02_41_1.SCO
; coded: jpg 8/93

; GEN functions
; waveform
f 1 0 1024 9 1 1 0  ; sinus with amplitude 1, start phase 0

; score
;  instr 1  idur  iamp ifq1    irise   idec   ifundr

i 1 0 .17 .0061  554  .0006  .0112 554  ; first note
i 1 0 .17 .00488 1108 .0006  .0088 .  ; 9 harmonics
i 1 0 .17 .0107  1662 .00096 .0068 .
i 1 0 .15 .00946 2216 .00112 .0064 .
i 1 0 .14 .00488 2770 .00192 .0052 .
i 1 0 .14 .0061  3324 .00216 .0048 .
i 1 0 .14 .00302 3878 .00256 .0048 .
i 1 0 .14 .0061  4432 .0024  .0048 .
i 1 0 .14 .00244 4986 .0028  .0048 .

i 1 2    .15 .00153  293  .0008  .0112 293  ; second note
i 1 2    .15 .00244  586  .0008  .0112 .  ; 14 harmonics
i 1 2    .15 .00305  879  .00096 .0068 .
i 1 2    .15 .00534  1172 .00136 .0064 .
i 1 2    .15 .00549  1465 .002   .0052 .
i 1 2.01 .15 .00458  1758 .0024  .0048 .
i 1 2.01 .15 .00305  2051 .0028  .0048 .
i 1 2.01 .13 .00244  2344 .0028  .0048 .
i 1 2.01 .14 .00153  2637 .0032  .008  .
i 1 2.01 .14 .00244  2930 .0032  .008  .
i 1 2.01 .14 .00427  3223 .0036  .008  .
i 1 2.01 .13 .00275  3516 .0036  .008  .
i 1 2.01 .13 .00137  3809 .0032  .008  .
i 1 2.01 .13 .000763 4102 .0032  .0072 .

e
</CsScore>
</CsoundSynthesizer>
