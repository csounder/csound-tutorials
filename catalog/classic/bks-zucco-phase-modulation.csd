<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-zucco-phase-modulation.csd: Phase Modulation with Feedback
; Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Esempio Cap.7.5_phase_modulation

          instr     1

icar      =         p5                          ; freq carrier
iamp      =         p4                          ; ampiezza
kmodfreq  linseg    p6/2, p3/2, p6, p3/2, p6/2  ; freq modulazione
kindex    linseg    0, p3/2, p7, p3/2, 0        ; indice di modulazione
kfeedback =         p8                          ; feedback
amod      oscili    kindex, kmodfreq, 1         ; oscillatore modulante
aphase    phasor    icar                        ; generatore di frequenza per tablei
acarrier  init      0                           ; inizializzo il carrier per il feedback
acarrier  tablei    aphase+amod+(acarrier*kfeedback), 1, 1, 0, 1 ; car+mod+feedbk
kenv      adsr      0.01, .9, 1, 0.6            ; inviluppo d'ampiezza
          outall    (acarrier*iamp)*kenv        ; uscita audio

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1
; p4 = ampiezza
; p5 = carrier
; p6 = modulation
; p7 = indice di modulazione
; p8 = feedback

i 1 0 4 .6 440 100 2 0
s
i 1 0 4 .6 440 440 6 .1
s
</CsScore>
</CsoundSynthesizer>
