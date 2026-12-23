<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 602.csd: MOSCIL as a User-Defined Opcode
; Gabriel Maldonado. From The Csound Book, CD-ROM chapter 5. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    mymoscil, 0, kkkkk ; THE SAME STEPS AS SOURCES 12 AND 13
kins, knum, kvel, kdur, kpause xin
kstart    init      0                 ; START OF THE CURRENT NOTE, IN SECONDS
klast     init      0                 ; ITS DURATION AND PAUSE
kfirst    init      1
know      timeinsts
          if        kfirst == 1 || know >= kstart+klast then
kstart    =         kfirst == 1 ? know : kstart+klast
kfirst    =         0
klast     =         kdur+kpause
          event     "i", kins, 0, kdur, int(knum), int(kvel) ; NOTE-ON AND NOTE-OFF
          endif
          endop

          instr     602
knum      oscil     p5, p6, 1         ; THE MELODY
kdur      linseg    p7, p3, p8        ; THE NOTES BECOME SHORTER OR LONGER
          mymoscil  603, p4+knum, 100, kdur, kdur*p9
          endin

          instr     603               ; STANDS IN FOR THE EXTERNAL SYNTHESIZER
kenv      linenr    p5/127*.25, .003, .08, .01
a1        foscili   kenv, cpsmidinn(p4), 1, 1, 3, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine wave

; ins  strt  dur  key  range  turn  dur1  dur2  pause
i 602  0     8    60   12     .3    .15   .05   1
i 602  8.5   8    48   7      .11   .05   .2    .2
</CsScore>
</CsoundSynthesizer>
