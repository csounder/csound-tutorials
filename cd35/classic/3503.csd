<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3503.csd: Lux Hominum
; Arthur B. Hunkins. From The Csound Book, CD-ROM chapter 35. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gitrans   init      0                 ; TRANSPOSITION, FROM -.25 TO .58 OCTAVES
giwave    init      1                 ; WAVE OF THE MODULATOR: 1 = SINE, 2 = PSEUDO-TRIANGLE
givers    init      1                 ; VERSION: 1, 2 OR 3, WITH DIFFERENT MODULATION INDEXES

          instr     1, 16             ; FIRST AND LAST: ONE SINE WAVE
kamp      linen     1, 12, p3, 12
kamp2     table     kamp*511, 5       ; THE LOUDNESS CURVE
ifreq     =         cpsoct(8+gitrans)
ifreq     =         (p1 == 1 ? ifreq : ifreq*2)
iamult    =         (p1 == 1 ? .26 : .195)
kamp3     =         kamp2*iamult
; SMALL, SLOW, RANDOM AMPLITUDE MODULATION: THE "NUMINOUS" QUALITY
kamp4     randi     kamp3*.075, 22
a1        oscil     kamp3+kamp4, ifreq, 1
kpan      linseg    0, 12, .5, p3-24, .5, 12, .42
a2, a3, a4, a5 pan   a1, (p1 == 1 ? 1-kpan : kpan), 1, 13, 1
          outch     1, a2, 2, a3
          endin

          instr     2, 15             ; A SINE WAVE THAT HAS BECOME A PEAK
kamp      linen     1, 12, p3, 12
kamp2     table     kamp*511, 5
ifreq     =         cpsoct(8+gitrans)
iamult    =         (p1 == 2 ? .37 : .39)
kamp3     =         kamp2*iamult
kamp4     randi     kamp3*.09, 22
a1        oscil     kamp3+kamp4, ifreq, (p1 == 2 ? 3 : 4)
a1        dcblock2  a1                ; THESE WAVES ARE MOSTLY BELOW 0: TAKE OUT THE OFFSET
kpan      linseg    0, 12, .5, p3-24, .5, 12, .42
a2, a3, a4, a5 pan   a1, (p1 == 2 ? kpan : 1-kpan), 1, 13, 1
          outch     1, a2, 2, a3
          endin

          instr     3, 4              ; THE BELLS: FM WITH 12 TONE COLORS
kamp      linen     1, 12, p3, 12
kamp2     table     kamp*511, 5
itab      =         (giwave == 1 ? givers+6 : givers+9)
icar      table     p4*2-2, itab      ; CARRIER: .5, 1 OR 2 TIMES THE FREQUENCY
iamult    table     p4*2-1, itab      ; ITS AMPLITUDE
kamp3     =         kamp2*iamult
kamp4     randi     kamp3*.04, 22
imod      table     p4-1, 6           ; MODULATOR: .5 TO 12 TIMES THE FREQUENCY
ifreq     =         cpsoct(8+gitrans)
ifreqc    =         ifreq*icar
ifreqm    =         ifreq*imod
kindex    randi     .15, 20
a1        oscil     ifreqm*kamp*(4.85+kindex), ifreqm, giwave
a2        oscil     .43*(kamp3+kamp4), ifreqc+a1, 1
kpan      linseg    .5, 12, 1, p3-24, 1, 12, .85
a3, a4, a5, a6 pan   a2, (p1 == 3 ? 1-kpan : kpan), 1, 13, 1
          outch     1, a3, 2, a4
          endin
</CsInstruments>
<CsScore>
f1   0  2048  10 1                                                                       ; SINE
f2   0  2048  9 1 1 0 3 .111 180 5 .004 0                                                ; PSEUDO-TRIANGLE
f3   0  2048  -8 -1 1 -.995 511 1 511 -.995 1 -1                                         ; SINE WITH ONE SHARP PEAK
f4   0  2048  -8 -1 1 -.995 511 1 511 -.995 1 -1 1 -.995 511 1 511 -.995 1 -1            ; SINE WITH TWO SHARP PEAKS
f5   0  512   -8 0 256 .3 256 1 256 3.33 256 11                                          ; LOUDNESS CURVE
f6   0  16    -2 .5 1 2 3 4 5 6 7 8 9 10 12                                              ; MODULATOR FREQUENCIES
f7   0  32    -2 .5 1.05 2 1.35 1 1.05 .5 .75 2 .95 1 .9 .5 1.15 2 1.25 1 1.3 .5 1.3 2 1.45 1 1.15 ; CARRIER AND AMPLITUDE, 12 TIMES, VERSION 1
f8   0  32    -2 1 1.3 .5 .95 2 1 1 .85 .5 .9 2 1.2 1 1.4 .5 1.1 2 1.1 1 1.25 .5 1.4 2 1.45 ; CARRIER AND AMPLITUDE, 12 TIMES, VERSION 2
f9   0  32    -2 2 .9 1 1.05 .5 .95 2 .9 1 .95 .5 1.1 2 1.1 1 1.2 .5 1.25 2 1.2 1 1.15 .5 1.15 ; CARRIER AND AMPLITUDE, 12 TIMES, VERSION 3
f10  0  32    -2 .5 .85 2 .95 1 1.3 .5 .8 2 1.05 1 .85 .5 .8 2 1.15 1 1.2 .5 1.15 2 1.2 1 1.3 ; CARRIER AND AMPLITUDE, 12 TIMES, VERSION 1, TRIANGLE
f11  0  32    -2 1 1 .5 1.15 2 .9 1 1 .5 .8 2 .95 1 1 .5 .95 2 1 1 1.15 .5 1.05 2 1.15   ; CARRIER AND AMPLITUDE, 12 TIMES, VERSION 2, TRIANGLE
f12  0  32    -2 2 1.05 1 1.1 .5 1.1 2 .85 1 .9 .5 .95 2 1.1 1 1.15 .5 1.2 2 1.25 1 1.1 .5 1.2 ; CARRIER AND AMPLITUDE, 12 TIMES, VERSION 3, TRIANGLE
f13  0  8193  -9 .25 1 0                                                                 ; A QUARTER OF A SINE, FOR THE PANNING

; ins  strt  dur
i 1    1.5   84
; ins  strt  dur
i 2    37.5  108
; ins  strt   dur  color
i 3    97.5   108  1
; ins  strt   dur  color
i 4    157.5  108  7
; ins  strt   dur  color
i 3    217.5  108  2
; ins  strt   dur  color
i 4    277.5  108  8
; ins  strt   dur  color
i 3    337.5  108  3
; ins  strt   dur  color
i 4    397.5  108  9
; ins  strt   dur  color
i 3    457.5  108  4
; ins  strt   dur  color
i 4    517.5  108  10
; ins  strt   dur  color
i 3    577.5  108  5
; ins  strt   dur  color
i 4    637.5  108  11
; ins  strt   dur  color
i 3    697.5  108  6
; ins  strt   dur  color
i 4    757.5  108  12
; ins  strt   dur
i 15   817.5  108
; ins  strt   dur
i 16   877.5  81
</CsScore>
</CsoundSynthesizer>
