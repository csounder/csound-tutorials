<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-zucco-flute.csd: Waveguide Flute
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Esempio Cap.10.1_wgflute.csd

gk1       init      0.02                    ; kjet, 0.1 to 0.9

gk2       init      0.1                     ; gain, 0.1 to 0.5

gk3       init      1                       ; Vibrato, .1 to 10
; valori iniziali

          instr     1
ifrq      =         cpsmidinn(p4)           ; controllo midi
iamp      =         .305*p5/127
a1        wgflute   iamp, ifrq, gk1, 0.1, 0.1, gk2, gk3, 0.05, 1
kenv      linsegr   0, 2, 1, .2, .5, .2, 0  ; inviluppo d'ampiezza
          outs      a1*kenv, a1*kenv
          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1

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
