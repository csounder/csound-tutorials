<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; dodge-dodgefig325.csd: Noise Bands by Ring Modulation
; Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;; GENERATION OF NOISE BANDS BY RING MODULATION ;;; FIGURE 3.25 FROM DODGE & JERSE, P.92

          instr     1
kramp     linseg    0, p3/2, p4, p3/2, 0
krcps     =         p5*.05
kamp      randi     kramp, krcps
kfreq     =         p5
aosc      oscil     kamp, kfreq, 1
aout      =         aosc
          outall    aout
          endin
</CsInstruments>
<CsScore>
; SCORE FOR DODGE FIGURE 3.25

f 1 0 8192 10 1  ; SINE

; p1   p2    p3     p4    p5
; INST START LENGTH AMP  FREQ
i 1    0.00  1.00   .458 300

e
</CsScore>
</CsoundSynthesizer>
