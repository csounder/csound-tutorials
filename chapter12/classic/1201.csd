<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1201.csd: Simple FM, after Chowning
; Russell Pinkston. From The Csound Book, chapter 12. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1201                  ; SIMPLE FM INSTRUMENT
isine     =         1                     ; f1 HAS SINE TABLE
iamp      =         p4                    ; PEAK AMP OF CARRIER
icarhz    =         p5                    ; CARRIER FREQUENCY
imodhz    =         p6                    ; MODULATOR FREQUENCY
index     =         p7                    ; MAX INDEX OF MODULATION
index1    =         p8                    ; MINIMUM INDEX
irise     =         p9                    ; RISE TIME
idecay    =         p10                   ; DECAY TIME
isteady   =         p3-irise-idecay       ; STEADY STATE TIME
imaxdev   =         index*imodhz          ; D = I * M
imindev   =         index1*imodhz         ; MINIMUM DEVIATION
ivardev   =         imaxdev-imindev       ; VARIABLE DEVIATION
kenv      expseg    .001, irise, 1, isteady, 1, idecay, .001
kmodamp   =         imindev+ivardev*kenv  ; AMPLITUDE OF MODULATOR
amodsig   oscili    kmodamp, imodhz, isine ; GATED MODULATOR
acarsig   oscili    iamp*kenv, icarhz+amodsig, isine
          outall    acarsig
          endin
</CsInstruments>
<CsScore>
f1   0  2048  10 1 ; sine

; BRASS
; ins   strt  dur  amp  carhz  modhz  ndx  ndx1  rise  decay
i 1201  0     .6   0.6  440    440    5    0     .1    .2

; WOODWIND
; ins   strt  dur  amp  carhz  modhz  ndx  ndx1  rise  decay
i 1201  1     .6   0.6  900    300    2    0     .1    .2

; BASSOON
; ins   strt  dur  amp  carhz  modhz  ndx  ndx1  rise  decay
i 1201  2     .6   0.6  500    100    1.5  0     .1    .2

; CLARINET
; ins   strt  dur  amp  carhz  modhz  ndx  ndx1  rise  decay
i 1201  3     .6   0.6  900    600    4    2     .1    .2

; BELL
; ins   strt  dur  amp  carhz  modhz  ndx  ndx1  rise  decay
i 1201  4     15   0.6  200    280    10   0     .001  14.99
</CsScore>
</CsoundSynthesizer>
