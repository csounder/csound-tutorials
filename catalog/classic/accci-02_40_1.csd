<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-02_40_1.csd: Starship
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:        02_40_1.ORC
; timbre:       machine-like, starship
; synthesis:    additive(02),
; continuous pitch control by LFO (40)
; source:       new
; coded:        jpg 9/93

          instr     1                    ; *****************************************************************
iamp1     =         p4/6
ifq1      =         p5
irate     =         1/p6
ioff2     =         p7
ioff3     =         p8
ioff4     =         p9
ioff5     =         p10
ioff6     =         p11

ae        oscili    ifq1, irate, 35      ; pitch contour
a6        oscili    iamp1, ae, 11        ;
a5        oscili    iamp1, ae+ioff2, 11  ;
a4        oscili    iamp1, ae+ioff3, 11  ; 6 parallel oscillators
a3        oscili    iamp1, ae+ioff4, 11  ; with medium frequency
a2        oscili    iamp1, ae+ioff5, 11  ; offsets
a1        oscili    iamp1, ae+ioff6, 11  ;
          outall    a1+a2+a3+a4+a5+a6

          endin
</CsInstruments>
<CsScore>
; ACCCI: 02_40_1.SCO
; coded: jpg 9/93

; GEN functions
; waveforms
f 11 0 512 9 1 1 0  ; sine

; continuous pitch control function: LFO
f 35 0 512 7 .25 30 .25 110 .5 60 .25 10 .25 60 .5 20 .75 222 .5

; score

;                  pitch control     frequency offsets
;     idur iamp1   ifq1     irate    ioff2   ioff3   ioff4   ioff5    ioff6
i 1 0 20 .244 1000 20 4.5 9.4 23 39 84

e
</CsScore>
</CsoundSynthesizer>
