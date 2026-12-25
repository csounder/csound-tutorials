<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-algosplice.csd: AlgoSplice
; Rory Walsh, Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;  Splice Stutter
; ; by Rory Walsh
; ;  Adapted from his UDO "TrackerSplice"
; ; Adapted for CsoundForLive by Colman O'Reilly
; ; www.csoundforlive.com

gksegLength init      0.12              ; Splice Length, 0.001 to 1.001
gkmode    init      1                   ; Play Mode, 0 to 2
          seed      0

          turnon    10

          opcode    trackerSplice, a, akk
asig, kseglength, kmode xin

          setksmps  1
kindx     init      0
ksamp     init      1
aout      init      0

itbl      ftgentmp  0, 0, -(max(65536, 2^ceil(log(sr*1.25)/log(2)))), -2, 0
kseglength =         kseglength*sr
andx      phasor    sr/ftlen(itbl)
          tabw      asig, andx*ftlen(itbl), itbl
andx1     delay     andx, 1

apos      samphold  andx1*ftlen(itbl), ksamp

          if(kmode>=1 && kmode <2) then
kpos      downsamp  apos
kindx     =         (kindx>kseglength ? 0 : kindx+1)
          if(kindx+kpos> ftlen(itbl)) then
kindx     =         -kseglength
          endif
aout      table     apos+kindx, itbl, 0, 1
ksamp     =         0

          elseif(kmode>=2 && kmode<3) then
kpos      downsamp  apos
kindx     =         ((kindx+kpos)<=0 ? ftlen(itbl)-kpos : kindx-1)
aout      table     apos+kindx, itbl, 0, 1
ksamp     =         0

          else
ksamp     =         1
aout      =         asig
          endif
          xout      aout
          endop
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

asigL     diskin2   "fox.wav", 1, 0, 1  ; the live input
asigR     =         asigL
aoutL     trackerSplice asigL, gksegLength, int(gkmode)
aoutR     trackerSplice asigR, gksegLength, int(gkmode)

          outs      aoutL*.85, aoutR*.85

          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
