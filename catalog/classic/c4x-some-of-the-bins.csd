<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; c4x-some-of-the-bins.csd: Every Third Bin
; Colman O'Reilly and Iain McCurdy. From The Csound Catalog: Csound for Live: More Devices. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

gifftsize =         1024

ginoosc   init      256

ktrig     metro     100
          if (ktrig == 1) then
gknoosc   init      80                  ; Oscillators, 1 to 256
gkfmod    init      1                   ; Pitch, 0.25 to 4
gkbinoffset init      4                 ; First bin, 0 to 100
gkbinincr init      3                   ; Every n-th bin, 1 to 16
          endif

kchanged1 changed   gknoosc, gkbinoffset, gkbinincr
          if kchanged1 == 1 then
          reinit    LIMIT
          endif
LIMIT:
ginoosc   limit     i(gknoosc), 0, (((gifftsize*0.5)+1)-i(gkbinoffset))/i(gkbinincr)
          rireturn

          endin

          instr     2
kbinoffset init      1
kbinincr  init      1
kfmod     init      1
kginoosc  init      1
gainL     diskin2   "fox.wav", 1, 0, 1  ; the live input
gainR     =         gainL
iampfix   =         1
knoosc    =         int(gknoosc)
kfmod     tonek     gkfmod, 20
kbinoffset =         int(gkbinoffset)
kbinincr  =         int (gkbinincr)

fsigL     pvsanal   gainL, gifftsize, gifftsize/4, gifftsize, 1
fsigR     pvsanal   gainR, gifftsize, gifftsize/4, gifftsize, 1

aoutL     pvsadsyn  fsigL, ginoosc, kfmod, i(kbinoffset), i(kbinincr)
aoutR     pvsadsyn  fsigR, ginoosc, kfmod, i(kbinoffset), i(kbinincr)

aoutL     balance   aoutL, gainL
aoutR     balance   aoutR, gainR

aoutL     clip      aoutL, 0, .99
aoutR     clip      aoutR, 0, .99

          outs      aoutL*iampfix, aoutR*iampfix
          endin
</CsInstruments>
<CsScore>
i 1 0   12
i 2 .01 11.99
e
</CsScore>
</CsoundSynthesizer>
