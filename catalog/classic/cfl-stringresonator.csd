<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-stringresonator.csd: String Resonator
; Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ; String Resonator
; ; by Colman O'Reilly
; ; www.csoundforlive.com

gkfrq1    init      550                 ; Resonance frequency 1, 0 to 1000
gkfrq2    init      53                  ; Resonance frequency 2, 0 to 250
gkfeed    init      0.75                ; Feedback gain, 0 to 0.9
          seed      0

          turnon    1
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
igainfix  =         .4
ainL      diskin2   "fox.wav", 1, 0, 1  ; the live input
ainR      =         ainL

ainL      butterlp  ainL, 10000
ainR      butterlp  ainR, 10000

kfrq1     tonek     gkfrq1, 5
kfrq2     tonek     gkfrq2, 5

kchanged  changed   gkfeed
          if kchanged == 1 then
          reinit    START
          endif
START:
aL        streson   ainL, max(kfrq1, 20), limit:i(i(gkfeed), -.9999, .9999)
aR        streson   ainR, max(kfrq1, 20), limit:i(i(gkfeed), -.9999, .9999)
aoutL     streson   aL*.5, max(kfrq2, 20), limit:i(i(gkfeed), -.9999, .9999)
aoutR     streson   aR*.5, max(kfrq2, 20), limit:i(i(gkfeed), -.9999, .9999)
          rireturn
; aL  clip aL, 1, .95
; aR  clip aR, 1, .95

; aoutL balance aL, ainL
; aoutR balance aR, ainR
aoutL     dcblock2  aoutL
aoutR     dcblock2  aoutR

          outs      (aoutL*igainfix)*3.2, (aoutR*igainfix)*3.2

          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
