<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-syncgrain-two.csd: Two Streams of Synchronous Grains
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         16
nchnls    =         2
0dbfs     =         1

; Esempio Cap.9.3_syncgrain2.csd

          instr     1

kamp      =         1           ; Amplitude

kfreq1    randomi   .1, 50, .5  ; density grain
kfreq2    randomi   .1, 50, 2   ; density grain
kpitch1   randomi   .2, 2, .5   ; grain pitch(negative =backwards)
kpitch2   randomi   .2, 2, 2    ; grain pitch(negative =backwards)
kgrsize1  randomi   .01, .1, .5 ; grain size
kgrsize2  randomi   .01, .1, 1  ; grain size

ifun1     =         1           ; file audio in tabella
ifun2     =         3           ; inviluppo grano
iolaps    =         100         ; numero di sovrapposizioni

kprate    =         1           ; Timescale

al        syncgrain kamp, kfreq1, kpitch1, kgrsize1, kprate, ifun1, ifun2, iolaps
ar        syncgrain kamp, kfreq2, kpitch2, kgrsize2, kprate, ifun1, ifun2, iolaps

          outs      al*.77, ar*.77

          endin
</CsInstruments>
<CsScore>
f 1 0 0 1 "vocal.aiff" 0 0 0
f 3 0 8192 -20 2  ; Hanning

i 1 0 40
</CsScore>
</CsoundSynthesizer>
