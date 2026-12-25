<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-syncgrain-keys.csd: New Grains for Every Key
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.9.3_syncgrain_midi.csd

          instr     1

iamp      =         1*p5/127
ipitch    =         cpsmidinn(p4)
kpitch    scale     ipitch, 1, 1.01  ; riscala pitch tra 1 e 1.01

; gli opcode birnd e rnd produrranno valori diversi ad ogni trigger midi

kfreq1    =         birnd(50)        ; density grain,bipolar random
kfreq2    =         birnd(50)        ; density grain

kgrsize1  =         rnd(.1)          ; grain size,unipolar random
kgrsize2  =         rnd(.2)          ; grain size

ifun1     =         1                ; file audio in tabella
ifun2     =         3                ; inviluppo grano
iolaps    =         100              ; numero di sovrapposizioni

kprate    =         1                ; timescale

al        syncgrain iamp, kfreq1, kpitch, kgrsize1, kprate, ifun1, ifun2, iolaps
ar        syncgrain iamp, kfreq2, kpitch, kgrsize2, kprate, ifun1, ifun2, iolaps

aclip1    clip      al, 0, 0dbfs     ; previene il clip entro un limite fissato
aclip2    clip      ar, 0, 0dbfs

kadsr     madsr     .4, 1, .5, .2

          outs      (aclip1*kadsr)*.8, (aclip2*kadsr)*.8

          endin
</CsInstruments>
<CsScore>
f 1 0 0 1 "vocal.aiff" 0 0 0
f 3 0 8192 -20 2  ; Hanning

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
e
</CsScore>
</CsoundSynthesizer>
