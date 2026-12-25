<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-lorenz-fm-journal.csd: Lorenz FM for the Raspberry Pi
; Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisin     ftgen     8, 0, 512, 10, 1
garvbL    init      0
garvbR    init      0

          maxalloc  1, 6
          instr     1         ; Lorenz FM

icps      =         cpsmidinn(p4)
iamp      =         1*p5/127

ihtim     =         .01       ; port time

kvol      init      0.251969  ; controller 7, 0 to .5
kpvol     port      kvol, ihtim

ksv       init      3.33465   ; controller 11, .1 to 8
kpsv      port      ksv, ihtim

kmod      init      5.66929   ; controller 12, 0 to 24
kpmod     port      kmod, ihtim

kbv       init      0.235724  ; controller 13, .1 to 1.667
kpbv      port      kbv, ihtim

krv       init      4.96063   ; controller 14, 2 to 10
kprv      port      krv, ihtim

ax, ay, az lorenz    kpsv, kprv, kpbv, .01, .6, .6, .6, 1
kx        downsamp  ax
ky        downsamp  ay
kz        downsamp  az

imatk     =         0.001     ; controller 15, .001 to 4
imdec     =         0.504433  ; controller 16, .001 to 1
imsus     =         0.503937  ; controller 17, 0 to 1

kenv      madsr     imatk, imdec, imsus, .01
afm       foscil    kenv*iamp, icps+kx, 1, 1+kz, kpmod*ky, gisin
          outall    afm * kpvol
garvbL    =         garvbL + (afm * .5)
garvbR    =         garvbR + (afm * .5)

          endin

          instr     999       ; reverb
; vibrato amount
krev      init      0.251969  ; controller 18, 0 to .5
aL, aR    reverbsc  garvbL, garvbR, .8 + .15*krev, 15000
          outs      aL * krev, aR * krev
garvbL    =         0
garvbR    =         0
          endin
</CsInstruments>
<CsScore>
i 999 0 14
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
</CsScore>
</CsoundSynthesizer>
