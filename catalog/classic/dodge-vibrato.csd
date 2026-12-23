<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; dodge-vibrato.csd: Vibrato with a Random Part
; Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Vibrato.o

; P4=FREQUENCY IN HZ
; P5=AMP
; P6=VIBRATO WIDTH AS A PERCENTAGE OF CENTER FREQUENCY
; P7=VIBRATO FREQUENCY

          instr     1
kdev      randi     p6, 125           ; RANDOM VIBRATO WIDTH DEVIATION OF +/- P6
avib      oscil     p6, p7, 1         ; VIBRATO HAS THE SHAPE OF A SINE WAVE
avib      =         (avib+kdev)+1     ; ADD 1 FOR MULTIPLICATION

afreq     =         avib*p4           ; APPLY VIBRATO TO P4 (FREQ IN SCORE)
aenv      linen     p5, .01, p3, .05  ; AMPLITUDE ENVELOPE
asig      oscili    aenv, afreq, 1    ; SINE WAVE WITH VIBRATO AND AMPLITUDE ENVELOPE
          outall    asig
          endin
</CsInstruments>
<CsScore>
; Vibrato.s

; Sine wave
f 1 0 512 9 1 1 0

;   start dur freq amp  vibwidth vibfreq
i 1 1     3   440  .458 .0075    6
e
</CsScore>
</CsoundSynthesizer>
