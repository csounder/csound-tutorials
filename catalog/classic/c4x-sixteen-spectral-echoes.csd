<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; c4x-sixteen-spectral-echoes.csd: Psychodelay
; Giorgio Zucco. From The Csound Catalog: Csound for Live: More Devices. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Psychodelay 1.0 by Giorgio Zucco (2011-2012)
; Csound5 plugin M4L
; Copyright (c) 2012 Giorgio Zucco,some rights reserved.
; www.csoundforlive.com

          instr     1

aleft     diskin2   "fox.wav", 1, 0, 1                          ; the sound that goes in
aright    =         aleft

ifftsize  =         1024

fftin1    pvsanal   aleft, ifftsize, 256, ifftsize, 0           ; fft-analisi,left e right separati
fftin2    pvsanal   aright, ifftsize, 256, ifftsize, 0

ibuf1, kt1 pvsbuffer fftin1, 3.5                                ; 4-sec buffer
ibuf2, kt2 pvsbuffer fftin2, 4                                  ; 3-sec buffer

krate1    init      0.85
krate2    init      1.2
krate3    init      1.55
krate4    init      1.9
krate5    init      2.25
krate6    init      2.6
krate7    init      2.95
krate8    init      3.3
krate9    init      3.65
krate10   init      4.0
krate11   init      4.35
krate12   init      4.7
krate13   init      5.05
krate14   init      5.4
krate15   init      5.75
krate16   init      6.1

kmaxdel1  init      0.18
kmaxdel2  init      0.4
kmaxdel3  init      0.54
kmaxdel4  init      0.8
kmaxdel5  init      0.9
kmaxdel6  init      1.2
kmaxdel7  init      1.26
kmaxdel8  init      1.6
kmaxdel9  init      1.62
kmaxdel10 init      2.0
kmaxdel11 init      1.98
kmaxdel12 init      2.4
kmaxdel13 init      2.34
kmaxdel14 init      2.8
kmaxdel15 init      2.7
kmaxdel16 init      3.2

kiminrnd  init      300                                         ; Lowest band, 50 to 2000
; valori random per range di frequenza massimo per pvsbufread
; valore massimo = (sample rate) / 2

khi1      randomi   kiminrnd, (sr)/8, krate1
khi2      randomi   kiminrnd, (sr)/8, krate2
khi3      randomi   kiminrnd, (sr)/8, krate3
khi4      randomi   kiminrnd, (sr)/8, krate4
khi5      randomi   kiminrnd, (sr)/8, krate5
khi6      randomi   kiminrnd, (sr)/8, krate6
khi7      randomi   kiminrnd, (sr)/8, krate7
khi8      randomi   kiminrnd, (sr)/8, krate8
khi9      randomi   kiminrnd, (sr)/8, krate9
khi10     randomi   kiminrnd, (sr)/8, krate10
khi11     randomi   kiminrnd, (sr)/8, krate11
khi12     randomi   kiminrnd, (sr)/8, krate12
khi13     randomi   kiminrnd, (sr)/8, krate13
khi14     randomi   kiminrnd, (sr)/8, krate14
khi15     randomi   kiminrnd, (sr)/8, krate15
khi16     randomi   kiminrnd, (sr)/8, krate16

fread1    pvsbufread kt1-kmaxdel1, ibuf1, 100+kiminrnd*.5, khi1 ; 8 punti di lettura diversi
fread2    pvsbufread kt2-kmaxdel2, ibuf2, 100+kiminrnd*.5, khi2
fread3    pvsbufread kt1-kmaxdel3, ibuf1, 100+kiminrnd*.5, khi3
fread4    pvsbufread kt2-kmaxdel4, ibuf2, 100+kiminrnd*.5, khi4
fread5    pvsbufread kt1-kmaxdel5, ibuf1, 100+kiminrnd*.5, khi5
fread6    pvsbufread kt2-kmaxdel6, ibuf2, 100+kiminrnd*.5, khi6
fread7    pvsbufread kt1-kmaxdel7, ibuf1, 100+kiminrnd*.5, khi7
fread8    pvsbufread kt2-kmaxdel8, ibuf2, 100+kiminrnd*.5, khi8
fread9    pvsbufread kt1-kmaxdel9, ibuf1, 100+kiminrnd*.5, khi9 ; 8 punti di lettura diversi
fread10   pvsbufread kt2-kmaxdel10, ibuf2, 100+kiminrnd*.5, khi10
fread11   pvsbufread kt1-kmaxdel11, ibuf1, 100+kiminrnd*.5, khi11
fread12   pvsbufread kt2-kmaxdel12, ibuf2, 100+kiminrnd*.5, khi12
fread13   pvsbufread kt1-kmaxdel13, ibuf1, 100+kiminrnd*.5, khi13
fread14   pvsbufread kt2-kmaxdel14, ibuf2, 100+kiminrnd*.5, khi14
fread15   pvsbufread kt1-kmaxdel15, ibuf1, 100+kiminrnd*.5, khi15
fread16   pvsbufread kt2-kmaxdel16, ibuf2, 100+kiminrnd*.5, khi16

fsall1    pvsmix    fread1, fread2                              ; mixa due componenti spettrali
fsall2    pvsmix    fread3, fread4
fsall3    pvsmix    fread5, fread6
fsall4    pvsmix    fread7, fread8
fsall5    pvsmix    fread9, fread10
fsall6    pvsmix    fread11, fread12
fsall7    pvsmix    fread13, fread14
fsall8    pvsmix    fread15, fread16

aout1     pvsynth   fsall1                                      ; risintesi
aout2     pvsynth   fsall2
aout3     pvsynth   fsall3
aout4     pvsynth   fsall4
aout5     pvsynth   fsall5
aout6     pvsynth   fsall6
aout7     pvsynth   fsall7
aout8     pvsynth   fsall8

aL        sum       aout1, aout2, aout3, aout4
aR        sum       aout5, aout6, aout7, aout8

kfilter   init      150                                         ; High-pass, 20 to 2000

kcutoff   tonek     kfilter, 10

afilt1    butterhp  aL, kcutoff
afilt2    butterhp  aR, kcutoff

kdry      init      0.75                                        ; Mix, 0 to 1
kdrywet   tonek     kdry, 10
konoff    init      1

          if konoff = 1 then
abusL     =         (afilt1*kdrywet)*.5+aleft*(1-kdrywet)
abusR     =         (afilt2*kdrywet)*.5+aright*(1-kdrywet)

          elseif konoff = 0 then
abusL     =         aleft
abusR     =         aright
          endif

          outs      abusL, abusR
          endin
</CsInstruments>
<CsScore>
i 1 0 14
e
</CsScore>
</CsoundSynthesizer>
