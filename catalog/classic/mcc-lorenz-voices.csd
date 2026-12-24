<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-lorenz-voices.csd: Three Lorenz Attractors
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giPanel_Width =         1000
giPanel_Height =         550
giHalfSine ftgen     0, 0, 4096, -19, 0.5, 1, 0, 0

          instr     1

kRedBall  init      1
          if changed(kRedBall)==1 then
          if kRedBall==1 then
          chnset    "visible(1)", "IndicatorBallRed"
          event     "i", "Red", 0, -1
          else
          turnoff2  "Red", 0, 1
          chnset    "visible(0)", "IndicatorBallRed"
          endif
          endif
kGreenBall init      1
          if changed(kGreenBall)==1 then
          if kGreenBall==1 then
          chnset    "visible(1)", "IndicatorBallGreen"
          event     "i", "Green", 0, -1
          else
          turnoff2  "Green", 0, 1
          chnset    "visible(0)", "IndicatorBallGreen"
          endif
          endif
kBlueBall init      1
          if changed(kBlueBall)==1 then
          if kBlueBall==1 then
          chnset    "visible(1)", "IndicatorBallBlue"
          event     "i", "Blue", 0, -1
          else
          turnoff2  "Blue", 0, 1
          chnset    "visible(0)", "IndicatorBallBlue"
          endif
          endif

          endin

          instr     Red                                ; red / fof instrument
ksv       init      2
krv       init      40
kbv       init      0.663
kh        init      0.00002
krestart  init      0
krestart  trigger   krestart, 0.5, 0
kskip     init      0
          if changed(krestart,kskip)==1 then
          reinit    UPDATE
          endif
UPDATE:
ax, ay, az lorenz    ksv, krv, kbv, kh, (rnd(1)*2)-1, (rnd(1)*2)-1, rnd(1), i(kskip)
          rireturn
kx        downsamp  ax
ky        downsamp  ay
kz        downsamp  az
kx_scal   init      0.03
ky_scal   init      0.03
kz_scal   init      0.01
kx        *=        kx_scal
ky        *=        ky_scal
kz        *=        kz_scal
kx_norm   limit     kx + 0.5, 0, 1
ky_norm   limit     ky + 0.5, 0, 1
kz_norm   limit     kz, 0, 1
          if metro(32)==1 then
krel      release
Smsg      sprintfk  "visible(%d), pos(%d, %d), size(%d, %d)", 1-krel, (giPanel_Width*0.5) + (kx * giPanel_Width*0.6), \
                      (giPanel_Height*0.5)  + (ky * giPanel_Height*0.5), 1 + (kz^2)*200, 1 + (kz^2)*200
          chnset    Smsg, "IndicatorBallRed"
          endif
; sonify
kNumMin   =         4
kNumMax   =         72
knum      scale     kx_norm, kNumMax, kNumMin
knum      limit     knum, kNumMin, kNumMax
kpan      scale     kx_norm, 0, 1
kpan      limit     kpan, 0, 1
kCFmin    =         6
kCFmax    =         10
kcfoct    scale     1-ky_norm, kCFmax, kCFmin          ; invert
kcfoct    limit     kcfoct, kCFmin, kCFmax
kamp      scale     kz_norm, 1, 0
kamp      limit     kamp, 0, 1
aamp      interp    kamp
aenv      linsegr   1, 0.1, 0
kamp      tablei    kx_norm, giHalfSine, 1
kamp      pow       kamp, 0.5
gisine    ftgenonce 0, 0, 1024, 10, 1                  ; SINE WAVE
giexp     ftgenonce 0, 0, 1024, 19, .5, .5, 270, .5    ; EXPONENTIAL CURVE
; SOUND IS PRODUCED BY THE FOF OPCODE:
; ASIG  FOF  GKAMP  |      KFUND      |      KFORM    | GKOCT | GKBAND | GKRIS | GKDUR | GKDEC | IOLAPS | IFNA |  IFNB |  ITOTDUR
asig      fof       0.2*kamp, cpsmidinn(knum), cpsoct(kcfoct), 0, 100, 0.003, 0.1, 0.07, 500, gisine, giexp, 3600
asig      *=        aamp*aenv
aL, aR    pan2      asig, kpan
          outs      aL*4.2, aR*4.2
          endin

          instr     Green                              ; green / vco moogladder
ksv       init      2
krv       init      40
kbv       init      0.663
kh        init      0.00002
krestart  init      0
krestart  trigger   krestart, 0.5, 0
kskip     init      0
          if changed(krestart,kskip)==1 then
          reinit    UPDATE
          endif
UPDATE:
ax, ay, az lorenz    ksv, krv, kbv, kh, (rnd(1)*2)-1, (rnd(1)*2)-1, rnd(1), i(kskip)
          rireturn
