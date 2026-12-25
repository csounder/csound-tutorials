<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-baboverb.csd: BABO Verb
; Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;  Ball Within The Box Reverb
; ; by Colman O'Reilly
; ; www.csoundforlive.com

gkx       init      6                   ; X1, 1 to 60
gky       init      4                   ; Y1, 1 to 60
gkz       init      3                   ; Z1, 1 to 100
gkxsize   init      14.39               ; X2, 1 to 100
gkysize   init      11.86               ; Y2, 1 to 100
gkzsize   init      10                  ; Z2, 1 to 100
          seed      0

          turnon    1
          instr     1999                ; the end
          event_i   "e", 0, 30
          endin

          instr     1

kevent    init      1
          if (kevent == 1) then
kevent    =         7
          event     "i", 2, .3, 31536000
          endif
          endin

          instr     2
ainL      diskin2   "fox.wav", 1, 0, 1  ; the live input
ainR      =         ainL
ainput    =         (ainL + ainR)*.5

          denorm    ainput

kSwitch   changed   gkxsize, gkysize, gkzsize, gkx, gky, gkz
          if kSwitch=1 then
          reinit    START
          endif

START:
aoutL, aoutR babo      ainput*0.9, gkx, gky, gkz, max:i(i(gkxsize), .1), max:i(i(gkysize), .1), max:i(i(gkzsize), .1)
          rireturn

aoutL     dcblock2  aoutL
aoutR     dcblock2  aoutR

          outs      aoutL, aoutR

          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
