<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-flooper-modes.csd: Loop Forward, Loop Backward
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.8.4_flooper2

          instr     1
kamp      =         .6     ; ampiezza
kpitch    =         1      ; velocitâ¡ lettura
kstart    =         0      ; punto di inizio lettura file
kend      =         1      ; punto finale lettura file
kcross    =         0.005  ; crossfade per il loop
ifn       =         1      ; tabella con il file da aprire
imode     =         p4     ; con imode = 1 il file viene letto al contrario

aout      flooper2  kamp, kpitch, kstart, kend, kcross, ifn, 0, imode

          outall    aout
          endin
</CsInstruments>
<CsScore>
f 1 0 0 1 "beats.wav" 0 0 0

i 1 0 4 0
s
i 1 0 4 1
s
</CsScore>
</CsoundSynthesizer>
