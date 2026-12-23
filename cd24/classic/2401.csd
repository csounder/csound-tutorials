<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2401.csd: Butterworth 3rd Order Low-Pass
; Themis Katsianos. From The Csound Book, CD-ROM chapter 24. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; BUTTERWORTH 3RD ORDER LOW-PASS FILTER
idur      =         p3                ; DURATION OF THE SOUND FILE
icut      =         p4                ; CUTOFF FREQUENCY
iscale    =         p5                ; SCALING FACTOR FOR THE OUTPUT
; CALCULATE THE INTERMEDIATE COEFFICIENT C USING TABLE 4
ivar      =         cos(3.14159*icut/sr)/sin(3.14159*icut/sr)
; CALCULATE THE FILTER COEFFICIENTS USING THE DATA FROM TABLES 1,3
ivarsqrd  pow       ivar,2            ; IVAR SQUARED
ivarcbd   pow       ivar,3            ; IVAR CUBED
ia0       =         1/(1+2*ivar+2*ivarsqrd+ivarcbd)
ia1       =         3*ia0
ia2       =         3*ia0
ia3       =         ia0
ib1       =         (3+2*ivar-2*ivarsqrd-3*ivarcbd)*ia0
ib2       =         (3-2*ivar-2*ivarsqrd+3*ivarcbd)*ia0
ib3       =         (1-2*ivar+2*ivarsqrd-ivarcbd)*ia0
; DO THE APPROPRIATE INITIALIZATIONS
aout1     init      0
aout2     init      0
aout3     init      0
ainput    diskin2   "test_sound.wav", 1, 0, 1     ; THE INPUT SIGNAL
; CREATE A 3RD ORDER DELAY
adel1     delay1    ainput
adel2     delay1    adel1
adel3     delay1    adel2
; CALCULATE THE OUTPUT SIGNAL
aout      =         ia0*ainput+ia1*adel1+ia2*adel2+ia3*adel3-ib1*aout1-ib2*aout2-ib3*aout3
; APPLY RECURSION FORMULA : Y(N-1) = Y(N), Y(N-2) = Y(N-1), ETC
aout3     =         aout2
aout2     =         aout1
aout1     =         aout
; A SIMPLE ENVELOPE
aenv      expseg    0.1,.1*idur,1,idur*.8,1,idur*.1,.1
          outall    aout*aenv*iscale  ; OUTPUT THE SIGNAL
          endin
</CsInstruments>
<CsScore>
; ins  strt  dur  cutoff  scale
i 1    0     4    6000    1
i 1    4     4    2000    1.045
i 1    8     4    300     1.4
</CsScore>
</CsoundSynthesizer>
