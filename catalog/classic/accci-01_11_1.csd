<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-01_11_1.csd: Tremolo with Random Variation
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:     01_11_1.ORC
; synthesis: simple(01),
; LFO modulating amplitude of basic instrument + % random
; amplitude variation (11)
; coded:     jpg 10/93

          instr     1                       ; ****************************************************************
idur      =         p3
iamp      =         p4
ifq1      =         p5
if1       =         p6
if2       =         p7
ifq3      =         p8
iperc     =         p9                      ; random amplitude in percent of iamp
ifqr      =         p10                     ; frequency of bingo

a4        randi     (iamp/100)*iperc, ifqr  ; % random amplitude variation

a3        oscili    a4+iamp, ifq3, 1        ; LFO modulating amplitude

a2        oscili    a3, 1/idur, if2         ; envelope

a1        oscili    a2, ifq1, if1           ; waveform
          outall    a1
          endin
</CsInstruments>
<CsScore>
; ACCCI: 01_11_1.SCO
; coded: jpg 10/93

; GEN functions
; waveform
f 1 0 2048 10 1 .4 .2 .1 .1 .05  ; six harmonics

; envelope
f 31 0 512 7 0 1 0 49 .8 100 .9 50 .7 150 .2 162 0

;  score                                   LFO     RAND
; instr 1  idur iamp ifq1 if1 if2 ifq3 iperc ifqr
i 1     1  1.5  .244 1109 1   31  4    1     40
i 1     3  .    .    .    .   .   .    50    .
i 1     6  .    .    .    .   .   .    80    .
i 1     9  .    .    .    .   .   .    1     110
i 1     12 .    .    .    .   .   .    50    .
i 1     15 .    .    .    .   .   .    80    .
e
</CsScore>
</CsoundSynthesizer>
