<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-lorenz-fm.csd: Lorenz FM
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisin     ftgen     8, 0, 8192, 10, 1

          instr     1         ; Lorenz FM - dr.B.
icps      =         cpsmidinn(p4)
iamp      =         .269*p5/127

kmod      init      2.07874   ; controller 73, 0 to 24

ksv       init      3.33465   ; controller 72, .1 to 8
krv       init      4.96063   ; controller 74, 2 to 10
kbv       init      0.679913  ; controller 74, .1 to 1.667

ax, ay, az lorenz    ksv, krv, kbv, .01, .6, .6, .6, 1
kx        downsamp  ax
ky        downsamp  ay
kz        downsamp  az

imatk     =         0.001     ; controller 5, .001 to 14
imdec     =         0.433638  ; controller 84, .001 to 1
imsus     =         0.818898  ; controller 93, 0 to 1
imrel     =         1.91181   ; controller 10, .1 to 4

kenv      madsr     imatk, imdec, imsus, imrel
afm       foscil    kenv*iamp, icps+kx, 1, 1+kz, kmod*ky, gisin
          outall    afm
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
