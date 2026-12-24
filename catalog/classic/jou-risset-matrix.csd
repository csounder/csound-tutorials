<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-risset-matrix.csd: A Matrix of Harmonics
; Reginald Bain. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     13

idur      =         p3

ampenv    linen     .833, .02, idur, .5

a1        oscili    ampenv, p4, 5  ; Nine sinusoids with
a2        oscili    ampenv, p5, 5  ; same amplitude
a3        oscili    ampenv, p6, 5  ; envelope and phase
a4        oscili    ampenv, p7, 5
a5        oscili    ampenv, p8, 5
a6        oscili    ampenv, p9, 5
a7        oscili    ampenv, p10, 5
a8        oscili    ampenv, p11, 5
a9        oscili    ampenv, p12, 5

          outall    (a1+a2+a3+a4+a5+a6+a7+a8+a9)/9
          endin
</CsInstruments>
<CsScore>
; Sine wave
f 5 0 4096 10 1

; FIG. 10: 7x9 FREQUENCY MATRIX

; Rows presented individually, in high-to-low frequency order,
; so that it is easy to hear the distinct beating patterns produced
; by each mistuned source spectrum component set

;    st idur p4   p5    p6    p7    p8    p9    p10   p11   p12
i 13 0  10   1000 1001  1002  1003  1004  1005  1006  1007  1008  ; Row 7
i 13 +  .    900  900.9 901.8 902.7 903.6 904.5 905.4 906.3 907.2  ; Row 6
i 13 +  .    800  800.8 801.6 802.4 803.2 804.0 804.8 805.6 806.4  ; Row 5
i 13 +  .    700  700.7 701.4 702.1 702.8 703.5 704.2 704.9 705.6  ; Row 4
s

; Rows superposed, in high-to-low frequency order,
; so that it is easy to hear the polyrhythmic relationships

;     st  idur  p4    p5      p6      p7      p8      p9     p10     p11     p12
s

; All rows presented simultaneously, Risset's arpeggio

;     st  idur  p4    p5      p6      p7      p8      p9     p10     p11     p12
s

e
</CsScore>
</CsoundSynthesizer>
