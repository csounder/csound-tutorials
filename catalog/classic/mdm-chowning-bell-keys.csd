<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-chowning-bell-keys.csd: Changing Spectra
; John Chowning. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

; chowning.o
; THIS INSTRUMENT IMPLEMENTS SIMPLE FREQUENCY MODULATION TO PRODUCE
; TIME-VARYING SPECTRA.
; THE SPECIFIC VALUES AND INSTRUMENT DESIGN COME FROM JOHN M. CHOWNING'S ARTICLE
; "THE SYNTHESIS OF COMPLEX AUDIO SPECTRA BY MEANS OF FREQUENCY MODULATION"

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

          instr     1

knote     =         cpsmidinn(p4)
iveloc    =         1*p5/127
kgate     linenr    iveloc, 0, 2, .01

; p4  = AMPLITUDE OF OUTPUT WAVE
; p5  = CARRIER FREQUENCY SPECIFIED IN HZ
; p6  = MODULATING FREQUENCY SPECIFIED IN HZ
; p7  = MODULATION INDEX 1
; p8  = MODULATION INDEX 2
; p9  = CARRIER ENVELOPE FUNCTION
; p10 = MODULATOR ENVELOPE FUNCTION

k1        randi     10, 2                   ; 5,100 =BUZZY
k2        linseg    1, 5, 10
i1        =         1/5                     ; ONE CYCLE PER DURATION OF NOTE
i2        =         1 * 440                 ; CALCULATES DEVIATION FOR INDEX 1
i3        =         (10-1) * (440*.5)+11    ; CALCULATES DEVIATION FOR INDEX 2

ampcar    oscil     100, i1, 1              ; AMPLITUDE ENVELOPE FOR THE CARRIER
ampmod    oscil     i3+k2, i1, 7            ; AMPLITUDE ENVELOPE FOR THE MODULATOR

amod      oscili    ampmod+i2+k1, knote, 1  ; MODULATING OSCILLATOR ALSO K1+P6
k3        linseg    440, 5, 440*.9
asig      oscili    ampcar, k3+amod, 1      ; CARRIER OSCILLATOR
k1        linseg    100, 5*.9, 100, 5*.1, 100*.1
ares      reson     asig, 440, 440*3, 1
          outs      (ares *k1)*kgate, (ares*k1)*kgate
ga1       =         (ares*k1)*kgate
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

f 8 0 1024 9 1 1 180

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 .00305
i 1 0.6 0.66 55 .00244
i 1 1.2 0.66 60 .00275
i 1 1.8 0.66 63 .00259
i 1 2.4 0.66 67 .0029
i 1 3   0.66 72 .00336
i 1 3.6 0.66 70 .00275
i 1 4.2 1.32 67 .00244
i 1 5.4 3    48 .00259
i 1 5.4 3    60 .00259
i 1 5.4 3    63 .00259
i 1 5.4 3    67 .00259
e
</CsScore>
</CsoundSynthesizer>
