<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-bellspat3d.csd: Bell 3D Spat
; Brandon Bell. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Bell3dSpat
; Adapted by
; Brandon Bell
; 2/29/12

; Thanks to Istvan Varga for the spat3d example text in the Csound Manual
gkX       init      180                                   ; k X
gkY       init      1                                     ; k Y
gkZ       init      1                                     ; k Z
gkwet     init      1                                     ; k Wet
          seed      0

idep      =         3                                     ; early reflection depth
itmp      ftgen     1, 0, 64, -2, idep, 48, -1, .01, .25, 123, 1, 21.982, .05, .87, 4000, .6, .7, 2, 1, 1.753, .05, \
                      .87, 3500, .5, .7, 2, 1, 15.22, .05, .87, 5000, .8, .7, 2, 1, 9.317, .05, .87, 5000, .8, .7, 2, \
                      1, 17.545, .05, .87, 5000, .8, .7, 2, 1, 12.156, .05, .87, 5000, .8, .7, 2
          instr     1999                                  ; the end
          event_i   "e", 0, 30
          endin

          instr     10

kevent    init      1
          if (kevent == 1) then
kevent    =         7
          event     "i", 1, 0, 31536000
          endif

          endin

          instr     1

ainL      diskin2   "fox.wav", 1, 0, 1                    ; the live input
ainR      =         ainL

kXv       tonek     gkX, 360
kYv       tonek     gkY, 180
kZv       tonek     gkZ, 180

kwet      port      gkwet, .01

kXa       =         kXv
kYa       =         kYv
kZa       =         kZv

          denorm    ainL, ainR

ains      =         ainL + ainR

; kazim     line   0, 10, 360            ; move sound source around
; kdist     line   1, 10, 4               ; distance

kX        =         sin(kXa * 3.14159 * 0.0055556) * kYa  ; convert polar coordinates
kY        =         cos(kXa * 3.14159 * 0.0055556) * kYa
kZ        =         kZa

ains      =         ains + 0.000001 * 0.000001            ; avoid underflows

imode     =         1                                     ; change this to 3 for 8 spk in a cube,
; or 1 for simple stereo

aW, aX, aY, aZ spat3d    ains*0.7, kX, kY, kZ, 1.0, 1, imode, 2, 2 ; spat3d opcode

aW        =         aW * 1.4142

; stereo
aoutL     =         aW + aY                               ; left
aoutR     =         aW - aY                               ; right

; quad (square)
; aFL     =  aW + aX + aY                ; front left
; aFR     =  aW + aX - aY                ; front right
; aRL     =  aW - aX + aY                ; rear left
; aRR     =  aW - aX - aY                ; rear right

; eight channels (cube)
; aUFL   =  aW + aX + aY + aZ           ; upper front left
; aUFR   =  aW + aX - aY + aZ           ; upper front right
; aURL   =  aW - aX + aY + aZ           ; upper rear left
; aURR   =  aW - aX - aY + aZ           ; upper rear right
; aLFL   =  aW + aX + aY - aZ           ; lower front left
; aLFR   =  aW + aX - aY - aZ           ; lower front right
; aLRL   =  aW - aX + aY - aZ           ; lower rear left
; aLRR   =  aW - aX - aY - aZ           ; lower rear right

aoutL     dcblock2  aoutL
aoutR     dcblock2  aoutR

aoutL2    ntrpol    ainL, aoutL, kwet
aoutR2    ntrpol    ainR, aoutR, kwet
          outs      aoutL2*.62, aoutR2*.62

          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
i 10   0 40
</CsScore>
</CsoundSynthesizer>
