<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1203.csd: The First Version: Three Resolutions and a Bass
; Mark Ballora, Bruce Pennycook, Leon Glass. From The Csound Book, CD-ROM chapter 12. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     100               ; THE FIRST VERSION: EVENTS AT REGULAR INTERVALS
iins      =         p4                ; INSTRUMENT
inum      =         p5                ; AVERAGE OF THIS MANY BEATS
istep     =         p6*inum           ; SECONDS FROM NOTE TO NOTE
ibeat     =         0
loop:
isum      =         0
icount    =         0
average:
ihrv      table     ibeat+icount, 10
isum      =         isum+ihrv
          loop_lt   icount, 1, inum, average
          event_i   "i", iins, ibeat/inum*istep, istep, isum/inum
          loop_lt   ibeat, inum, 3552, loop
          endin

          instr     1                 ; ALL THE BEATS: A GLASSY TONE, CENTER
kenv      linen     .15, .002, p3, .002
a1        oscili    kenv, p4*440, 1
          outall    a1
          endin

          instr     2                 ; AVERAGES OF TWO: A SAWTOOTH, RIGHT
kenv      linen     .1, .002, p3, .002
a1        oscili    kenv, p4*440, 5
          outch     2, a1
          endin

          instr     3                 ; AVERAGES OF FOUR: A SQUARE WAVE, LEFT
kenv      linen     .1, .002, p3, .002
a1        oscili    kenv, p4*440, 4
          outch     1, a1
          endin

          instr     4                 ; THE BASS: FM WITH THE HEART AS RATIO
kenv      linen     .25, .002, p3, .002
a1        foscili   kenv, p4*110, 1, p4, 3, 6
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  8192  9 1 1 0 4 .2 0 9 .1 0 12 .1 0 15 .1 0 21 .1 45 ; glassy
f4   0  8192  10 1 0 .3 0 .2 0 .143 0 .111                   ; square
f5   0  8192  10 1 .5 .333 .25 .2 .167 .143 .125 .111 .1     ; sawtooth
f6   0  8192  10 1                                           ; sine wave
f10  0  4096  -23 "hrv.txt"                                  ; 3552 heart beats: the seconds between one and the next

; ins  strt  dur  instr  average  step
i 100  0     0    1      1        .01
i 100  0     0    2      2        .01
i 100  0     0    3      4        .01
i 100  0     0    4      8        .01

e 36 ; time for the last notes
</CsScore>
</CsoundSynthesizer>
