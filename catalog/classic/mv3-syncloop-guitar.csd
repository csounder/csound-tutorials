<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-syncloop-guitar.csd: Grains that Loop
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         16
nchnls    =         2
0dbfs     =         1

; Esempio Cap.9.4_syncloop.csd

          turnon    2
gasig1    init      0            ; inizializzo le variabili globali
gasig2    init      0
          instr     1999         ; the end
          event_i   "e", 0, 43
          endin

          instr     1

kamp      =         p4           ; ampiezza

kfreq     randomi   .001, 30, 1  ; density grain (1 a 100)
kpitch    randomi   .2, 2, 1     ; grain pitch(negative =backwards)
kgrsize   randomi   .01, .1, .1  ; grain size

ifun1     =         1            ; file audio in tabella
ifun2     =         3            ; inviluppo grano
iolaps    =         100          ; numero di sovrapposizioni

kstart    =         1            ; sezione per il loop
kend      =         2

kprate    =         1            ; timescale

al        syncloop  kamp, kfreq, kpitch, kgrsize, kprate, kstart, kend, ifun1, ifun2, iolaps
ar        syncloop  kamp, kfreq, kpitch, kgrsize, kprate, kstart+0.2, kend-0.2, ifun1, ifun2, iolaps

aclip1    clip      al, 0, .9
aclip2    clip      ar, 0, .9

          outs      aclip1*.7, aclip2*.7
          vincr     gasig1, aclip1
          vincr     gasig2, aclip2

          endin

          instr     2            ; reverb
; prende in ingresso le variabili globali
aL, aR    reverbsc  gasig1, gasig2, .9, 12000, sr, 0
          outs      aL*.7, aR*.7
          clear     gasig1, gasig2 ; azzera la memoria per evitare accumulo

          endin
</CsInstruments>
<CsScore>
i 1999 0 43  ; stops after 43 seconds
f 1 0 0 1 "vocal.aiff" 0 0 0
f 3 0 8192 -20 2  ; Hanning

i 1 0 40 1 .1 4
</CsScore>
</CsoundSynthesizer>
