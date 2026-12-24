<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-kr1.csd: Trills in the Manner of Kreiger
; Garth Molyneux. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; KREIGERESQUE ORCHESTRA NO. 1
; P3  =  OVERALL DURATION
; P4  =  AMPLITUDE
; P5  =  BASE FREQUENCY IN PCH
; P6  =  BASE TRILL RATE
; P7  =  FASTEST TRILL RATE
; P8  =  FUNCTION NUMBER FOR  RATE OF TRILL CHANGE
; P9  =   MODULATOR RATIO
; P10 =  MAX INDEX
; P11 = FUNCTION NUMBER FOR INDEX SHAPE
; P12 = STRETCH FACTOR FOR PLUCK
; P13 = DECAY TIME FACTOR FO OVERALL ENVELOPE

          instr     1

ibase     =         p6
ichange   =         p7 - p6
kchg      oscil1i   0.00, ichange, p3, p8
krate     =         ibase + kchg
ioct      =         octpch(p5)
kdist     oscil     1/12, krate, 6  ; FUNCTION 6 = ANGLED SQUARE WAVE
kcps      =         cpsoct(ioct + kdist)
asnd      pluck     p4, kcps, (cpspch(p5)), 0, 2, (p12+1.00)
aenv      envlpx    asnd, 0.3, p3, (p3 * p13), 2, .7, .01
kndx      oscil1i   0.00, p10, p3, p11
asnd2     foscili   (p4*.23), kcps, 1, p9, kndx, 1
aenv2     envlpx    asnd2, (p3 * (1-p13)), p3, (p3 * p13), 2, .7, .01
          outall    aenv + aenv2
          endin
</CsInstruments>
<CsScore>
; SCORE FOR KREIGERESQUE ORCHESTRA NO. 1
; P3 = OVERALL DURATION
; P4 = AMPLITUDE
; P5 = BASE FREQUENCY IN PCH
; P6 = BASE TRILL RATE
; P7 = FASTEST TRILL RATE
;     p8  =  function number for  rate of trill change
; P9 = MODULATOR RATIO
; P10 = MAX INDEX
; P11 = FUNCTION NUMBER FOR INDEX SHAPE
; P12 = STRETCH FACTOR FOR PLUCK
; P13 = decay time factor of overall envelope
; SINE WAVE
f 1 0.0 512 10 1
; LINEAR RISE
f 2 0.0 513 7 0 513 1
; LINEAR FALL
f 3 0.0 513 7 1 513 0
; EXPONENTIAL RISE
f 4 0.0 513 5 .001 513 1
; EXPONENTIAL FALL
f 5 0.0 513 5 1 513 .001
; ANGLED SQUARE WAVE
f 6 0.0 513 7 0 26 1 260 1 26 0 261 0
; FUNCTION FOR INDEX CHANGE
f 7 0.0 513 5 .05 256 .87 128 .23 129 1
; INSTRUMENT CARDS
i 1 0.00 5.70 1.13 12.07 6.0 18.0  2 1.001 4 2 0.001 .04
i 1 2.50 6.50 .851 11.01 7.9 32.0  4 3.444 9 7 0.001 .04
i 1 4.50 5.70 .901 11.09 6.5 8.0   2 1.325 4 2 0.001 .04
i 1 5.30 6.50 .851 9.03  7.5 108.0 4 3.720 9 7 2.111 .04
i 1 6.13 4.20 .876 9.05  6.5 32.0  3 1.098 6 4 0.080 .04
i 1 6.50 6.00 .851 13.04 4.1 49.0  4 9.737 9 3 8.791 .04
i 1 9.00 9.00 1.1  12.11 6.5 9.0   2 1.000 3 2 0.001 .60
e
</CsScore>
</CsoundSynthesizer>
