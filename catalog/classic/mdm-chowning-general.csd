<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-chowning-general.csd: Chowning's Brass on the Keys
; John Chowning. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

; p4  = AMPLITUDE OF OUTPUT WAVE
; p5  = CARRIER FREQUENCY SPECIFIED IN HZ
; p6  = MODULATING FREQUENCY SPECIFIED IN HZ
; p7  = MODULATION INDEX 1
; p8  = MODULATION INDEX 2
; p9  = CARRIER ENVELOPE FUNCTION
; p10 = MODULATOR ENVELOPE FUNCTION

knote     =         cpsmidinn(p4)
iveloc    =         1*p5/127
kgate     linenr    iveloc/2, 0, .2, .01

i1        =         1/.6                   ; ONE CYCLE PER DURATION OF NOTE
i2        =         0 * 440                ; CALCULATES DEVIATION FOR INDEX 1
i3        =         (5-0) * 440            ; CALCULATES DEVIATION FOR INDEX 2

ampcar    oscil     .305, i1, 2            ; AMPLITUDE ENVELOPE FOR THE CARRIER
ampmod    oscil     i3, i1, 2              ; AMPLITUDE ENVELOPE FOR THE MODULATOR

amod      oscili    ampmod+i2, knote, 1    ; MODULATING OSCILLATOR
asig      oscili    ampcar, knote+amod, 1  ; CARRIER OSCILLATOR
          outall    asig*kgate

          endin

; THIS IS A DOUBLE CARRIER FM INSTRUMENT USED TO PLACE A FORMANT PEAK IN THE SPECTRUM
; THE SPECIFIC VALUES AND INSTRUMENT DESIGN COME FROM JOHN M. CHOWNING'S ARTICLE
; "THE SYNTHESIS OF COMPLEX AUDIO SPECTRA BY MEANS OF FREQUENCY MODULATION"

          instr     2

; p4  = AMPLITUDE OF OUTPUT WAVE
; p5  = CARRIER FREQUENCY SPECIFIED IN HZ
; p6  = MODULATING FREQUENCY SPECIFIED IN HZ
; p7  = MODULATION INDEX 1
; p8  = MODULATION INDEX 2
; p9  = CARRIER ENVELOPE FUNCTION
; p10 = MODULATOR ENVELOPE FUNCTION
; p11 = AMPLITUDE SCALER FOR SECOND CARRIER
; p12 = MODULATION INDEX SCALER FOR SECOND CARRIER
; p13 = FREQUENCY OF SECOND CARRIER SPECIFIED IN HZ

knote     =         cpsmidinn(p4)
iveloc    =         1*p5/127
kgate     linenr    iveloc/2, 0, .2, .01

i1        =         1/.6                   ; ONE CYCLE PER DURATION OF NOTE
i2        =         0 * 440                ; CALCULATES DEVIATION FOR INDEX 1
i3        =         (5-0) * 440            ; CALCULATES DEVIATION FOR INDEX 2

ampcar    oscil     .305, i1, 2            ; AMPLITUDE ENVELOPE FOR THE CARRIER
ampmod    oscil     i3, i1, 2              ; AMPLITUDE ENVELOPE FOR THE MODULATOR

amod      oscili    ampmod+i2, knote, 1    ; MODULATING OSCILLATOR
asig1     oscili    ampcar, knote+amod, 1  ; CARRIER OSCILLATOR
asig2     oscili    ampcar*.2, 2100+(amod*.5), 1 ; SECOND CARRIER OSCILLATOR
          outall    (asig1+asig2)*kgate

          endin
</CsInstruments>
<CsScore>
; SINE WAVE
f 1 0 1024 9 1 1 0

; ADSR TRUMPET ENVELOPE - FIG 1.11
f 2 0 513 7 0 85.33 1 85.33 .75 85.33 .65 170.66 .50 85.33 0

; Ar woodwind envelope for carrier - fig 1.12
f 3 0 513 7 0 100 1 392 .9 20 0

; Gated woodwind envelope for modulator - fig 1.13
f 4 0 513 7 0 100 1 412 1

; Exponential decaying envelope for bell-like timbres.
f 5 0 513 5 1 512 .001

; Modification of exponential envelope for drumlike sounds
f 6 0 513 5 .7 16 .8 48 1 64 .8 128 .2 256 .001

; MODULATOR ENVELOPE FOR WOOD-DRUM SOUNDS
f 7 0 513 7 0 12 1 52 0 460 0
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

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85
</CsScore>
</CsoundSynthesizer>
