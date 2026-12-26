<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-granular-synth.csd: Granular Synthesizer
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Giorgio Zucco (2012)

gasig1    init      0
gasig2    init      0

giadd     ftgen     14, 0, 8193, 9, 1, 1, 0, 1.02, .28, 0, .98, .14, 0, 4, .22, 0, 7, .39, 0 ; bell
gihanning ftgen     200, 0, 8192, -20, 2  ; Hanning
gibarlett ftgen     300, 0, 8192, -20, 3  ; Bartlett (Triangle)

          instr     1

gkfn1     init      14                    ; Func 1, 1 to 14: wt1 | wt2 | wt3 | wt4 | wt5 | wt6 | wt7 | wt8 | wt9 | wt10 | wt11 | wt12 | wt13 | wt14
gkfn2     init      5                     ; Func 2, 1 to 14: wt1 | wt2 | wt3 | wt4 | wt5 | wt6 | wt7 | wt8 | wt9 | wt10 | wt11 | wt12 | wt13 | wt14
; grain
kcps      =         p5*.5                 ; grain freq
kfmd      init      200                   ; Random, 1 to 2000
kgdur     init      .02                   ; Size, 0.005 to 0.2
iovrlp    =         1                     ; Density, 1 to 10
kfreq     init      0                     ; Frequency, 0 to 30

iwfn1     =         200                   ; inviluppo a1
iwfn2     =         300                   ; inviluppo a2

; adsr
iatt      =         0.2
idec      =         1
isus      =         1
irel      =         .5

a1        grain2    kcps, kfmd, kgdur, iovrlp, gkfn1, iwfn1
a2        grain2    kcps*2, kfmd, kgdur, iovrlp, gkfn2, iwfn2

adel1     randh     .009, kfreq
adel2     randh     .009, kfreq
klfo      poscil    .01, .1, 4            ; Lfo
afl1      flanger   a1, adel1+klfo, .9
afl2      flanger   a2, adel2+klfo, .9

kadsr     mxadsr    iatt, idec, isus, irel

aleft     clip      (a1+afl1)*.1, 2, .8
aright    clip      (a2+afl2)*.1, 2, .8

          outs      ((aleft)*kadsr)*.63, ((aright)*kadsr)*.63

          vincr     gasig1, (aleft)*kadsr
          vincr     gasig2, (aright)*kadsr
          endin

          instr     3
klevel    init      0                     ; Reverb, 0 to 1
al, ar    reverbsc  gasig1*.5, gasig2*.5, .85, 16000, sr, 0
kpan1     randomi   0, 1, 4
kpan2     randomi   0, 1, 8
aout1, aout2 pan2      al, kpan1
aout3, aout4 pan2      ar, 1-kpan2
          outs      ((aout1+aout2)*klevel)*.63, ((aout3+aout4)*klevel)*.63
          clear     gasig1, gasig2
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
f 2 0 4096 10 1 0 .111 0 .04 0 .02 0 .012  ; Triangular1
f 3 0 4096 10 1 0 .111 0 .04 0 .02 0 .012 0 .009 0 .007  ; Triangular 2
f 5 0 4096 10 1 0 0.3 0 0.2 0 0.14 0 0.1 0 0.09 0 0.07 0 0.06 0 0.05  ; square
f 4 0 4096 10 1 0 .333333 0 .2 0 .142857 0 .111111 0 .090909 0 .076923  ; Square
f 6 0 4096 10 1 1 1 1 .7 .5 .3 .1  ; pulse

f 7 0 4096 10 1 0 0 1  ; sine+4
f 8 0 4096 10 1 0 0 0 1  ; sine+5
f 9 0 4096 10 1 0 0 0 0 1  ; sine+6
f 10 0 4096 10 1 0 0 0 0 0 1  ; sine+7
f 11 0 4096 10 1 0 0 0 0 0 0 1  ; sine+8
f 12 0 4096 10 1 0 0 0 0 0 0 0 1  ; sine+9
f 13 0 4096 10 1 0 0 0 0 0 0 0 0 1  ; sine+10

i 3 0 14
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
