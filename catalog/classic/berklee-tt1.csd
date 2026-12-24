<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-tt1.csd: The Third Toot, First Homework
; Larry Shurtzor (Big Thunder). From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; oo3.orc

          instr     3               ; p3=DURATION OF NOTE
k1        linen     p4, p6, p3, p7  ; p4=AMP
a1        oscil     k1, p5, 1       ; p5=FREQ
          outall    a1              ; p6=ATTACK TIME
          endin                     ; p7=RELEASE TIME
</CsInstruments>
<CsScore>
; oo3.sco

f 1 0 2048 10 1 1 1 1 .7 .5 .3 .1  ; SINE WAVE

;  ins     strt dur       amp(p4)   freq(p5)  attack(p6)  release(p7)
i 3 0 18 .781  20   .1 5
i 3 2 13 .391  120  5  9
i 3 4 8  .195  220  5  5
i 3 6 6  .0977 1400 5  5
i 3 8 2  .0586 1800 .1 9
e
</CsScore>
</CsoundSynthesizer>
