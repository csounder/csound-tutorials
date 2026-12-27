<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bel-lorenz-pad.csd: Lorenz Pad
; Richard Boulanger. From The Csound Catalog: Dr.B's Bela Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giSine    ftgen     8, 0, 8192, 10, 1
          instr     1    ; Lorenz FM
kmod      init      3    ; Index, 0 to 24
ksv       init      4    ; Sigma: the Prandtl number, 0.1 to 8
krv       init      5.2  ; Rho: the Rayleigh number, 2 to 10
kbv       init      .8   ; Beta: length to width of the box, 0.1 to 1.667
kAtk      init      .05  ; Attack in seconds, 0.001 to 14
kDec      init      .4   ; Decay in seconds, 0.001 to 1
kSus      init      .8   ; Sustain, 0 to 1
kRel      init      1.5  ; Release in seconds, 0.1 to 4
icps      =         cpsmidinn(p4)
iamp      =         p5/127*.24
ax, ay, az lorenz    ksv, krv, kbv, .01, .6, .6, .6, 1
kx        downsamp  ax
ky        downsamp  ay
kz        downsamp  az
kenv      madsr     i(kAtk), i(kDec), i(kSus), i(kRel)
afm       foscil    kenv*iamp, icps+kx, 1, 1+kz*.02, kmod*ky*.3, giSine
          outs      afm, afm
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0 1.2 48 100
i 1 1 1.2 55 80
i 1 2 1.2 60 90
i 1 3 1.2 63 85
i 1 4 1.2 67 95
i 1 5 1.2 72 110
i 1 6 1.2 70 90
i 1 7 1.2 67 80
i 1 8 4   48 80
i 1 8 4   60 80
i 1 8 4   63 80
i 1 8 4   67 80
e
</CsScore>
</CsoundSynthesizer>
