<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-bellbabo.csd: Bell BABO
; Brandon Bell. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; BellBABO
; Adapted by
; Brandon Bell
; 6/10/12

gkX       init      6                   ; k X
gkY       init      4                   ; k Y
gkZ       init      3                   ; k Z
gkwet     init      0.4                 ; k Wet
gkXsize   init      14                  ; k Xsize
gkYsize   init      11                  ; k Ysize
gkZsize   init      10                  ; k Zsize
gktype    init      0                   ; type
          seed      0

          instr     1999                ; the end
          event_i   "e", 0, 30
          endin

          instr     10

ktrig     metro     100
          if (ktrig == 1) then

          endif

kevent    init      1
          if (kevent == 1) then
kevent    =         7
          event     "i", 1, 0, 31536000
          endif

          endin

          instr     1

ainL      diskin2   "fox.wav", 1, 0, 1  ; the live input
ainR      =         ainL

kx        port      gkX, .01
ky        port      gkY, .01
kz        port      gkZ, .01
kxsize    port      gkXsize, .01
kysize    port      gkYsize, .01
kzsize    port      gkZsize, .01

kwet      port      gkwet, .01

; ktype port gktype, .01

          denorm    ainL, ainR

ains      =         ainL + ainR
; ains    =    ains + 0.000001 * 0.000001

; aoutL,aoutR  babo    ains*0.4, kx, ky, kz, i(kxsize), i(kysize), i(kzsize)
; aoutL,aoutR  babo    ains*0.4, kx, ky, kz, i(kxsize) + 14.39, i(kysize) + 11.86, i(kzsize) + 10

          if (gktype == 0) then
aoutL, aoutR babo      ains*0.4, kx, ky, kz, i(kxsize) + 3.5, i(kysize) + 3, i(kzsize) + 2.5

          elseif (gktype == 1) then
aoutL, aoutR babo      ains*0.4, kx, ky, kz, i(kxsize) + 7, i(kysize) + 6, i(kzsize) + 5

          elseif (gktype == 2) then
aoutL, aoutR babo      ains*0.4, kx, ky, kz, i(kxsize) + 10, i(kysize) + 9, i(kzsize) + 7.5

          elseif (gktype == 3) then
aoutL, aoutR babo      ains*0.4, kx, ky, kz, i(kxsize) + 14, i(kysize) + 12, i(kzsize) + 10

; aoutL,aoutR  babo    ains*0.4, kx, ky, kz, ixsize + 14.39, iysize + 11.86, izsize + 10
; aoutL,aoutR  babo    ains*0.4, kx, ky, kz, ixsize + 5, iysize + 5, izsize + 5
; aoutL,aoutR  babo    ains*0.4, kx, ky, kz, 14.39, 11.86, 10

          endif

aoutL     dcblock2  aoutL
aoutR     dcblock2  aoutR

aoutL2    ntrpol    ainL, aoutL, kwet
aoutR2    ntrpol    ainR, aoutR, kwet
          outs      aoutL2, aoutR2

          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
i 10   0 40
</CsScore>
</CsoundSynthesizer>