kx        downsamp  ax
ky        downsamp  ay
kz        downsamp  az
kx_scal   init      0.03
ky_scal   init      0.03
kz_scal   init      0.01
kx        *=        kx_scal
ky        *=        ky_scal
kz        *=        kz_scal
kx_norm   limit     kx + 0.5, 0, 1
ky_norm   limit     ky + 0.5, 0, 1
kz_norm   limit     kz, 0, 1
          if metro(32)==1 then
krel      release
Smsg      sprintfk  "visible(%d), pos(%d, %d), size(%d, %d)", 1-krel, (giPanel_Width*0.5) + (kx * giPanel_Width*0.6), \
                      (giPanel_Height*0.5)  + (ky * giPanel_Height*0.5), 1 + (kz^2)*200, 1 + (kz^2)*200
          chnset    Smsg, "IndicatorBallGreen"
          endif
; sonify
kNumMin   =         24
kNumMax   =         96
knum      scale     kx_norm, kNumMax, kNumMin
knum      limit     knum, kNumMin, kNumMax
kpan      scale     kx_norm, 0, 1
kpan      limit     kpan, 0, 1
kCFmin    =         8
kCFmax    =         10
kcfoct    scale     1-ky_norm, kCFmax, kCFmin          ; invert
kcfoct    limit     kcfoct, kCFmin, kCFmax
kamp      scale     kz_norm, 1, 0
kamp      limit     kamp, 0, 1
aenv      linsegr   1, 0.1, 0
aamp      interp    kamp
kamp      tablei    kx_norm, giHalfSine, 1
kamp      pow       kamp, 0.5
asig      vco2      kamp*0.2, cpsmidinn(knum), 2, 0.5
asig      moogladder asig, cpsoct(kcfoct), 0.6
asig      *=        aamp*aenv
aL, aR    pan2      asig, kpan
          outs      aL*4.2, aR*4.2
          endin

giwfn     ftgen     1, 0, 131072, 10, 1                ; WAVEFORM USED BY THE HSBOSCIL OSCILLATOR
gioctfn   ftgen     0, 0, 4096, -19, 1, 0.5, 270, 0.5  ; A HANNING-TYPE WINDOW

          instr     Blue                               ; blue / hsbocil
ksv       init      2
krv       init      40
kbv       init      0.663
kh        init      0.00002
krestart  init      0
krestart  trigger   krestart, 0.5, 0
kskip     init      0
          if changed(krestart,kskip)==1 then
          reinit    UPDATE
          endif
UPDATE:
ax, ay, az lorenz    ksv, krv, kbv, kh, (rnd(1)*2)-1, (rnd(1)*2)-1, rnd(1), i(kskip)
          rireturn
kx        downsamp  ax
ky        downsamp  ay
kz        downsamp  az
kx_scal   init      0.03
ky_scal   init      0.03
kz_scal   init      0.01
kx        *=        kx_scal
ky        *=        ky_scal
kz        *=        kz_scal
kx_norm   limit     kx + 0.5, 0, 1
ky_norm   limit     ky + 0.5, 0, 1
kz_norm   limit     kz, 0, 1
          if metro(32)==1 then
krel      release
Smsg      sprintfk  "visible(%d), pos(%d, %d), size(%d, %d)", 1-krel, (giPanel_Width*0.5) + (kx * giPanel_Width*0.6), \
                      (giPanel_Height*0.5)  + (ky * giPanel_Height*0.5), 1 + (kz^2)*200, 1 + (kz^2)*200
          chnset    Smsg, "IndicatorBallBlue"
          endif
; sonify
kToneMin  =         -4
kToneMax  =         4
ktone     scale     kx_norm, kToneMax, kToneMin
kpan      scale     kx_norm, 0, 1
kpan      limit     kpan, 0, 1
kBriteMin =         -2
kBriteMax =         4
kbrite    scale     1-ky_norm, kBriteMax, kBriteMin    ; invert
kbrite    limit     kbrite, kBriteMin, kBriteMax
kamp      scale     kz_norm, 1, 0
kamp      limit     kamp, 0, 1
aenv      linsegr   1, 0.1, 0
aamp      interp    kamp
kamp      tablei    kx_norm, giHalfSine, 1
kamp      pow       kamp, 0.5
ibasfreq  =         100
ioctcnt   =         2
iphs      =         0
asig      hsboscil  kamp*0.2, ktone, kbrite, ibasfreq, giwfn, gioctfn, ioctcnt, iphs ; CREATE AN hsboscil TONE
asig      *=        aamp*aenv
aL, aR    pan2      asig, kpan
          outs      aL*4.2, aR*4.2
          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
