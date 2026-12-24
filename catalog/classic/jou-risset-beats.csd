<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-risset-beats.csd: Beats: Where the Arpeggio Comes From
; Reginald Bain. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     11

idur      =         p3
if1       =         p4                   ; Frequency 1
if2       =         p5                   ; Frequency 2

aenv      linen     .423, .02, idur, .5  ; Amplitude envelope

a1        oscili    aenv, if1, 5         ; Two sinusoids with same
a2        oscili    aenv, if2, 5         ; amplitude envelope and phase

          outall    a1+a2

          endin

          instr     12

idur      =         p3
if1       =         p4                   ; Frequency 1
if2       =         p5                   ; Frequency 2

aenv      linen     .423, .02, idur, .5  ; Amplitude envelope

kfreq     expon     if1, idur, if2       ; Glissando control signal

a1        oscili    aenv, if1, 5         ; Static sine
a2        oscili    aenv, kfreq, 5       ; Sine glissando from
; if1 to if2
          outall    a1+a2

          endin
</CsInstruments>
<CsScore>
; Sine wave
f 5 0 4096 10 1

; Beating between two sinusoids with close frequencies

;        st      idur    if1     if2  ; BEAT FREQUENCY [DELTAF]
i 11 0  4 441 440  ; 1 beat per sec 1
i 11 5  . 439 440  ; Also 1 beat per sec 1
i 11 10 . 442 440  ; 2 beats per sec 2
i 11 15 . 443 440  ; 3 beats per sec 3
i 11 20 . 445 440  ; 5 beats per sec 5
i 11 25 . 448 440  ; 8 beats per sec 8
i 11 30 . 453 440  ; 13 beats per sec 13
i 11 35 . 461 440  ; 21
s  ; end section

;        st      idur    if1     if2 ; BEAT FREQUENCY [DELTAF]
i 11 0 1 440.1 440  ; 1 beat per 10 sec 0.1
; [2/10 = 1/5]
; [5/10 = 1/2]
s

;        st      idur    if1     if2 ; BEAT FREQUENCY [DELTAF]
s

;        st      idur    if1     if2  ; BEAT FREQUENCY [DELTAF]
; [8/100 = 2/25]
s

; TONE EXPERIMENT
; Unison -> beating -> roughness -> two separate tones

; if1 is a static A4 440 Hz, if2 varies from 440
; to 660 Hz, up a 3:2 fifth

;        st      idur    if1     if2
; if1 is a static A4 440 Hz, if2 varies from 440
; to 293.333 Hz, down a 3:2 fifth

s

e
</CsScore>
</CsoundSynthesizer>
