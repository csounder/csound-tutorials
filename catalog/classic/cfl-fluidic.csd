<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-fluidic.csd: FLUIDic
; Matthew Hines, Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ; PVS Smooth
; ; by Matthew Hines and Colman O'Reilly
; ; www.csoundforlive.com
; ; www.matthewhines.com

gkampcoarseL init      0                ; Amplitude smooth coarse left, 0 to 0.9
gkfrqcoarseL init      0                ; Frequency smooth coarse left, 0 to 0.9
gkampfineL init      0.01               ; Amplitude smooth fine left, 0 to 0.1
gkfrqfineL init      0.01               ; Frequency smooth fine left, 0 to 0.1
gkampcoarseR init      0                ; Amplitude smooth coarse right, 0 to 0.9
gkfrqcoarseR init      0                ; Frequency smooth coarse right, 0 to 0.9
gkampfineR init      0.01               ; Amplitude smooth fine right, 0 to 0.1
gkfrqfineR init      0.01               ; Frequency smooth fine right, 0 to 0.1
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
ainL      diskin2   "fox.wav", 1, 0, 1  ; the live input
ainR      =         ainL

kampL     =         gkampcoarseL + gkampfineL
kampR     =         gkampcoarseR + gkampfineR
kfrqL     =         gkfrqcoarseL + gkfrqfineL
kfrqR     =         gkfrqcoarseR + gkfrqfineR

fsig1     pvsanal   ainL, 1024, 256, 2048, 0
fsig2     pvsanal   ainR, 1024, 256, 2048, 0
fsig3     pvsmooth  fsig1, kampL, kfrqL
fsig4     pvsmooth  fsig2, kampR, kfrqR
aoutL     pvsynth   fsig3
aoutR     pvsynth   fsig4

          outs      aoutL*3.4, aoutR*3.4

          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
f 1 0 16384 10 1
i 1 0 40
</CsScore>
</CsoundSynthesizer>
