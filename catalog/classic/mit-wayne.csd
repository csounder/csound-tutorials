<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-wayne.csd: Tied Notes, Step by Step
; MIT, examples from the class. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; The idea is to use
; p7=0 :    AN ISOLATED NOTE.
; p7=1 :    THE BEGINNING OF A SERIES OF TIED NOTES.
; p7=2 :    THE MIDDLE OF TIED NOTE SERIES
; p7>2 :    END OF A TIED NOTE SERIES.

          instr     1
          if p7 != 0 goto tistart
; NO TIED NOTE, NORMAL ATK, DCY.
isst      =         p3  - .3  ; CHOP WITH KGATE
kgate     linseg    0., .1, .854, isst, .854, .1, 0., .1, 0.
          goto sing
tistart:
          if p7 != 1 goto tikeep
; HOLD THE FINAL AMPLITUDES, NO INIT
          ihold
isst      =         p3  - .1  ; CHOP WITH KGATE
kgate     linseg    0, .1, .854, isst, .854
          goto sing
tikeep:
          if p7 != 2 goto tistop
; MIDDLE OF A TIED (HELD) SERIES
          ihold
kgate     =         .854
          goto sing
tistop:
isst      =         p3  - .2  ; CHOP WITH KGATE
; END A TIED SERIES
kgate     linseg    .854, isst, .854, .1, 0, .1, 0
          goto sing
sing:
kf0       expseg    p4, p3*.25, p4, p3*.5, p5, p3*.25, p5
gasig     oscili    kgate, kf0, 1
          outall    gasig
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
i 1 1 1 220 440 0 0
i 1 + . 220 440 0 1
i 1 + . 440 110 0 2
i 1 + . 110 330 0 3
i 1 + . 220 440 0 0
i 1 + . 220 440 0 1
i 1 + . 440 880 0 2
i 1 + . 880 110 0 2
i 1 + . 110 440 0 3
i 1 + . 220 440 0 0
e
</CsScore>
</CsoundSynthesizer>
