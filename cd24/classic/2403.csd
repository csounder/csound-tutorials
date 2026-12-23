<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2403.csd: Chebyshev 2nd Order Band-Pass
; Themis Katsianos. From The Csound Book, CD-ROM chapter 24. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     3                 ; CHEBYSHEV 2ND ORDER BAND-PASS FILTER
idur      =         p3                ; DURATION OF THE SOUND FILE
icenter   =         p4                ; CENTER FREQUENCY
ibandwth  =         p5                ; BANDWIDTH
iscaling  =         p6                ; SCALING FOR THE OUTPUT
; CALCULATE THE INTERMEDIATE COEFFICIENT C USING TABLE 4
ivar      =         cos(3.14159*ibandwth/sr)/sin(3.14159*ibandwth/sr)
; CALCULATE THE SCALING FACTOR D USING EQ. (14)
iscale    =         2*cos(6.28318*icenter/sr)
; CALCULATE THE FILTER COEFFICIENTS USING THE SET OF EQUATIONS (16)
ia0       =         1/(1+.50883*ivar)
ia1       =         0
ia2       =         -ia0
ib1       =         -ivar*iscale*ia0/1.965267
ib2       =         (ivar-1.965267)*ia0/1.965267
; DO THE APPROPRIATE INITIALIZATIONS
aout1     init      0
aout2     init      0
ainput    diskin2   "test_sound.wav", 1, 0, 1     ; THE INPUT SIGNAL
; CREATE A 2ND ORDER DELAY
adel1     delay1    ainput
adel2     delay1    adel1
; CALCULATE THE OUTPUT SIGNAL
aout      =         ia0*ainput+ia1*adel1+ia2*adel2-ib1*aout1-ib2*aout2
; APPLY RECURSION FORMULA : Y(N-1) = Y(N), Y(N-2) = Y(N-1), ETC
aout2     =         aout1
aout1     =         aout
; A SIMPLE ENVELOPE
aenv      expseg    0.1,.1*idur,1,idur*.8,1,idur*.1,.1
          outall    aout*aenv*iscaling ; OUTPUT THE SIGNAL
          endin
</CsInstruments>
<CsScore>
; ins  strt  dur  center  bndw  scale
i 3    0     4    1000    200   2.6
i 3    4     4    400     20    5
i 3    8     4    700     60    4
</CsScore>
</CsoundSynthesizer>
