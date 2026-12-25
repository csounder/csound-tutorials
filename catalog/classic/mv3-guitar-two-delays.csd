<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-guitar-two-delays.csd: Two Bands, Two Delays
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Esempio Cap.11.8_spectral delay1

          instr     1

asample   diskin2   "guitar.wav", 1, 0, 1

fftin     pvsanal   asample, 1024, 256, 1024, 1         ; fft-analisi

ibuf1, kt1 pvsbuffer fftin, 1                           ; quattro buffer di fftin

fread1    pvsbufread kt1-.2, ibuf1, 100, 2000           ; lettura buffer con tempi diversi
fread2    pvsbufread kt1-.3, ibuf1, 300, 5000

aout1     pvsynth   fread1                              ; risintesi
aout2     pvsynth   fread2

          outs      aout1+asample*.5, aout2+asample*.5  ; suono iniziale + buffer
          endin
</CsInstruments>
<CsScore>
i 1 0 20
</CsScore>
</CsoundSynthesizer>
