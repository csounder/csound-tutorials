<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2504.csd: Deep Space Growl
; Hans Mikelson. From The Csound Book, CD-ROM chapter 25. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          zakinit   50, 50                      ; CHANNELS THAT CONNECT THE INSTRUMENTS

          instr     5                 ; DEEP SPACE GROWL
idur      =         p3                ; DURATION
iamp      =         p4                ; AMPLITUDE
ifqc      =         cpspch(p5)        ; CONVERT PITCH TO FREQUENCY
iwamp     =         p6                ; AMPLITUDE OF THE W DIMENSION
ioutch1   =         p7                ; OUTPUT AUDIO CHANNEL 1
ioutch2   =         p8                ; OUTPUT AUDIO CHANNEL 2
ioutch3   =         p9                ; OUTPUT AUDIO CHANNEL 3
ioutch4   =         p10               ; OUTPUT AUDIO CHANNEL 4
kdclick   linseg    0, .02, iamp, idur-.04, iamp, .02, 0 ; DE-CLICK ENVELOPE
krminor   oscil     5, .2, 1          ; MODULATE THE MINOR RADIUS
krminor   =         krminor+6         ; MAKE IT POSITIVE
krmajor   =         krminor+1         ; MAJOR RADIUS IS 1 BIGGER THAN MINOR
asin1     oscil     krminor, ifqc, 1  ; MINOR CIRCLE Y COORDINATE
acos1     oscil     krminor, ifqc, 1, .25 ; MINOR CIRCLE X COORDINATE
asin2     oscil     krmajor, ifqc/4, 1 ; MAJOR CIRCLE Y COORDINATE
acos2     oscil     krmajor, ifqc/4, 1, .25 ; MAJOR CIRCLE X COORDINATE
ax        =         asin1+acos2       ; THIS ORBIT IS A SPIRAL ON
ay        =         acos1             ; THE SURFACE OF A TORUS WHOSE
az        =         asin2             ; RADIUS IS BEING MODULATED.
aw1       =         sin(sqrt(ax*ax+ay*ay+az*az)) ; COMPUTE THE SURFACE A BUMPY 4 DIMENSIONAL SURFACE
aw        =         aw1*aw1-.5        ; REMOVE SOME DC OFFSET
          zawm      ax*kdclick, ioutch1 ; OUTPUT TO THE ZAK AUDIO CHANNELS
          zawm      ay*kdclick, ioutch2
          zawm      az*kdclick, ioutch3
          zawm      aw*kdclick*iwamp, ioutch4
          endin

          instr     51                ; ROTATION OF A PLANE IN FOUR DIMENSIONS
ifqc      =         p4                ; FREQUENCY
iphase    =         p5                ; PHASE OFFSET
iplane    =         p6                ; PLANE NUMBER
inax      =         p7                ; INPUT FOR X COORDINATE
iny       =         p8                ; INPUT FOR Y COORDINATE
inaz      =         p9                ; INPUT FOR Z COORDINATE
inw       =         p10               ; INPUT FOR W COORDINATE
ioutx     =         p11               ; OUTPUT FOR X COORDINATE
iouty     =         p12               ; OUTPUT FOR Y COORDINATE
ioutz     =         p13               ; OUTPUT FOR Z COORDINATE
ioutw     =         p14               ; OUTPUT FOR W COORDINATE
kcost     oscil     1, ifqc, 1, .25+iphase ; COSINE
ksint     oscil     1, ifqc, 1, iphase ; SINE
ax        zar       inax              ; READ IN AUDIO CHANNELS X, Y, Z AND W
ay        zar       iny
az        zar       inaz
aw        zar       inw
; ROTATION IN X-Y PLANE
          if        iplane!=1 goto next1
axr       =         ax*kcost + ay*ksint
ayr       =         -ax*ksint + ay*kcost
azr       =         az
awr       =         aw
          goto      nextend
; ROTATION IN X-Z PLANE
next1:
          if        iplane!=2 goto next2
axr       =         ax*kcost + az*ksint
ayr       =         ay
azr       =         -ax*ksint + az*kcost
awr       =         aw
          goto      nextend
; ROTATION IN Y-Z PLANE
next2:
          if        iplane!=3 goto next3
axr       =         ax
ayr       =         ay*kcost + az*ksint
azr       =         -ay*ksint + az*kcost
awr       =         aw
          goto      nextend
; ROTATION IN X-W PLANE
next3:
          if        iplane!=4 goto next4
axr       =         ax*kcost + aw*ksint
ayr       =         ay
azr       =         az
awr       =         -ax*ksint + aw*kcost
          goto      nextend
; ROTATION IN Y-W PLANE
next4:
          if        iplane!=5 goto next5
axr       =         ax
ayr       =         ay*kcost + aw*ksint
azr       =         az
awr       =         -ay*ksint + aw*kcost
          goto      nextend
; ROTATION IN Z-W PLANE
next5:
          if        iplane!=6 goto nextend
axr       =         ax
ayr       =         ay
azr       =         az*kcost + aw*ksint
awr       =         -az*ksint + aw*kcost
nextend:
          zaw       axr, ioutx        ; OUTPUT AUDIO X, Y, Z AND W
          zaw       ayr, iouty
          zaw       azr, ioutz
          zaw       awr, ioutw
          endin

          instr     95                ; MIXER
idur      =         p3                ; DURATION
iamp      =         p4                ; AMPLITUDE
ifadtab   =         p5                ; FADER TABLE
iinch     =         p6                ; INPUT CHANNEL
ipantab   =         p7                ; PANNER TABLE
ain1      zar       iinch             ; READ AUDIO INPUT CHANNEL
kamp      oscili    iamp, 1/idur, ifadtab ; FADER
kpan      oscili    1, 1/idur, ipantab ; PANNER
kpanl     =         sqrt(kpan)        ; PAN LEFT
kpanr     =         sqrt(1-kpan)      ; PAN RIGHT
          outch     1, ain1*kamp*kpanl, 2, ain1*kamp*kpanr   ; OUTPUT STEREO WITH FADER AND PANNER
          endin

          instr     99                ; CLEAR THE ZAK CHANNELS
          zacl      0, 50             ; CLEAR AUDIO CHANNELS 0 TO 50
          zkcl      0, 50             ; CLEAR CONTROL CHANNELS 0 TO 50
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1             ; SINE
f2   0  1024  -7 0 512 1 512 0 ; FADE IN AND OUT, OR PAN RIGHT, LEFT, RIGHT
f80  0  1024  -7 1 1024 1      ; CONSTANT 1
f81  0  1024  -7 0 1024 0      ; CONSTANT 0

; ins  strt  dur  amp      pch   wamp  outx  outy  outz  outw
i 5    0     24   0.03815  8.00  10    1     2     3     4
; ins  strt  dur  freq  phase  plane  inx  iny  inz  inw  outx  outy  outz  outw
i 51   0     24   0.08  0      1      1    2    3    4    5     6     7     8
i 51   0     24   0.15  0      6      5    6    7    8    9     10    11    12
i 51   0     24   0.05  0      5      9    10   11   12   13    14    15    16
; ins  strt  dur  amp  fade  in  pan
i 95   0     24   1    2     14  80
i 95   0     24   1    2     16  81
; ins  strt  dur
i 99   0     24
</CsScore>
</CsoundSynthesizer>
