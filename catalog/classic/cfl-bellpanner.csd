<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-bellpanner.csd: Bell Panner
; Brandon Bell. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; BellPanner
; Adapted by
; Brandon Bell
; 6/26/12

gktype    init      0                   ; type
gkpan     init      0.5                 ; k Pan
          seed      0
          instr     1999                ; the end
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

ainL      diskin2   "fox.wav", 1, 0, 1  ; the live input
ainR      =         ainL
ains      =         ainL + ainR

; kType port gkType, .01
; kPos  port gkPos, .01

kpan      port      gkpan, .01
; kpan = .5

; SQUARE ROOT PANNING

kpanl1    =         sqrt(kpan)
kpanr1    =         sqrt(1-kpan)

; SINE PANNING

kangle    =         kpan * 3.14159265359 * .5
kpanl2    =         sin(kangle)
kpanr2    =         cos(kangle)

; GOGINS

kangle2   =         (kpan-.5) * 3.14159265359
kpanl3    =         sqrt(2.0) / 2.0 * (cos(kangle2) + sin(kangle2))
kpanr3    =         sqrt(2.0) / 2.0 * (cos(kangle2) - sin(kangle2))

          if (gktype == 0) then

aoutR     =         ains*kpanl1
aoutL     =         ains*kpanr1

          elseif (gktype == 1) then

aoutR     =         ains*kpanl2
aoutL     =         ains*kpanr2

          elseif (gktype == 2) then

aoutR     =         ains*kpanl3
aoutL     =         ains*kpanr3

          endif

aoutL     dcblock2  aoutL
aoutR     dcblock2  aoutR
          outs      aoutL*.61, aoutR*.61

          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
i 10   0 40
</CsScore>
</CsoundSynthesizer>
