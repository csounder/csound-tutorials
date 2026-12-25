<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-harp-delays.csd: A Harp in Many Delays
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.11.9_spectral delay2

          instr     1

aleft, aright diskin2   "slowharp.wav", 1, 0, 1

fftin1    pvsanal   aleft, 4092, 256, 4092, 0                  ; fft-analisi,left e right separati
fftin2    pvsanal   aright, 4092, 256, 4092, 0

ibuf1, kt1 pvsbuffer fftin1, 4                                 ; 4-sec buffer
ibuf2, kt2 pvsbuffer fftin2, 3                                 ; 3-sec buffer

; ksig randomh kmin,kmax,rate
kdel1     randomh   .05, 1, 1                                  ; valori random per ritardi
kdel2     randomh   .1, 1.2, 2
kdel3     randomh   .5, 1.4, 3
kdel4     randomh   .1, 2, 4
kdel5     randomh   .1, 2.2, 5
kdel6     randomh   .1, 2.4, 6
kdel7     randomh   .1, 2.5, 7
kdel8     randomh   .1, 2.6, 8

kiminrnd  =         2000                                       ; valore base range
; valori random per range di frequenza massimo per pvsbufread
; valore massimo = (sample rate) / 2

khi1      randomi   kiminrnd, (sr)/2, 1
khi2      randomi   kiminrnd, (sr)/2, 2
khi3      randomi   kiminrnd, (sr)/2, 3
khi4      randomi   kiminrnd, (sr)/2, 4
khi5      randomi   kiminrnd, (sr)/2, 5
khi6      randomi   kiminrnd, (sr)/2, 6
khi7      randomi   kiminrnd, (sr)/2, 7
khi8      randomi   kiminrnd, (sr)/2, 8

fread1    pvsbufread kt1-kdel1, ibuf1, 500, khi1               ; 8 punti di lettura diversi
fread2    pvsbufread kt2-kdel2, ibuf2, 500, khi2
fread3    pvsbufread kt1-kdel3, ibuf1, 500, khi3
fread4    pvsbufread kt2-kdel4, ibuf2, 500, khi4
fread5    pvsbufread kt1-kdel5, ibuf1, 500, khi5
fread6    pvsbufread kt2-kdel6, ibuf2, 500, khi6
fread7    pvsbufread kt1-kdel7, ibuf1, 500, khi7
fread8    pvsbufread kt2-kdel8, ibuf2, 500, khi8

fsall1    pvsmix    fread1, fread2                             ; mixa due componenti spettrali
fsall2    pvsmix    fread3, fread4
fsall3    pvsmix    fread5, fread6
fsall4    pvsmix    fread7, fread8

aout1     pvsynth   fsall1                                     ; risintesi
aout2     pvsynth   fsall2
aout3     pvsynth   fsall3
aout4     pvsynth   fsall4

aL        sum       aout1, aout2
aR        sum       aout3, aout4

          outs      (aL*.6+aleft*.6)*.7, (aR*.6+aright*.6)*.7  ; segnale iniziale + spectral delay
          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
