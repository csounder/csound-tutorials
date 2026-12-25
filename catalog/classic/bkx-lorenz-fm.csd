<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-lorenz-fm.csd: FM Shaken by the Lorenz Attractor
; Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisin     ftgen     8, 0, 8192, 10, 1

; turn default MIDI routing off

; route note events on channel 1 to instr 1

; Define MIDI controllers

          instr     1       ; Lorenz FM - dr.B.
icps      =         cpsmidinn(p4)
iamp      =         1*p5/127

kvol      init      0.5     ; controller 21, 0 to 1
kmod      init      12      ; controller 22, 0 to 24
ktrns     init      10.05   ; controller 28, .1 to 20

ksv       init      4.05    ; controller 23, .1 to 8
krv       init      6       ; controller 24, 2 to 10
kbv       init      0.8835  ; controller 25, .1 to 1.667

ax, ay, az lorenz    ksv, krv, kbv, .01, .6, .6, .6, 1
kx        downsamp  ax
ky        downsamp  ay
kz        downsamp  az

imatk     =         7.0005  ; controller 26, .001 to 14
imrel     =         2.05    ; controller 27, .1 to 4

kenv      madsr     imatk, .2, .7, imrel
afm       foscil    kenv*iamp*kvol, ktrns*icps+kx, 1, 1+kz, kmod*ky, gisin
          outs      afm, afm
          endin
</CsInstruments>
<CsScore>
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
