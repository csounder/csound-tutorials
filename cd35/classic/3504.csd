<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3504.csd: The Twelve Colors of Lux Hominum
; Arthur B. Hunkins. From The Csound Book, CD-ROM chapter 35. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gitrans   init      0                 ; TRANSPOSITION, FROM -.25 TO .58 OCTAVES
giwave    init      1                 ; WAVE OF THE MODULATOR: 1 = SINE, 2 = PSEUDO-TRIANGLE
givers    init      1                 ; VERSION: 1, 2 OR 3, WITH DIFFERENT MODULATION INDEXES

          instr     3, 4              ; THE BELLS: FM WITH 12 TONE COLORS
kamp      linen     1, 1.5, p3, 2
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
kpan      linseg    .5, 1.5, 1, p3-3.5, 1, 2, .85
a3, a4, a5, a6 pan   a2, (p1 == 3 ? 1-kpan : kpan), 1, 13, 1
          outch     1, a3, 2, a4
          endin
</CsInstruments>
<CsScore>
f1   0  2048  10 1                                                                       ; SINE
f2   0  2048  9 1 1 0 3 .111 180 5 .004 0                                                ; PSEUDO-TRIANGLE
f5   0  512   -8 0 256 .3 256 1 256 3.33 256 11                                          ; LOUDNESS CURVE
f6   0  16    -2 .5 1 2 3 4 5 6 7 8 9 10 12                                              ; MODULATOR FREQUENCIES
f7   0  32    -2 .5 1.05 2 1.35 1 1.05 .5 .75 2 .95 1 .9 .5 1.15 2 1.25 1 1.3 .5 1.3 2 1.45 1 1.15 ; CARRIER AND AMPLITUDE, 12 TIMES, VERSION 1
f8   0  32    -2 1 1.3 .5 .95 2 1 1 .85 .5 .9 2 1.2 1 1.4 .5 1.1 2 1.1 1 1.25 .5 1.4 2 1.45 ; CARRIER AND AMPLITUDE, 12 TIMES, VERSION 2
f9   0  32    -2 2 .9 1 1.05 .5 .95 2 .9 1 .95 .5 1.1 2 1.1 1 1.2 .5 1.25 2 1.2 1 1.15 .5 1.15 ; CARRIER AND AMPLITUDE, 12 TIMES, VERSION 3
f10  0  32    -2 .5 .85 2 .95 1 1.3 .5 .8 2 1.05 1 .85 .5 .8 2 1.15 1 1.2 .5 1.15 2 1.2 1 1.3 ; CARRIER AND AMPLITUDE, 12 TIMES, VERSION 1, TRIANGLE
f11  0  32    -2 1 1 .5 1.15 2 .9 1 1 .5 .8 2 .95 1 1 .5 .95 2 1 1 1.15 .5 1.05 2 1.15   ; CARRIER AND AMPLITUDE, 12 TIMES, VERSION 2, TRIANGLE
f12  0  32    -2 2 1.05 1 1.1 .5 1.1 2 .85 1 .9 .5 .95 2 1.1 1 1.15 .5 1.2 2 1.25 1 1.1 .5 1.2 ; CARRIER AND AMPLITUDE, 12 TIMES, VERSION 3, TRIANGLE
f13  0  8193  -9 .25 1 0                                                                 ; A QUARTER OF A SINE, FOR THE PANNING

; ins  strt  dur  color
i 3    0     5    1
; ins  strt  dur  color
i 4    4.5   5    7
; ins  strt  dur  color
i 3    9     5    2
; ins  strt  dur  color
i 4    13.5  5    8
; ins  strt  dur  color
i 3    18    5    3
; ins  strt  dur  color
i 4    22.5  5    9
; ins  strt  dur  color
i 3    27    5    4
; ins  strt  dur  color
i 4    31.5  5    10
; ins  strt  dur  color
i 3    36    5    5
; ins  strt  dur  color
i 4    40.5  5    11
; ins  strt  dur  color
i 3    45    5    6
; ins  strt  dur  color
i 4    49.5  5    12
</CsScore>
</CsoundSynthesizer>
