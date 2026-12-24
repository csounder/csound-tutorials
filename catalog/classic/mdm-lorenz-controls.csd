<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-lorenz-controls.csd: Toot 3 for MIDI: Lorenz with Many Knobs
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

gisin     ftgen     8, 0, 8192, 10, 1

; ctrlinit  1, 10,64,   11, 40,   12, 50,  13, 60

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

          instr     1

icps      =         cpsmidinn(p4)
iamp      =         .201*p5/127

kmod      init      0.377953  ; controller 10, 0 to 24

ksv       init      0.1       ; controller 11, .1 to 10
krv       init      2         ; controller 12, 2 to 28
kbv       init      0.1       ; controller 13, .1 to 2.667
ax, ay, az lorenz    ksv, krv, kbv, .01, .6, .6, .6, 1
kx        downsamp  ax
ky        downsamp  ay
kz        downsamp  az
imatk     =         0.0796614 ; controller 14, .001 to 1
imdec     =         0.158323  ; controller 15, .001 to 1
imsus     =         0.165354  ; controller 16, 0 to 1
imrel     =         2.09606   ; controller 17, .1 to 4
kenv      madsr     imatk, imdec, imsus, imrel
afm       foscil    kenv*iamp, icps+kx, 1, 1, kmod*ky, 8
          outall    afm

          endin

          instr     2

icps      =         cpsmidinn(p4)
iamp      =         .302
ikcps     =         16.7323   ; controller 10, 1 to 1000
imeth     =         1         ; controller 11, 1 to 6
iarg1     =         0         ; controller 12, 0 to 1
a1        pluck     iamp, icps*.5, ikcps, 0, imeth, iarg1
          outall    a1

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
