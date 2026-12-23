<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-20_70_1.csd: Schottstaedt Strings, ACCCI Version
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:     20_70_1.ORC
; synthesis: FM(20),
; single-carrier, complex wave FM (70)
; string-like(1)
; source:    Schottstaedt(1977), adapted from string.orc: MIT(1993)
; coded:     jpg 10/93

          instr     1                        ; *****************************************************************
idur      =         p3
iamp      =         p4
ifqc      =         cpspch(p5)               ; S = fc +- ifm1 +- kfm2 +- lfm3
ifm1      =         ifqc
ifm2      =         ifqc*3
ifm3      =         ifqc*4
indx1     =         7.5/log(ifqc)            ; range from ca 2 to 1
indx2     =         15/sqrt(ifqc)            ; range from ca 2.6 to .5
indx3     =         1.25/sqrt(ifqc)          ; range from ca .2 to .038

irise     =         p6
idec      =         p7
inoisdur  =         .1
ivibdel   =         1
ivibwth   =         p9
ivibrte   =         p10

kvib      init      0
          timout    0, ivibdel, transient    ; delay vibrato ivibdel sec
kvbctl    linen     1, .5, idur-ivibdel, .1  ; vibrato control envelope
krnd      randi     .0075, 2                 ; random deviation vib width
kvib      oscili    kvbctl*ivibwth+krnd, ivibrte*kvbctl, 1 ; generator

transient:
          timout    inoisdur, p3, resume     ; execute for .2 secs only
ktrans    linseg    1, inoisdur, 0, 1, 0     ; transient envelope
anoise    randi     ktrans*iamp/4, .2*ifqc   ; attack noise...
attack    oscili    anoise, 2000, 1          ; ...centered around 2kHz

resume:
amod1     oscili    ifm1*(indx1+ktrans), ifm1, 1
amod2     oscili    ifm2*(indx2+ktrans), ifm2, 1
amod3     oscili    ifm3*(indx3+ktrans), ifm3, 1
asig      oscili    iamp, (ifqc+amod1+amod2+amod3)*(1+kvib), 1
asig      linen     asig+attack, irise, idur, idec
          outall    asig

          endin
</CsInstruments>
<CsScore>
; ACCCI: 20_70_1.SCO
; notes: melody taken from "Kennedy's Children" by E. Reitz
; coded: jpg 10/93

; GEN functions

; carrier
f 1 0 512 10 1

; score
t 0 40

;   start idur iamp ipch irise idec ivibdel ivibwth ivibrte
i 1 0     .5   .244 7.01 .2    .2   .75     .03     5.5
i 1 .8    .5   .214 6.09 .2    .2   .75     .03     5.5
i 1 1.2   2.5  .183 7.01 .2    .2   .75     .03     5.5
e
ji1 1.2 1.5 12000 6.08 .2 .2 .75 .03 5.5
i 1 3.0 .5  .244 6.07 .2 .2 .75 .03 5.5
i 1 3.4 1.5 .488 7.06 .2 .2 .75 .03 5.5
i 1 4.8 .5  .427 7.07 .2 .2 .75 .03 5.5
i 1 5.2 .5  .305 7.03 .2 .2 .75 .03 5.5
i 1 5.6 .5  .244 6.11 .2 .2 .75 .03 5.5
i 1 6.0 1.5 .244 7.02 .2 .2 .75 .03 5.5
i 1 7.4 .5  .366 6.10 .2 .2 .75 .03 5.5
i 1 7.8 2   .366 7.01 .2 .2 .75 .03 5.5
e
</CsScore>
</CsoundSynthesizer>
