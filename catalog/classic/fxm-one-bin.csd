<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-one-bin.csd: Listen to One Bin
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

; Initialize the global variables.

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

          instr     1

ifftsize  =         1024
iwtype    =         1                   ; cleaner with hanning window

a1        soundin   "fox.wav"           ; select a soundifle
a1        diskin2   "fox.wav", 1, 0, 1  ; the live input

fsig      pvsanal   a1, ifftsize, ifftsize/4, ifftsize, iwtype
kamp, kfr pvsbin    fsig, 10
adm       oscil     kamp, kfr, 1
          outall    adm

          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1  ; GEN10

i 1 0 30
e
</CsScore>
</CsoundSynthesizer>
