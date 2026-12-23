<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; dodge-dodgep187.csd: Noise through a Pumping Filter
; Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; DODGE  P. 186-187.

          instr     1
idb       =         ampdbfs(p4)
kbw       oscil     p5, p6, 1      ; SET PEAK FREQ AND RATE OF FILTER OPEN/CLOSE, USE F1
a1        rand      idb            ; RANDOM SIGNAL
afilt     reson     a1, 0, kbw, 1  ; LOPASS FILTER RANDOM SIGNAL
          outall    afilt
          endin
</CsInstruments>
<CsScore>
; DODGE  P. 186-187.

f 1 0 1024 9 0.5 1 0  ; half-sine
;      2=at    3=dur 4=db 5=peak freq  6=bw rate
i 1 0 1 -8.4 10000 1
i 1 1 . .    500   1
i 1 2 . .    10000 5
i 1 3 . .    500   5
i 1 4 . .    10000 20
i 1 5 . .    500   20
</CsScore>
</CsoundSynthesizer>
