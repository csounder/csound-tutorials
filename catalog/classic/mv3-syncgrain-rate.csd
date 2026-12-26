<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-syncgrain-rate.csd: One Number in syncgrain
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.9.3_syncgrain_basic.csd

          instr     1

kamp      =         1     ; Amplitude

kfreq     =         20    ; density grain

kpitch    =         1     ; grain pitch(negative =backwards)

kgrsize   =         .004  ; grain size (simile a Fof)

ifun1     =         1     ; file audio in tabella
ifun2     =         3     ; inviluppo grano
iolaps    =         100   ; numero di sovrapposizioni

kprate    =         p4    ; timescale

al        syncgrain kamp, kfreq, kpitch, kgrsize, kprate, ifun1, ifun2, iolaps

          outs      al, al

          endin
</CsInstruments>
<CsScore>
f 1 0 0 1 "vocal.aiff" 0 0 0
f 3 0 8192 -20 2  ; Hanning

i 1 0 10 1
s
i 1 0 10 100
s
</CsScore>
</CsoundSynthesizer>
