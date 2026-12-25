<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-flooper-random.csd: A Loop that Cannot Decide
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.8.4B_flooper2

          instr     1
kamp      =         .6                                          ; ampiezza
kpitch    randomi   .5, 2, 1                                    ; velocitâ lettura
kstart    randomh   0, 1, 4                                     ; punto iniziale
kend      randomh   1, 2, 4                                     ; punto finale
kcross    =         0.005                                       ; crossfade per il loop
ifn       =         1                                           ; tabella con il file da aprire

aout1     flooper2  kamp, kpitch, kstart, kend, kcross, ifn, 0, 0 ; lettura normale
aout2     flooper2  kamp, kpitch, kstart, kend, kcross, ifn, 0, 1 ; lettura contrario

          outs      aout1, aout2

          endin
</CsInstruments>
<CsScore>
f 1 0 0 1 "beats.wav" 0 0 0

i 1 0 20 0
s
</CsScore>
</CsoundSynthesizer>
