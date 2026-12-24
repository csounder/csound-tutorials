<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-wavetabl.csd: Eight Ways to Use a Table
; Jon Christopher Nelson. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                                    ; SIMPLE OSCILLATOR TO DEMONSTRATE DIFFERENT WAVE SHAPES
; SOUNDIN AT A440   p4=FUNCTION TABLE NUMBER

kenv      linseg    0, .05, 20000, p3-.1, 15000, .05, 0  ; ENVELOPE
a1        oscil     kenv, 86, p4
          outall    a1/42010
          endin

          instr     2                                    ; SIMPLE OSCILLATOR THAT USES GEN 11 (PULSE TRAINS) TO GET FOLDOVER
; AS THE HARMONICS RISE ABOVE THE NYQUIST FREQUENCY

ksweep    line      100, p3, 15000
kenv      linseg    0, .05, 20000, p3-.1, 20000, .05, 0  ; ENVELOPE
a1        oscil     kenv, ksweep, p4
          outall    a1/42010
          endin

; instr 10  ;simple waveshaping instrument (uses GEN 3, 13-15)
; > I only really know about the ones in the K2k. These basically consist
; > of a table  containing four cycles of a  sine wave. The  input signal
; > gets multiplied by a  gain factor (which  Kurtzweil call  the  adjust
; > ammount) and the resulting number becomes the index to  look up in the
; > table to get the output value. So with a perfect saw wave with a range
; > from -1 to +1 as input, and      an adjust ammount  of 0.25 you get a sine
; > wave out. For an adjust ammount of 0.5 you'd get a sine wave an octave
; > higher etc. For intermediate values (and inputs other than saw waves)
; > you   get interestingly distorted  waveforms.  When  you modulate the
; > adjust ammount you get wierd sweeping effects which sort of sound like
; > alien filter      sweeps. If  you set things  up right  you can get PPGish
; > sounds like bowing  noises etc. Have you  heard `Wind Power' by Thomas
; > Dolby? Not done with waveshapers but a very similar sound.
; Heres a .orc and .sco that do the stuff, not EXACTLY as described above, but ;near enough:

          instr     15                                   ; p4=PCH p5-6=SWEEPSTART-END
ifreq     =         cpspch(p4)
ia        =         p5                                   ; SWEEP START
ib        =         p6                                   ; SWEEP END
ampenv    linen     20000, .01, p3, .02                  ; CLICK PREVENTING ENV

; SWEEP "ADJUST" FUNCTION THIS IS A BIT EXTREME, MORE SUBTLE VARIATIONS WOULD
; PROBABLY MAKE MORE GENTLY VARYING SOUNDS

asweep    expseg    ia, p3/2, ib, p3/2, ia               ; OR TRY ASWEEP LINE ia,p3,ib
ain       oscil     1, ifreq, 2                          ; SIGNAL INPUT TO SHAPER
asig      tablei    (ain*asweep), 1, 1, .5               ; LOOKUP OUTPUT
          outall    (asig*ampenv)/42010
          endin

; f1 0 1024 10 0 0 0 1                       ; FOUR SINEWAVES
; f2  0   257   7   0   256   1              ; SAW INPUT NOTE ONLY 0 TO 1, NOT AS DESCRIBED IN TEXT
; i15       0     2  9.05   .4    .99
; e

          instr     16                                   ; WAVESHAPING WITH CHEBYSHEVS p4=PCH p5=AMP p6=CHEBYFn#
i1        =         cpspch(p4)
k1        line      0, p3, .5
a1        oscili    k1, i1, 1
a2        tablei    a1, p6, 1, .5                        ; TABLES a1 TO Fn13, OTHERS NORMALIZE
a3        balance   a2, a1                               ; THIS BALANCES a2'S AMP TO THE AMP LEVEL OF a1
k10       expseg    .0001, p3/20, p5, .85*p3, p5*.8, p3/10, .0001 ; AMP ENV
a1        =         a3*k10
          outall    a1/42010
          endin

          instr     19                                   ; PHASE QUADRATURE INSTRUMENT p4=PCH p5=AMP p6=CHEBYFn#

i1        =         cpspch(p4)
i2        =         p6+1
k1        line      0, p3, .5
a1        oscili    k1, i1, 2                            ; f2=COSINE WAVE
a2        tablei    a1, p6, 1, .5                        ; TABLES a1 TO GEN 13, OTHERS NORMALIZE
a3        tablei    a1, i2, 1, .5                        ; TABLES a1 TO GEN 14, OTHERS NORMALIZE
a4        oscili    k1, i1, 1                            ; f1=SINE WAVE
a5        =         a3*a4
a6        =         a5+a2
k10       expseg    .0001, p3/20, p5, .85*p3, p5*.8, p3/10, .0001 ; AMP ENV
afinal    =         a6*k10
          outall    afinal/42010
          endin

; instr 20            ; FM (USES GEN 12 BESSEL FUNCTIONS)

          instr     30                                   ; PHASOR/TABLE TO ATTEMPT TO READ GEN 1 FILES WITHOUT LOSCIL
; p4=SOUNDFILE LENGTH (IN SAMPLES)ÑUSE SNDINFO TO CALCULATE
; p5=DESIRED AMP (CAN USE SINCE GEN 1 NORMALIZES THE FILE
; TO A RANGE -1 TO +1)

idur      =         p4/sr
iphcps    =         (1/idur)*idur/p3
; SAMP LENGTH/SR=DUR OF SAMP, 1/DUR=CPS AT NO TRANSPOSITION
; idur/p3 (DESIRED DURATION)=FACTOR TO MULTIPLY WITH
aph       phasor    iphcps                               ; PHASES 0-1 AT DESIRED RATE
aph       =         aph*p4                               ; NOW COUNTS 0-ILEN AT DESIRED RATE
a1        tablei    aph, 30                              ; CAN ONLY TABLE POWER-OF-TWO SIZE TABLES
; CANNOT USE GEN 1 TABLE LENGTH 0ÑWON'T BE ABLE TO TABLE
kenv      linseg    0, .05, p5, p3-.1, p5, .05, 0
a2        =         a1*kenv
          outall    a2/42010
          endin

          instr     31                                   ; PHASOR/TABLE TO ATTEMPT TO READ GEN 1 FILES WITHOUT LOSCIL
; p4=SOUNDFILE LENGTH (IN SECONDS)
; p5=DESIRED AMP (CAN USE SINCE GEN 1 NORMALIZES THE FILE
; TO A RANGE -1 TO +1)

ilen      =         p4*44100
a1        line      ilen, p3, 1                          ; 1 TO ilen=FORWARD, ilen TO 1=BACKWARD
; TRY ADDING AN OSCILLATOR TO THE LINE!
a2        tablei    a1, 30                               ; CAN ONLY TABLE POWER-OF-TWO SIZE TABLES
; CANNOT USE GEN 1 TABLE LENGTH 0ÑWON'T BE ABLE TO TABLE
kenv      linseg    0, .05, p5, p3-.1, p5, .05, 0
a3        =         a2*kenv
          outall    a3/42010
          endin

          instr     32                                   ; PHASOR/TABLE TO ATTEMPT TO READ GEN 1 FILES WITHOUT LOSCIL
; p4=SOUNDFILE LENGTH (IN SECONDS)
; p5=DESIRED AMP (CAN USE SINCE GEN 1 NORMALIZES THE FILE
; TO A RANGE -1 TO +1)

ilen      =         p4*44100
kenv1     linseg    0, .05, 1, p3-.1, 1, .05, 0
a1        line      ilen, p3, 1                          ; 1 TO ilen=FORWARD, ilen TO 1=BACKWARD
add       oscili    10, 5, 1                             ; CAN DO FM WITH A SOUNDIN NOWÑAN
; ALTERNATIVE TO DOING FM BY ADDING AN OSCIL TO THE KCPS OF LOSCIL!!
a1        =         a1+(add*kenv1)
a2        tablei    a1, 30                               ; CAN ONLY TABLE POWER-OF-TWO SIZE TABLES
; CANNOT USE GEN 1 TABLE LENGTH 0ÑWON'T BE ABLE TO TABLE
kenv      linseg    0, .05, p5, p3-.1, p5, .05, 0
a3        =         a2*kenv
          outall    a3/42010
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1  ; 8192 point sine for use with
f 2 0 8192 9 1 1 90  ; 8192 point cosine for use with

; square waveÑodd harmonics (through 19th) at a strength of 1/harmonic#
f 3 0 513 10 1 0 .333 0 .2 0 .143 0 .111 0 .0909 0 .077 0 .0666 0 .0588 0 .0526

; sawtooth waveÑall harmonics (through 20th) at a strength of 1/harmonic#
f 4 0 513 10 1 .5 .333 .25 .2 .166 .143 .125 .111 .1 .0909 .0833 .077 .071 .0666 .0625  ; .0588 .055 .0526 .05

; triangle waveÑodd harmonics at a strength of 1/harmonic#squared with
; alternating phases of 0 180 0 180. . .
f 5 0 513 9 1 1 0 3 .111 180 5 .04 0 7 .0204 180 9 .01234 0 11 .00826 180 13 .005917 0

f 6 0 1024 9 1 1 0 1.5 .5 0 2.01 .33 0 4.078 .25 0  ; rather discontinuous
f 7 0 1024 9 1 1 0 2.1 .9 0 3.2 .8 0 4.3 .7 0 5.4 .6 0 6.5 .5 0 7.6 .4 0 8.7 .3 0 9.8 .2 0 10.9  ; .1 0 12 .1 0 ;also discontinuous
f 8 0 1024 9 1 1 0 2.1 1 0 3.2 1 0 4.3 1 0 5.4 1 0 6.5 1 0 7.6 1 0 8.7 1 0 9.8 1 0 10.9 1 0 12  ; 1 0 ; not too bad--the fund and 12th harmonic being full strength
; makes it relatively smooth at the end

f 20 0 1024 11 20  ; buzz with 20 harmonics
f 21 0 1024 11 20 1 .9  ; gbuzz with 20 harmonics, amp coefficient .9
f 22 0 1024 11 20 1 .75  ; gbuzz with 20 harmonics, amp coefficient .75
f 23 0 1024 11 20 1 .5  ; gbuzz with 20 harmonics, amp coefficient .5
f 24 0 1024 11 20 1 .33  ; gbuzz with 20 harmonics, amp coefficient .33
f 25 0 1024 11 20 1 .25  ; gbuzz with 20 harmonics, amp coefficient .25

f 30 0 262144 1 "oboe.aif" 0 4 1  ; GEN 1 to read soundin.11 into a table

i 30 0 10 154350 9000
i 30 1 9  154350 9000
i 30 2 8  154350 9000
i 30 3 7  154350 9000
i 30 4 6  154350 9000
i 30 5 5  154350 9000
i 30 6 4  154350 9000
i 30 7 3  154350 9000
i 30 8 2  154350 9000
i 30 9 1  154350 9000
s
i 31 0   11   3.5 5000
i 31 .5  10.5 3.5 5000
i 31 1   10   3.5 5000
i 31 1.5 9.5  3.5 5000
i 31 2   9    3.5 5000
i 31 2.5 8.5  3.5 5000
i 31 3   8    3.5 5000
i 31 3.5 7.5  3.5 5000
i 31 4   7    3.5 5000
i 31 4.5 6.5  3.5 5000
i 31 5   6    3.5 5000
i 31 5.5 5.5  3.5 5000
i 31 6   5    3.5 5000
i 31 6.5 4.5  3.5 5000
i 31 7   4    3.5 5000
i 31 7.5 3.5  3.5 5000
i 31 8   3    3.5 5000
i 31 8.5 2.5  3.5 5000
i 31 9   2    3.5 5000
i 31 9.5 1.5  3.5 5000
s
i 32 0 11 3.5 5000
s
i 32 0 10.5 3.5 5000
s
i 32 0 10 3.5 5000
s
i 32 0 9.5 3.5 5000
s
i 32 0 9 3.5 5000
s
i 32 0 8.5 3.5 5000
s
i 32 0 8 3.5 5000
s
i 32 0 7.5 3.5 5000
s
i 32 0 7 3.5 5000
s
i 32 0 6.5 3.5 5000
s
i 32 0 6 3.5 5000
s
i 32 0 5.5 3.5 5000
s
i 32 0 5 3.5 5000
s
i 32 0 4.5 3.5 5000
s
i 32 0 4 3.5 5000
s
i 32 0 3.5 3.5 5000
s
i 32 0 3 3.5 5000
s
i 32 0 2.5 3.5 5000
s
i 32 0 2 3.5 5000
s
i 32 0 1.5 3.5 5000

f 40 0 1024 -12 1  ; Bessel function--defined from 0 to 1
f 41 0 1024 -12 10  ; Bessel function--defined from 0 to 10
f 42 0 1024 -12 20  ; Bessel function--defined from 0 to 20
f 43 0 1024 -12 30  ; Bessel function--defined from 0 to 30
f 44 0 1024 -12 40  ; Bessel function--defined from 0 to 40
f 45 0 1024 -12 50  ; Bessel function--defined from 0 to 50
f 46 0 1024 -12 75  ; Bessel function--defined from 0 to 75
f 47 0 1024 -12 150  ; Bessel function--defined from 0 to 150
f 48 0 1024 -12 2000  ; Bessel function--defined from 0 to 2000
f 49 0 1024 -12 25000  ; Bessel function--defined from 0 to 25000

f 50 0 1024 13 1 1 0 5 0 3 0 1
f 51 0 1024 13 1 1 0 1 2 3 4 5 6 7 8 9 10
f 52 0 1024 13 1 1 0 10 9 8 7 6 5 4 3 2 1  ; 53 and 54 are redundant
f 53 0 1024 13 1 1 0 1 .1 .9 .2 .8 .3 .7 .4 .6 .5
f 54 0 1024 13 1 1 0 1 .9 .8 .7 .6 .5 .4 .3 .2 .1
f 55 0 1024 13 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1
f 56 0 1024 13 1 1 0 1 0 0 1 0 0 1 0 0 1 0 0 1
f 57 0 1024 13 1 1 0 1 0 .333 0 .2 0 .143 0 .111 0 .0909 0 .077
f 58 0 1024 13 1 1 0 5 0 .111 0 .04 0 .0204 0 .01234 0 .00826 0 .005917
f 59 0 1024 13 1 1 0 1 1 0 1 1 0 1 1 0 1 1

f 60 0 1024 13 1 1 0 5 0 3 0 1
f 61 0 1024 14 1 1 0 5 0 3 0 1
f 62 0 1024 13 1 1 0 1 2 3 4 5 6 7 8 9 10
f 63 0 1024 14 1 1 0 1 2 3 4 5 6 7 8 9 10
f 64 0 1024 13 1 1 0 10 9 8 7 6 5 4 3 2 1
f 65 0 1024 14 1 1 0 10 9 8 7 6 5 4 3 2 1
f 66 0 1024 13 1 1 0 1 .1 .9 .2 .8 .3 .7 .4 .6 .5
f 67 0 1024 14 1 1 0 1 .1 .9 .2 .8 .3 .7 .4 .6 .5

f 68 0 1024 -7 -1 1024 1  ; for use with waveshaping -7=no normalizing
f 69 0 1024 -7 -1 400 -1 224 1 400 1  ; waveshaping

f 70 0 1024 13 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1  ; 31 h
f 71 0 1024 13 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1  ; 15 h
f 72 0 1024 13 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1  ; 20 h
f 73 0 1024 13 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1  ; 25 h

TEST MORE GEN 13s WITH +,+,-,+,+,+,-,+ +,+,+,-,+,+,+,-,+,+,+,-,+,+,+,-,
AND +,+,-,-,+,+,-,-,+,+,-,-,+,+,-,-, (last one is signification)

f 100 0 1024 3 -1 1 1 1 1 1 1 1 1 1
f 101 0 1024 3 -1 1 1 0 .8 0 .6 0 .4 0 .2
f 102 0 1024 3 -1 1 0 1 0 1 0 1 0 1 0 1  ; similar to one of the GEN 13 ones
f 103 0 1024 3 -1 1 1 .9 .8 .7 .6 .5 .4 .3 .2 .1
f 104 0 1024 3 -1 1 1 13 -4 1 1  ; gentle slope, almost linear
f 105 0 1024 3 -1 1 -3 2 -1 1 0 5  ; a lot of third partial
f 106 0 1024 3 -1 1 0 0 0 0 1  ; sounds up an octave
f 107 0 1024 3 -1 1 2 -1 1 -1 1 -1 1 -1  ; more of a backwards shape

f 120 0 1024 15 1 1 0 0 1 0 1 0 1 0 1 0 1 0 1 0 1 0 1 0 1 0 1 0
; when the values are all in phase the second table is flat
f 122 0 1024 15 1 1 0 0 1 0 1 180 1 0 1 180 1 0 1 180 1 0 1 180 1 0 1 180
f 124 0 1024 15 1 1 0 0 1 0 1 90 1 180 1 270 1 0 1 90 1 180 1 270 1 0 1 90
f 126 0 1024 15 1 1 0 0 1 0 1 45 1 315 1 90 1 270 1 135 1 225 1 180 1 0 1 180
f 128 0 1024 15 1 1 0 0 1 0 1 10 1 20 1 30 1 40 1 50 1 60 1 70 1 80 1 90
f 130 0 1024 15 1 1 0 0 1 0 4 0 7 0 2 0 3 0 1 90 10 0 6 0 1 0

i 16 0 5 7.00 20000 65
i 16 + 5 7.00 20000 66
i 16 + 5 7.00 20000 67
s
i 1 0 2 6
i 1 2 2 7
i 1 4 2 8

i 2 2  5 20  ; spikey, nice peaks in the + domain with o.k. curves
i 2 7  5 21  ; gradually get less spikey, more bottom (- side), gentler slope
i 2 12 5 22
i 2 17 5 23
i 2 22 5 24
i 2 27 5 25
</CsScore>
</CsoundSynthesizer>
