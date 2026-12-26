<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-bverb.csd: BVerb
; Richard Boulanger, Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;  BVerb
; ; by Richard Boulanger
; ;  an adaptation of the instrument "Swirl" from
; ;  "Trapped in Convert"
; ; Adapted for CsoundForLive by Colman O'Reilly
; ; www.csoundforlive.com

gkpan     init      5                   ; Wet L, 0 to 20
gkrvt     init      0.9                 ; Reverb time, 0.001 to 1
gkmix     init      0.5                 ; Incoming mix, 0 to 1
gkfco     init      12000               ; H fdamp, 1000 to 18000
          seed      0

          turnon    10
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
asig      =         (ainL + ainR)*.5

k1        oscil     .5, gkpan, 1
k2        =         .5 + k1
k3        =         1 - k2
asig, asig1 reverbsc  asig, asig, gkrvt, gkfco

aoutL     =         (ainL * (1-gkmix)) + (asig * k2 *gkmix)
aoutR     =         (((asig * k3) * (-1))*gkmix)+(ainR * (1-gkmix))

aoutL     dcblock2  aoutL
aoutR     dcblock2  aoutR

          outs      aoutL, aoutR

          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
f 1 0 16384 10 1
</CsScore>
</CsoundSynthesizer>
