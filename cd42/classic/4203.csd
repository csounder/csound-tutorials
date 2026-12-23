<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 4203.csd: Sound Warp
; Derek Pierce. From The Csound Book, CD-ROM chapter 42. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     4                 ; SOUND WARP
k1        expon     2, p3, .001
asig      sndwarp   0.348, p5+k1, 1, p4, 0, 3000, 500, 23, 3, 0
          outch     1, asig*p6, 2, asig*(1-p6)
          endin

          instr     5                 ; SOUND WARP
k1        expon     2, p3, .001
asig      sndwarp   0.348, p5+k1, 1, p4, 0, 3000, 500, 20, 3, 0
          outch     1, asig*p6, 2, asig*(1-p6)
          endin
</CsInstruments>
<CsScore>
f1   0  524288 1 "cage.wav" 0 0 1 ; THE VOICE OF JOHN CAGE
f3   0  1024  20 6               ; GAUSSIAN WINDOW

; ins  strt  dur  func  time  pan
i 4    0     40   1     58    .4
; ins  strt  dur  func  time  pan
i 5    0     40   1     58    .6
</CsScore>
</CsoundSynthesizer>
