<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-audiocut.csd: Audio Cutter
; Andrew Ikenberry. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Audio Cutter
; Andrew Ikenberry

          seed      0

          instr     1

kcut      init      1                   ; Cut, 0 to 1
ibps      =         0                   ; bps
isubDivide =         0                  ; sub Divide
iphraseBars =         0                 ; phrase Bars
inumRepeats =         0                 ; num Repeats
kdistort  init      0                   ; Distort, 0 to 1

ainL      diskin2   "fox.wav", 1, 0, 1  ; the live input
ainR      =         ainL

          if(kcut == 1) then
ainScale  =         0
acutScale =         1
          if(kdistort == 1) then
adistL    distort1  ainL, 1, .5, .1, 0
adistR    distort1  ainR, 1, .5, .1, 0

asigL, asigR bbcuts    adistL, adistR, 16, 64, 4, 3, 3, 1.3, .1, 0
          endif

          if(kdistort == 0) then
asigL, asigR bbcuts    ainL, ainR, 16, 64, 4, 3, 3, 1.3, .1, 0
          endif

          endif

          if(kcut ==0) then
ainScale  =         1
acutScale =         0
          endif
          outs      ((ainL*ainScale)+(asigL*acutScale))*.85, ((ainR*ainScale)+(asigR*acutScale))*.85

          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
