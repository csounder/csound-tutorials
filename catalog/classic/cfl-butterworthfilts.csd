<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-butterworthfilts.csd: Butterworth Filters
; Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;  Butterworth Filts
; ; by Colman O'Reilly
; ; www.csoundforlive.com

gktype    init      2                   ; Type, 0 to 3
gkfreq    init      200                 ; Frequency box 2, 20 to 18000
gkband    init      1026                ; Bandwidth, 5 to 2000
gkgain    init      1                   ; Make up gain, 0.001 to 4
          seed      0
          instr     1999                ; the end
          event_i   "e", 0, 30
          endin

          instr     1

kevent    init      1
          if (kevent == 1) then
kevent    =         7
          event     "i", 2, 0, 31536000
          endif
          endin

          instr     2
kfreq     tonek     gkfreq, 10
kband     tonek     gkband, 10
kgain     tonek     gkgain, 10

ainL      diskin2   "fox.wav", 1, 0, 1  ; the live input
ainR      =         ainL

kChanged  changed   gktype
          if kChanged == 1 then
          reinit    TYPE
          endif
TYPE:

          if gktype == 0 then
aoutL     butterlp  ainL, kfreq
aoutR     butterlp  ainR, kfreq
          elseif gktype == 1 then
aoutL     butterhp  ainL, kfreq
aoutR     butterhp  ainR, kfreq
          elseif gktype == 2 then
aoutL     butterbp  ainL, kfreq, kband
aoutR     butterbp  ainR, kfreq, kband
          elseif gktype == 3 then
aoutL     butterbr  ainL, kfreq, kband
aoutR     butterbr  ainR, kfreq, kband
          endif
          rireturn

aoutL     balance   aoutL, ainL
aoutR     balance   aoutR, ainR

          outs      (aoutL*kgain)*.89, (aoutR*kgain)*.89

          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
f 1 0 16384 10 1
i 1 0 40
</CsScore>
</CsoundSynthesizer>
