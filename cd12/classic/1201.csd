<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1201.csd: Four Halvings of a Heart Rhythm
; Mark Ballora, Bruce Pennycook, Leon Glass. From The Csound Book, CD-ROM chapter 12. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     100               ; READS THE HEART BEATS AND PLAYS THEM
icomp     =         p4                ; HOW MANY TIMES FASTER THAN THE HEART
iang      =         p5                ; WHERE THIS STREAM IS, IN RADIANS
iend      =         p6                ; STOP AFTER THIS MANY SECONDS
ibeat     =         0
istart    =         0
loop:
ihrv      table     ibeat, 10         ; SECONDS UNTIL THE NEXT BEAT
          event_i   "i", 1, istart, ihrv/icomp, ihrv, iang
istart    =         istart+ihrv/icomp ; THE BEATS ARE CUMULATIVE
ibeat     =         ibeat+1
          if        istart < iend && ibeat < 3552 igoto loop
          endin

          instr     1
idur      =         p3
ihrv      =         p4
ipitch    =         1/ihrv*440        ; A FASTER HEART IS A HIGHER PITCH
ivol      =         ampdb(ihrv)*.09
kone      =         ihrv*p5           ; THE ANGLE FOLLOWS THE HEART, TOO
ktwo      =         0
; FOUR RANGES OF THE DATA, FOUR WAVEFORMS
iwave     =         ihrv < .8 ? 2 : (ihrv < .95 ? 3 : (ihrv < 1.1 ? 1 : 4))
kenv      linen     ivol, idur*.01, idur, idur*.15
a5        oscili    kenv, ipitch, iwave
; AMBISONIC ENCODING
ax        =         a5*cos(kone)*cos(ktwo)
ay        =         a5*sin(kone)*cos(ktwo)
az        =         a5*sin(ktwo)      ; ZERO: THERE IS NO HEIGHT
aw        =         a5*.707
; DECODING FOR FOUR LOUDSPEAKERS
a1        =         aw+ax*.707+ay*.707 ; RIGHT FRONT, 45 DEGREES
a2        =         aw+ax*.707-ay*.707 ; RIGHT REAR, 315 DEGREES
a3        =         aw-ax*.707-ay*.707 ; LEFT REAR, 225 DEGREES
a4        =         aw-ax*.707+ay*.707 ; LEFT FRONT, 135 DEGREES
; WITH nchnls = 4: outq a4, a1, a3, a2
          outch     1, a4+a3*.6, 2, a1+a2*.6 ; FOLDED TO STEREO, THE REAR SOFTER
          endin
</CsInstruments>
<CsScore>
f1   0  8192  9 1 1 0 4 .2 0 9 .1 0 12 .1 0 15 .1 0 21 .1 45 ; glassy
f2   0  8192  10 .3 0 0 0 .1 .1 .1 .1 .1 .1                  ; fundamental and higher partials
f3   0  8192  9 3 1 0 4 1 0 5 1 0 6 1 0                      ; partials 3, 4, 5 and 6
f4   0  8192  10 1 0 .3 0 .2 0 .143 0 .111                   ; square
f10  0  4096  -23 "hrv.txt"                                  ; 3552 heart beats: the seconds between one and the next

; THE FIRST HOUR OF THE HEART, HALF OF IT, A QUARTER AND AN EIGHTH, IN 30 SECONDS
; ins  strt  dur  faster  angle   seconds
i 100  0     0    100     .7854   30
i 100  0     0    50      2.3562  30
i 100  0     0    25      3.927   30
i 100  0     0    12.5    5.4978  30

e 31 ; time for the last notes
</CsScore>
</CsoundSynthesizer>
