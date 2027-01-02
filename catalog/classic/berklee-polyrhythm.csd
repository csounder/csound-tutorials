<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-polyrhythm.csd: Polyrhythm in FM, One to Eight
; Juno Chen. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

garvbsig  init      0                                           ; A GLOBAL "A" VARIABLE ;(IMPORTANT NOTICE)

          instr     1                                           ; POLY RHYTHM

; pitch:                  pch => cps
iPitch1   =         cpspch(p4)
iPitch2   =         cpspch(p4)*2
iPitch3   =         cpspch(p4)*3
iPitch4   =         cpspch(p4)*4
iPitch5   =         cpspch(p4)*5
iPitch6   =         cpspch(p4)*6
iPitch7   =         cpspch(p4)*7
iPitch8   =         cpspch(p4)*8
iPitch9   =         cpspch(p4)*9
iPitch11  =         cpspch(p4)*11
iPitch13  =         cpspch(p4)*13
iPitch15  =         cpspch(p4)*15

; OCTAVE:       CPS => OCT
ioct1     =         octcps(iPitch1)
ioct2     =         octcps(iPitch2)
ioct3     =         octcps(iPitch3)
ioct4     =         octcps(iPitch4)
ioct5     =         octcps(iPitch5)
ioct6     =         octcps(iPitch6)
ioct7     =         octcps(iPitch7)
ioct8     =         octcps(iPitch8)
ioct9     =         octcps(iPitch9)
ioct11    =         octcps(iPitch11)
ioct13    =         octcps(iPitch13)
ioct15    =         octcps(iPitch15)

; DECIBEL
idB       =         ampdb(p5)
irvbgain  =         p6                                          ; REVERB GAIN ;(IMPORTANT NOTICE)

; 1-NOTE PER SECOND (F.M. 1:1 RATIO)
; NAMME         KIND      BIAS                     RATE                               FUNCTION TABLE
kTrigger1 oscil     1, 1, 57                                    ; EXPONENTIAL TRANSFER FUNCTION
kVibrato1 oscil     0.0417*kTrigger1, 8, 1                      ; VIBRATO DEPTH & RATE
knote1    oscil     idB, 1, 73                                  ; LINEAR TRANSFER FUNCTION
kBalance1 oscil     1, 1/2, 77                                  ; PANNING TRANSFER FUNCTION
aModul1   oscil     idB*kTrigger1, cpsoct(ioct1+kVibrato1), 1   ; RATIO-1 MODULATOR
aCarrier1 oscil     knote1, cpsoct(ioct1+kVibrato1)+aModul1, 1  ; RATIO-1 CARRIER
audio1L   =         aCarrier1*kBalance1
audio1R   =         aCarrier1*(1-kBalance1)

; 2-NOTE PER SECOND (F.M. 1:3 RATIO)
; NAMME         KIND      BIAS                     RATE                               FUNCTION TABLE
kTrigger2 oscil     1, 2, 57                                    ; EXPONENTIAL TRANSFER FUNCTION
kVibrato2 oscil     0.0417*kTrigger2, 7, 1                      ; VIBRATO DEPTH & RATE
knote2    oscil     idB, 2, 73                                  ; LINEAR TRANSFER FUNCTION
kOrder2   linseg    0, p3*0.125, 0, 0, 1, p3*0.875, 1           ; RHYTHM-START CONTROL
kBalance2 oscil     1, 1, 77                                    ; PANNING TRANSFER FUNCTION
aModul2   oscil     idB*kTrigger2, cpsoct(ioct3+kVibrato2), 1   ; RATIO-3 MODULATOR
aCarrier2 oscil     knote2*kOrder2, (cpsoct(ioct1+kVibrato2)+aModul2)*3, 1 ; RATIO-1 CARRIER
audio2L   =         aCarrier2*kBalance2
audio2R   =         aCarrier2*(1-kBalance2)

; 3-NOTE PER SECOND (F.M. 1:5 RATIO)
; NAMME         KIND      BIAS                     RATE                               FUNCTION TABLE
kTrigger3 oscil     1, 3, 57                                    ; EXPONENTIAL TRANSFER FUNCTION
kVibrato3 oscil     0.0417*kTrigger3, 6, 1                      ; VIBRATO DEPTH & RATE
knote3    oscil     idB, 3, 73                                  ; LINEAR TRANSFER FUNCTION
kOrder3   linseg    0, p3*0.25, 0, 0, 1, p3*0.75, 1             ; RHYTHM-START CONTROL
kBalance3 oscil     1, 1.5, 77                                  ; PANNING TRANSFER FUNCTION
aModul3   oscil     idB*kTrigger3, cpsoct(ioct5+kVibrato3), 1   ; RATIO-5 MODULATOR
aCarrier3 oscil     knote3*kOrder3, (cpsoct(ioct1+kVibrato3)+aModul3)*5, 1 ; RATIO-1 CARRIER
audio3L   =         aCarrier3*kBalance3
audio3R   =         aCarrier3*(1-kBalance3)

; 4-NOTE PER SECOND (1:7 RATIO)
; NAMME         KIND      BIAS                     RATE                               FUNCTION TABLE
kTrigger4 oscil     1, 4, 57                                    ; EXPONENTIAL TRANSFER FUNCTION
kVibrato4 oscil     0.0417*kTrigger4, 5, 1                      ; VIBRATO DEPTH & RATE
knote4    oscil     idB, 4, 73                                  ; LINEAR TRANSFER FUNCTION
kOrder4   linseg    0, p3*0.375, 0, 0, 1, p3*0.625, 1           ; RHYTHM-START CONTROL
kBalance4 oscil     1, 2, 77                                    ; PANNING TRANSFER FUNCTION
aModul4   oscil     idB*kTrigger4, cpsoct(ioct7+kVibrato4), 1   ; RATIO-7 MODULATOR
aCarrier4 oscil     knote4*kOrder4, (cpsoct(ioct1+kVibrato4)+aModul4)*7, 1 ; RATIO-1 CARRIER
audio4L   =         aCarrier4*kBalance4
audio4R   =         aCarrier4*(1-kBalance4)

; 5-NOTE PER SECOND (1:9 RATIO)
; NAMME         KIND      BIAS                     RATE                               FUNCTION TABLE
kTrigger5 oscil     1, 5, 57                                    ; EXPONENTIAL TRANSFER FUNCTION
kVibrato5 oscil     0.0417*kTrigger5, 4, 1                      ; VIBRATO DEPTH & RATE
knote5    oscil     idB, 5, 73                                  ; LINEAR TRANSFER FUNCTION
kOrder5   linseg    0, p3*0.5, 0, 0, 1, p3*0.5, 1               ; RHYTHM-START CONTROL
kBalance5 oscil     1, 2.5, 77                                  ; PANNING TRANSFER FUNCTION
aModul5   oscil     idB*kTrigger5, cpsoct(ioct9+kVibrato5), 1   ; RATIO-9 MODULATOR
aCarrier5 oscil     knote5*kOrder5, (cpsoct(ioct1+kVibrato5)+aModul5)*9, 1 ; RATIO-1 CARRIER
audio5L   =         aCarrier5*kBalance5
audio5R   =         aCarrier5*(1-kBalance5)

; 6-NOTE PER SECOND (1:11 RATIO)
; NAMME         KIND      BIAS                     RATE                               FUNCTION TABLE
kTrigger6 oscil     1, 6, 57                                    ; EXPONENTIAL TRANSFER FUNCTION
kVibrato6 oscil     0.0417*kTrigger6, 3, 1                      ; VIBRATO DEPTH & RATE
knote6    oscil     idB, 6, 73                                  ; LINEAR TRANSFER FUNCTION
kOrder6   linseg    0, p3*0.625, 0, 0, 1, p3*0.375, 1           ; RHYTHM-START CONTROL
kBalance6 oscil     1, 3, 77                                    ; PANNING TRANSFER FUNCTION
aModul6   oscil     idB*kTrigger6, cpsoct(ioct11+kVibrato6), 1  ; RATIO-11 MODULATOR
aCarrier6 oscil     knote6*kOrder6, (cpsoct(ioct1+kVibrato6)+aModul6)*11, 1 ; RATIO-1 CARRIER
audio6L   =         aCarrier6*kBalance6
audio6R   =         aCarrier6*(1-kBalance6)

; 7-NOTE PER SECOND (1:13 RATIO)
; NAMME         KIND      BIAS                     RATE                               FUNCTION TABLE
kTrigger7 oscil     1, 7, 57                                    ; EXPONENTIAL TRANSFER FUNCTION
kVibrato7 oscil     0.0417*kTrigger7, 2, 1                      ; VIBRATO DEPTH & RATE
knote7    oscil     idB, 7, 73                                  ; LINEAR TRANSFER FUNCTION
kOrder7   linseg    0, p3*0.75, 0, 0, 1, p3*0.25, 1             ; RHYTHM-START CONTROL
kBalance7 oscil     1, 3.5, 77                                  ; PANNING TRANSFER FUNCTION
aModul7   oscil     idB*kTrigger7, cpsoct(ioct13+kVibrato7), 1  ; RATIO-13 MODULATOR
aCarrier7 oscil     knote7*kOrder7, (cpsoct(ioct1+kVibrato7)+aModul7)*13, 1 ; RATIO-1 CARRIER
audio7L   =         aCarrier7*kBalance7
audio7R   =         aCarrier7*(1-kBalance7)

; 8-NOTE PER SECOND (1:15 RATIO)
; NAMME         KIND      BIAS                     RATE                               FUNCTION TABLE
kTrigger8 oscil     1, 8, 57                                    ; EXPONENTIAL TRANSFER FUNCTION
kVibrato8 oscil     0.0417*kTrigger8, 1, 1                      ; VIBRATO DEPTH & RATE
knote8    oscil     idB, 8, 73                                  ; LINEAR TRANSFER FUNCTION
kOrder8   linseg    0, p3*0.875, 0, 0, 1, p3*0.125, 1           ; RHYTHM-START CONTROL
kBalance8 oscil     1, 4, 77                                    ; PANNING TRANSFER FUNCTION
aModul8   oscil     idB*kTrigger8, cpsoct(ioct15+kVibrato8), 1  ; RATIO-15 MODULATOR
aCarrier8 oscil     knote8*kOrder8, (cpsoct(ioct1+kVibrato8)+aModul8)*15, 1 ; RATIO-1 CARRIER
audio8L   =         aCarrier8*kBalance8
audio8R   =         aCarrier8*(1-kBalance8)

; FINAL MIX
aMixL     =         audio1L+audio2L+audio3L+audio4L+audio5L+audio6L+audio7L+audio8L
aMixR     =         audio1R+audio2R+audio3R+audio4R+audio5R+audio6R+audio7R+audio8R

          outs      aMixL/54613, aMixR/54613
garvbsig  =         garvbsig+(aMixL+aMixR)*irvbgain             ; (IMPORTANT NOTICE)
          endin

; END OF INSTRUMENT 1 - POLY RHYTHM

          instr     2                                           ; CLASSIC A. M. BELL (1:1.414213562 RATIO)

iModulate =         cpspch(p4)*1.414213562
iSubcarrier =         cpspch(p4)*2.014233086
iCarrier  =         cpspch(p4)
idB       =         ampdb(p5)
iPanning  =         p6
; REVERBERATION GAIN
irvbgain  =         p7                                          ; REVERB GAIN

kModualEG line      idB, P3, idB*0
kCarrierEG expon     idB, p3, idB*0.0001
kPanning  line      iPanning, p3, 1-iPanning

aSubcarrier oscil     kModualEG, iSubcarrier, 1
aModulate oscil     kModualEG+aSubcarrier, iModulate, 1
aCarrier  oscil     kCarrierEG+aModulate, iCarrier, 1

          outs      (aCarrier*kPanning)/54613, (aCarrier*(1-kPanning))/54613
garvbsig  =         garvbsig+aCarrier*irvbgain                  ; (IMPORTANT NOTICE)
          endin

; END OF INSTRUMENT 2 - CLASSIC A. M. BELL

          instr     3                                           ; RANDOM RING MODULATION

iBasicHz  =         cpspch(p4)
idB       =         ampdb(p5)
; REVERBERATION GAIN
irvbgain  =         p6                                          ; REVERB GAIN

kAccelerator expseg    1, p3/2, 2, p3/2, 1
kEG2      linseg    idB*0, p3/4, idB*0.75, p3/4, idB*0.25, p3/4, idB*1, p3/4, idB*0
kEG1      expseg    idB*0.0001, p3*0.2, idB, p3*0.5, idB, p3*0.3, idB*0.0001
kPanning  linseg    0.5, p3/3, 0.8, p3/3, 0.2, p3/3, 0.5
kRandom1  randi     abs(iBasicHz), p3*kAccelerator, iBasicHz/1.414213562
kRandom2  randi     abs(iBasicHz), p3*kAccelerator*1.25, iBasicHz/2

aModulator2 oscil     kEG2, kRandom1+iBasicHz*1.414213562/5, 1
aModulator1 oscil     kEG2+aModulator2, kRandom2+iBasicHz/5, 1
aCarrier  oscil     kEG1+aModulator1, iBasicHz, 2

          outs      (aCarrier*kPanning)/54613, (aModulator1*(1-kPanning))/54613
garvbsig  =         garvbsig+aCarrier*irvbgain                  ; (IMPORTANT NOTICE)
          endin

; END OF INSTRUMENT 3 - RANDOM RING MODULATION

          instr     4                                           ; SINE SIREN

iBottomHz =         cpspch(p4)
idB       =         ampdb(p5)
; REVERBERATION GAIN
irvbgain  =         p6                                          ; REVERB GAIN

kPumping  linen     idB, 0.25, p3, 0.5
kRate     expseg    0.01, p3/3, 4, p3/3, 4, p3/3, 0.0001
kLFO      oscil     2, kRate, 1
kPanning  oscil     1, 1/2, 79

aSine     oscil     kPumping, iBottomHz*kLFO, 1

          outs      (aSine*kPanning)/54613, (aSine*(1-kPanning))/54613
garvbsig  =         garvbsig+aSine*irvbgain                     ; (IMPORTANT NOTICE)
          endin

; END OF INSTRUMENT 4 - SINE SIREN

          instr     5                                           ; SAW SIREN

iBottomHz =         cpspch(p4)*1.498307077
idB       =         ampdb(p5)
; REVERBERATION GAIN
irvbgain  =         p6                                          ; REVERB GAIN

kPumping  linen     idB, 0.25, p3, 0.5
kRate     expseg    0.01, p3/3, 8, p3/3, 4, p3/3, 0.0001
kLFO      oscil     1, kRate, 81
kPanning  oscil     1, 1, 73

aSaw      oscil     kPumping, iBottomHz*kLFO, 3

          outs      (aSaw*kPanning)/54613, (aSaw*(1-kPanning))/54613
garvbsig  =         garvbsig+aSaw*irvbgain                      ; (IMPORTANT NOTICE)
          endin

; END OF INSTRUMENT 5 - SAW SIREN

          instr     6                                           ; SQUARE SIREN

iBottomHz =         cpspch(p4)*1.68179283
idB       =         ampdb(p5)
; REVERBERATION GAIN
irvbgain  =         p6                                          ; REVERB GAIN

kPumping  linen     idB, 0.25, p3, 0.5
kRate     expseg    0.01, p3/3, 16, p3/3, 4, p3/3, 0.0001
kLFO      oscil     1, kRate, 70
kPanning  oscil     1, 1, 77

aSquare   oscil     kPumping, iBottomHz*kLFO, 4

          outs      (aSquare*kPanning)/54613, (aSquare*(1-kPanning))/54613
garvbsig  =         garvbsig+aSquare*irvbgain                   ; (IMPORTANT NOTICE)
          endin

; END OF INSTRUMENT 6 - SQUARE SIREN

          instr     7                                           ; F.M. NON-INTEGRAL RATIO

iModulator =         cpspch(p4)*29.9894
iCarrier  =         cpspch(p4)*1.71
iMdB      =         ampdb(100)
iCdB      =         ampdb(p5)
iPanning  =         p6
iCommand  =         p7
; REVERBERATION GAIN
irvbgain  =         p8                                          ; REVERB GAIN

          if (iCommand == 1) kgoto tone
          if (iCommand == 2) kgoto random
          if (iCommand == 3) kgoto ascending
          if (iCommand == 4) kgoto descending
          if (iCommand == 5) kgoto envelope

tone:
kPanning  =         iPanning
kMamp     =         iMdB
kCamp     =         iCdB
kMHz      =         iModulator
kCHz      =         iCarrier

          kgoto output

random:
kPanning  linseg    1, p3/3, 0.25, p3/3, 0.75, p3/3, 0
kMHz      =         iModulator
kCHz      =         iCarrier
kMamp     linseg    iMdB*1, p3/4, iMdB*0.75, p3/4, iMdB*0.9, p3/4, iMdB*0.75, p3/4, iMdB*1
kCamp     =         iCdB

          kgoto output

ascending:
kPanning  line      0, p3, 1
kMHz      expon     iModulator/2, p3, iModulator
kCHz      line      iCarrier/2, p3, iCarrier
kMamp     =         iMdB
kCamp     =         iCdB

          kgoto output

descending:
kPanning  line      1, p3, 0
kMHz      expon     iModulator, p3, iModulator/2
kCHz      line      iCarrier, p3, iCarrier/2
kMamp     =         iMdB
kCamp     =         iCdB

          kgoto output

envelope:
kPanning  linseg    0.5, p3/3, 0, p3/3, 1, p3/3, 0.5
kMHz      expseg    iModulator/2, p3*0.4, iModulator, p3*0.6, iModulator/2
kCHz      linseg    iCarrier/2, p3*0.25, iCarrier, p3*0.75, iCarrier/2
kMamp     linseg    iMdB*1, p3/2, iMdB*0.95, p3/2, iMdB*1
kCamp     =         iCdB

          kgoto output

output:
aModulator oscil     kMamp, kMHz, 1
aCarrier  oscil     kCamp, kCHz+aModulator, 1

          outs      (aCarrier*kPanning)/54613, (aCarrier*(1-kPanning))/54613

garvbsig  =         garvbsig+aCarrier*irvbgain                  ; (IMPORTANT NOTICE)
          endin

          instr     8

ihz1      =         1/p6
ihz2      =         1/p7
ihz3      =         1/p8
ihz4      =         1/p9
ihz5      =         1/p10
ihz6      =         1/p11

a1        soundin   "dl_break1.aif"
a1        =         a1*32768
asig      =         a1*p4
alp1      alpass    asig, p5, ihz1
alp2      alpass    alp1, (p5*0.909), ihz2
alp3      alpass    alp2, (p5*0.877), ihz3
alp4      alpass    alp3, (p5*0.768), ihz4
alp5      alpass    alp4, (p5*0.643), ihz5
alp6      alpass    alp5, (p5*0.531), ihz6
aenv      linen     alp6, 0.003, p3, 0.1

          outs      (a1*0.25)/54613, (aenv*0.75)/54613
          endin

          instr     13

irvbtime  =         p4

aEffect   reverb    garvbsig, irvbtime

; OUT COMMAND
          outs      aEffect/54613, aEffect/54613

garvbsig  =         0                                           ; (IMPORTANT NOTICE)
          endin
</CsInstruments>
<CsScore>
; GENERATION SUBROUTINE-5: EXPONENTIAL

; Level & point: lv. pi. lv. pi. lv. pi. lv. pi. lv. pi. lv. pi. lv. pi. lv. pi. lv. pi.
; funct.   start     reso.     gen.      Group-1             Group-2             Group-3             Group-4             Group-5             Group-6             Group-7             Group-8             Group-9
f 51 0 512 -5 1 512 2 0 1  ; ASCENDING SAWTOOTH (UN-NORMAL)
f 52 0 512 5 1 512 2 0 1  ; ASCENDING SAWTOOTH (NORMAL)
f 53 0 512 -5 2 512 1 0 2  ; DESCENDING SAWTOOTH (UN-NORMAL)
f 54 0 512 5 2 512 1 0 2  ; DESCENDING SAWTOOTH (NORMAL)
f 55 0 512 -5 1 256 1 0 2 256 2 0 1  ; SQUARE (UN-NORMAL)
f 56 0 512 5 1 256 1 0 2 256 2 0 1  ; SQUARE (NORMAL)
f 57 0 512 -5 0.0001 64 1 448 0.0001
; Gen5555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555
; GENERATING SUBROUTINE-7: LINEAR

; Level & point: lv. pi. lv. pi. lv. pi. lv. pi. lv. pi. lv. pi. lv. pi. lv. pi. lv. pi.
; funct.   start     reso.     gen.      Group-1             Group-2             Group-3             Group-4             Group-5             Group-6             Group-7             Group-8             Group-9
f 70 0 512 -7 1 256 1 0 1.498307077 256 1.498307077 0 1
f 71 0 512 -7 1 512 2 0 1  ; ASCENDING SAWTOOTH TRANSFER FUNCTION (INTERVAL ABOVE PREFERENCE)
f 72 0 512 7 1 512 2 0 1  ; DESCENDING SAWTOOTH TRANSFER FUNCTION (INTERVAL BELOW PREFERENCE)
f 73 0 512 -7 1 512 0 0 1  ; SAWTOOTH TRANSFER FUNCTION (INTERVAL ABOVE PREFERENCE)
f 74 0 512 7 1 512 0 0 1  ; SAWTOOTH TRANSFER FUNCTION (INTERVAL BELOW PREFERENCE)
f 75 0 512 -7 1 256 1 0 2 256 2 0 1  ; SWITCH TRANSFER FUNCTION (INTERVAL ABOVE PREFERENCE, 50% DUTY CYCLE)
f 76 0 512 7 1 256 1 0 2 256 2 0 1  ; SWITCH TRANSFER FUNCTION (INTERVAL BELOW PREFERENCE, 50% DUTY CYCLE)
f 77 0 512 -7 1 256 1 0 0 256 0 0 1  ; SWITCH TRANSFER FUNCTION (50% DUTY CYCLE)
f 78 0 512 7 0 256 0 0 1 256 1 0 0  ; SWITCH TRANSFER FUNCTION (50% DUTY CYCLE)
f 79 0 512 -7 0 256 1 256 0
f 80 0 512 -7 1 256 2 256 1
f 81 0 512 -7 1 512 1.498307077 0 1
; Gen7777777777777777777777777777777777777777777777777777777777777777777777777777777777777777777777777
; GENERATING SUBROUTINE-10:

; Funct.   start     reso.     gen. 1th       2nd       3rd       4th       5th       6th       7th       8         9         10        11        12        13        14        15        16        17        18        19        20        21        22        23        24        25        26        27        28        29        30        31        32        33        34        35        36        37        38        39        40        41        42        43        44        45        46        47        48        49        50        51        52        53        54        55        56        57        58        59        60        61        62        63        64   ; harmonics/wave form
; SINE WAVE & CLASSIC F.M. SYSTEM:
f 1 0 512 10 1  ; SINE WAVE
; Triangle wave System:
f 2 0 8192 10 1 0 0.1111 0 0.04 0 0.0204 0 0.0123 0 0.0083 0 0.0059 0 0.0044 0 0.0035 0 0.0028 0
    0.0023 0 0.0019 0 0.0016 0 0.0014 0 0.00119 0 0.00104 0 0.00092 0 0.00082 0 0.00073 0 0.00066 0
    0.00059 0 0.00054 0 0.00049 0 0.00045 0 00042 0 0.00038 0 0.00036 0 0.00033 0 0.00031 0 0.00029
    0 0.00027 0 0.00025 0  ; TRIANGLE WAVE (-12DB/OCT)
; Sawtooth wave System:
f 3 0 512 10 1 0.5 0.3333 0.25 0.2 0.1666 0.1429 0.125 0.1111 0.1 0.0909 0.0833 0.0769 0.0714 0.0667
    0.0625 0.0588 0.0556 0.0526 0.05 0.0476 0.0455 0.0435 0.0417 0.04 0.0385 0.0370 0.0357 0.0345
    0.0333 0.0323 0.03125 0.0303 0.0294 0.0286 0.0278 0.02703 0.0263 0.02564 0.025 0.0244 0.0238
    0.0233 0.02272 0.02222 0.02174 0.0218 0.02083 0.02041 0.02 0.01961 0.01923 0.01887 0.01852
    0.01818 0.01786 0.01754 0.01724 0.01695 0.01667 0.01639 0.01613 0.0159 0.01563  ; SAWTOOTH WAVE (6DB/OCT)
; Square wave System:
f 4 0 512 10 1 0 0.3333 0 0.2 0 0.1429 0 0.1111 0 0.0909 0 0.0769 0 0.0667 0 0.0588 0 0.0526 0
    0.0476 0 0.0435 0 0.04 0 0.0370 0 0.0345 0 0.0323 0 0.0303 0 0.0286 0 0.02703 0 0.02564 0 0.0244
    0 0.0233 0 0.02222 0 0.0218 0 0.02041 0 0.01961 0 0.01887 0 0.01818 0 0.01754 0 0.01695 0
    0.01639 0 0.0159 0  ; SQUARE WAVE (50:50 - 50% DUTY CYCLE)
; Pulse System:
f 101 0 512 10 1 0.5 0.3333 0.25 0.2 0.1666 0.1429 0.125 0.1111 0 0.0909 0.0833 0.0769 0.0714 0.0667
    0.0625 0.0588 0.0556 0.0526 0 0.0476 0.0455 0.0435 0.0417 0.04 0.0385 0.0370 0.0357 0.0345 0
    0.0323 0.03125 0.0303 0.0294 0.0286 0.0278 0.02703 0.0263 0.02564 0 0.0244 0.0238 0.0233 0.02272
    0.02222 0.02174 0.0218 0.02083 0.02041 0 0.01961 0.01923 0.01887 0.01852 0.01818 0.01786 0.01754
    0.01724 0.01695 0 0.01639 0.01613 0.0159 0.01563  ; PULSE WAVE (9:10 - 90% DUTY CYCLE)
f 102 0 512 10 1 0.5 0.3333 0.25 0.2 0.1666 0.1429 0.125 0 0.1 0.0909 0.0833 0.0769 0.0714 0.0667
    0.0625 0.0588 0 0.0526 0.05 0.0476 0.0455 0.0435 0.0417 0.04 0.0385 0 0.0357 0.0345 0.0333
    0.0323 0.03125 0.0303 0.0294 0.0286 0 0.02703 0.0263 0.02564 0.025 0.0244 0.0238 0.0233 0.02272
    0 0.02174 0.0218 0.02083 0.02041 0.02 0.01961 0.01923 0.01887 0 0.01818 0.01786 0.01754 0.01724
    0.01695 0.01667 0.01639 0.01613 0 0.01563  ; PULSE WAVE (8:9 - 88.89% DUTY CYCLE)
f 103 0 512 10 1 0.5 0.3333 0.25 0.2 0.1666 0.1429 0 0.1111 0.1 0.0909 0.0833 0.0769 0.0714 0.0667 0
    0.0588 0.0556 0.0526 0.05 0.0476 0.0455 0.0435 0 0.04 0.0385 0.0370 0.0357 0.0345 0.0333 0.0323
    0 0.0303 0.0294 0.0286 0.0278 0.02703 0.0263 0.02564 0 0.0244 0.0238 0.0233 0.02272 0.02222
    0.02174 0.0218 0 0.02041 0.02 0.01961 0.01923 0.01887 0.01852 0.01818 0 0.01754 0.01724 0.01695
    0.01667 0.01639 0.01613 0.0159 0  ; PULSE WAVE (7:8 - 87.50% DUTY CYCLE)
f 104 0 512 10 1 0.5 0.3333 0.25 0.2 0.1666 0 0.125 0.1111 0.1 0.0909 0.0833 0.0769 0 0.0667 0.0625
    0.0588 0.0556 0.0526 0.05 0 0.0455 0.0435 0.0417 0.04 0.0385 0.0370 0 0.0345 0.0333 0.0323
    0.03125 0.0303 0.0294 0 0.0278 0.02703 0.0263 0.02564 0.025 0.0244 0 0.0233 0.02272 0.02222
    0.02174 0.0218 0.02083 0 0.02 0.01961 0.01923 0.01887 0.01852 0.01818 0 0.01754 0.01724 0.01695
    0.01667 0.01639 0.01613 0 0.01563  ; PULSE WAVE (6:7 - 85.71% DUTY CYCLE)
f 105 0 512 10 1 0.5 0.3333 0.25 0.2 0 0.1429 0.125 0.1111 0.1 0.0909 0 0.0769 0.0714 0.0667 0.0625
    0.0588 0 0.0526 0.05 0.0476 0.0455 0.0435 0 0.04 0.0385 0.0370 0.0357 0.0345 0 0.0323 0.03125
    0.0303 0.0294 0.0286 0 0.02703 0.0263 0.02564 0.025 0.0244 0 0.0233 0.02272 0.02222 0.02174
    0.0218 0 0.02041 0.02 0.01961 0.01923 0.01887 0 0.01818 0.01786 0.01754 0.01724 0.01695 0
    0.01639 0.01613 0.0159 0.01563  ; PULSE WAVE (5:6 - 83.33% DUTY CYCLE)
f 106 0 512 10 1 0.5 0.3333 0.25 0 0.1666 0.1429 0.125 0.1111 0 0.0909 0.0833 0.0769 0.0714 0 0.0625
    0.0588 0.0556 0.0526 0 0.0476 0.0455 0.0435 0.0417 0 0.0385 0.0370 0.0357 0.0345 0 0.0323
    0.03125 0.0303 0.0294 0 0.0278 0.02703 0.0263 0.02564 0 0.0244 0.0238 0.0233 0.02272 0 0.02174
    0.0218 0.02083 0.02041 0 0.01961 0.01923 0.01887 0.01852 0 0.01786 0.01754 0.01724 0.01695 0
    0.01639 0.01613 0.0159 0.01563  ; PULSE WAVE (4:5 - 80% DUTY CYCLE)
f 107 0 512 10 1 0.5 0.3333 0 0.2 0.1666 0.1429 0 0.1111 0.1 0.0909 0 0.0769 0.0714 0.0667 0 0.0588
    0.0556 0.0526 0 0.0476 0.0455 0.0435 0 0.04 0.0385 0.0370 0 0.0345 0.0333 0.0323 0 0.0303 0.0294
    0.0286 0 0.02703 0.0263 0.02564 0 0.0244 0.0238 0.0233 0 0.02222 0.02174 0.0218 0 0.02041 0.02
    0.01961 0 0.01887 0.01852 0.01818 0 0.01754 0.01724 0.01695 0 0.01639 0.01613 0.0159 0  ; PULSE WAVE (3:4 - 75% DUTY CYCLE)
f 108 0 512 10 1 0.5 0 0.25 0.2 0 0.1429 0.125 0 0.1 0.0909 0 0.0769 0.0714 0 0.0625 0.0588 0 0.0526
    0.05 0 0.0455 0.0435 0 0.04 0.0385 0 0.0357 0.0345 0 0.0323 0.03125 0 0.0294 0.0286 0 0.02703
    0.0263 0 0.025 0.0244 0 0.0233 0.02272 0 0.02174 0.0218 0 0.02041 0.02 0 0.01923 0.01887 0
    0.01818 0.01786 0 0.01724 0.01695 0 0.01639 0.01613 0 0.01563  ; PULSE WAVE (2:3 - 66.67% DUTY CYCLE)
f 109 0 512 10 1 0.5 0 0.25 0 0.1666 0.1429 0 0.1111 0 0.0909 0.0833 0 0.0714 0 0.0625 0.0588 0
    0.0526 0 0.0476 0.0455 0 0.0417 0 0.0385 0.0370 0 0.0345 0 0.0323 0.03125 0 0.0294 0 0.0278
    0.02703 0 0.02564 0 0.0244 0.0238 0 0.02272 0 0.02174 0.0218 0 0.02041 0 0.01961 0.01923 0
    0.01852 0 0.01786 0.01754 0 0.01695 0 0.01639 0.01613 0 0.01563  ; PULSE WAVE (THE 3RD & 5TH OF EACH 5 HARMONICS MISSING)
f 110 0 512 10 1 0 0.3333 0.25 0 0.1666 0 0.125 0.1111 0 0.0909 0 0.0769 0.0714 0 0.0625 0 0.0556
    0.0526 0 0.0476 0 0.0435 0.0417 0 0.0385 0 0.0357 0.0345 0 0.0323 0 0.0303 0.0294 0 0.0278 0
    0.0263 0.02564 0 0.0244 0 0.0233 0.02272 0 0.02174 0 0.02083 0.02041 0 0.01961 0 0.01887 0.01852
    0 0.01786 0 0.01724 0.01695 0 0.01639 0 0.0159 0.01563  ; PULSE WAVE (THE 2ND & 5TH OF EACH 5 HARMONICS MISSING)
f 111 0 512 10 0 0.5 0.3333 0.25 0.2 0.1666 0.1429 0.125 0.1111 0.1 0 0.0833 0.0769 0.0714 0.0667
    0.0625 0.0588 0.0556 0.0526 0.05 0.0476 0 0.0435 0.0417 0.04 0.0385 0.0370 0.0357 0.0345 0.0333
    0 0.03125 0 0.0294 0.0286 0.0278 0.02703 0.0263 0.02564 0.025 0.0244 0.0238 0.0233 0 0.02222
    0.02174 0.0218 0.02083 0.02041 0.02 0.01961 0.01923 0.01887 0.01852 0 0.01786 0.01754 0.01724
    0.01695 0.01667 0.01639 0.01613 0.0159 0.01563  ; PULSE WAVE (10:11 - 90.91% DUTY CYCLE)
f 112 0 512 10 1 0.5 0.3333 0.25 0.2 0.1666 0.1429 0.125 0.1111 0.1 0.0909 0.0833 0 0.0714 0.0667
    0.0625 0.0588 0.0556 0.0526 0.05 0.0476 0.0455 0.0435 0.0417 0.04 0 0.0370 0.0357 0.0345 0.0333
    0.0323 0.03125 0.0303 0.0294 0.0286 0.0278 0.02703 0.0263 0 0.025 0.0244 0.0238 0.0233 0.02272
    0.02222 0.02174 0.0218 0.02083 0.02041 0.02 0.01961 0 0.01887 0.01852 0.01818 0.01786 0.01754
    0.01724 0.01695 0.01667 0.01639 0.01613 0.0159 0.01563  ; PULSE WAVE (12:13 - 92.31% DUTY CYCLE)
; Gen1010101010110101010101010101010101010101010101010101010101010101010101010101010101010101010101010

; GENERAL CONTROL - REVERBERATION
; p1       p2        p3        p4
; INS STRT DUR  REVERBTIME
i 13  0    32.5 0.5

; INSTRUMENT-1
; P1       p2        p3        p4        p5        p6        ;gain
i 1 0 32 6.00 70 0.08
; end at 32

; GENERAL CONTROL - REVERBERATION
; p1       p2        p3        p4
; INS STRT DUR REVERBTIME
i 13  32   34  1.5

; INSTRUMENT-2
; P1       p2        p3        p4        p5        p6
; 1/3 NOTE: 1
i 2 32      0.3333 10.00 56 0 0.15
i 2 32.3333 0.3333 <     <  < .
i 2 32.6667 0.3333 11.01 <  1 .

i 2 33      0.3333 10.04 < 0 .
i 2 33.3333 0.3333 <     < < .
i 2 33.6667 0.3333 11.05 < 1 .

i 2 34      0.3333 10.01 < 0 .
i 2 34.3333 0.3333 <     < < .
i 2 34.6667 0.3333 11.02 < 1 .

i 2 35      0.3333 10.05 <  0 .
i 2 35.3333 0.3333 <     <  < .
i 2 35.6667 0.3333 11.06 <  1 .
i 2 36      0.3333 10.07 64 0 .
i 2 36.3333 0.3333 <     <  < .
i 2 36.6667 0.3333 11.08 <  1 .

i 2 37      0.3333 10.09 < 0 .
i 2 37.3333 0.3333 <     < < .
i 2 37.6667 0.3333 11.10 < 1 .

i 2 38      0.3333 10.06 < 0 .
i 2 38.3333 0.3333 <     < < .
i 2 38.6667 0.3333 11.07 < 1 .

i 2 39      0.3333 10.10 <  0 .
i 2 39.3333 0.3333 <     <  < .
i 2 39.6667 0.3333 9.11  <  1 .
i 2 40      0.3333 10.00 72 0 .
i 2 40.3333 0.3333 <     <  < .
i 2 40.6667 0.3333 11.01 <  1 .

i 2 41      0.3333 10.04 < 0 .
i 2 41.3333 0.3333 <     < < .
i 2 41.6667 0.3333 11.05 < 1 .

i 2 42      0.3333 10.01 < 0 .
i 2 42.3333 0.3333 <     < < .
i 2 42.6667 0.3333 11.02 < 1 .

i 2 43      0.3333 10.05 <  0 .
i 2 43.3333 0.3333 <     <  < .
i 2 43.6667 0.3333 11.06 <  1 .
i 2 44      0.3333 10.07 64 0 .
i 2 44.3333 0.3333 <     <  < .
i 2 44.6667 0.3333 11.08 <  1 .

i 2 45      0.3333 10.09 < 0 .
i 2 45.3333 0.3333 <     < < .
i 2 45.6667 0.3333 11.10 < 1 .

i 2 46      0.3333 10.06 < 0 .
i 2 46.3333 0.3333 <     < < .
i 2 46.6667 0.3333 11.07 < 1 .

i 2 47      0.3333 10.10 <  0 .
i 2 47.3333 0.3333 <     <  < .
i 2 47.6667 0.3333 9.11  <  1 .
i 2 48      0.3333 10.00 72 0 .
i 2 48.3333 0.3333 <     <  < .
i 2 48.6667 0.3333 11.01 <  1 .

i 2 49      0.3333 10.04 < 0 .
i 2 49.3333 0.3333 <     < < .
i 2 49.6667 0.3333 11.05 < 1 .

i 2 50      0.3333 10.01 < 0 .
i 2 50.3333 0.3333 <     < < .
i 2 50.6667 0.3333 11.02 < 1 .

i 2 51      0.3333 10.05 <  0 .
i 2 51.3333 0.3333 <     <  < .
i 2 51.6667 0.3333 11.06 <  1 .
i 2 52      0.3333 10.07 64 0 .
i 2 52.3333 0.3333 <     <  < .
i 2 52.6667 0.3333 11.08 <  1 .

i 2 53      0.3333 10.09 < 0 .
i 2 53.3333 0.3333 <     < < .
i 2 53.6667 0.3333 11.10 < 1 .

i 2 54      0.3333 10.06 < 0 .
i 2 54.3333 0.3333 <     < < .
i 2 54.6667 0.3333 11.07 < 1 .

i 2 55      0.3333 10.10 <  0 .
i 2 55.3333 0.3333 <     <  < .
i 2 55.6667 0.3333 9.11  <  1 .
i 2 56      0.3333 10.00 72 0 .
i 2 56.3333 0.3333 <     <  < .
i 2 56.6667 0.3333 11.01 <  1 .

i 2 57      0.3333 10.04 < 0 .
i 2 57.3333 0.3333 <     < < .
i 2 57.6667 0.3333 11.05 < 1 .

i 2 58      0.3333 10.01 < 0 .
i 2 58.3333 0.3333 <     < < .
i 2 58.6667 0.3333 11.02 < 1 .

i 2 59      0.3333 10.05 <  0 .
i 2 59.3333 0.3333 <     <  < .
i 2 59.6667 0.3333 11.06 <  1 .
i 2 60      0.3333 10.07 64 0 .
i 2 60.3333 0.3333 <     <  < .
i 2 60.6667 0.3333 11.08 <  1 .

i 2 61      0.3333 10.09 < 0 .
i 2 61.3333 0.3333 <     < < .
i 2 61.6667 0.3333 11.10 < 1 .

i 2 62      0.3333 10.06 < 0 0.15
i 2 62.3333 0.3333 <     < < <
i 2 62.6667 0.3333 11.07 < 1 <

i 2 63      0.3333 10.10 <  0 <
i 2 63.3333 0.3333 <     <  < <
i 2 63.6667 0.3333 9.11  56 1 0.3

; 1/4 NOTE: 2
i 2 36    0.25 10.00 56 1 .
i 2 36.25 0.25 <     <  < .
i 2 36.5  0.25 <     <  < .
i 2 36.75 0.25 11.01 <  0 .

i 2 37    0.25 10.04 < 1 .
i 2 37.25 0.25 <     < < .
i 2 37.5  0.25 <     < < .
i 2 37.75 0.25 11.05 < 0 .

i 2 38    0.25 10.01 < 1 .
i 2 38.25 0.25 <     < < .
i 2 38.5  0.25 <     < < .
i 2 38.75 0.25 11.02 < 0 .

i 2 39    0.25 10.05 <  1 .
i 2 39.25 0.25 <     <  < .
i 2 39.5  0.25 <     <  < .
i 2 39.75 0.25 11.06 <  0 .
i 2 40    0.25 10.07 64 1 .
i 2 40.25 0.25 <     <  < .
i 2 40.5  0.25 <     <  < .
i 2 40.75 0.25 11.08 <  0 .

i 2 41    0.25 10.09 < 1 .
i 2 41.25 0.25 <     < < .
i 2 41.5  0.25 <     < < .
i 2 41.75 0.25 11.10 < 0 .

i 2 42    0.25 10.06 < 1 .
i 2 42.25 0.25 <     < < .
i 2 42.5  0.25 <     < < .
i 2 42.75 0.25 11.07 < 0 .

i 2 43    0.25 10.10 <  1 .
i 2 43.25 0.25 <     <  < .
i 2 43.5  0.25 <     <  < .
i 2 43.75 0.25 9.11  <  0 .
i 2 44    0.25 10.00 72 1 .
i 2 44.25 0.25 <     <  < .
i 2 44.5  0.25 <     <  < .
i 2 44.75 0.25 11.01 <  0 .

i 2 45    0.25 10.04 < 1 .
i 2 45.25 0.25 <     < < .
i 2 45.5  0.25 <     < < .
i 2 45.75 0.25 11.05 < 0 .

i 2 46    0.25 10.01 < 1 .
i 2 46.25 0.25 <     < < .
i 2 46.5  0.25 <     < < .
i 2 46.75 0.25 11.02 < 0 .

i 2 47    0.25 10.05 <  1 .
i 2 47.25 0.25 <     <  < .
i 2 47.5  0.25 <     <  < .
i 2 47.75 0.25 11.06 <  0 .
i 2 48    0.25 10.07 64 1 .
i 2 48.25 0.25 <     <  < .
i 2 48.5  0.25 <     <  < .
i 2 48.75 0.25 11.08 <  0 .

i 2 49    0.25 10.09 < 1 .
i 2 49.25 0.25 <     < < .
i 2 49.5  0.25 <     < < .
i 2 49.75 0.25 11.10 < 0 .

i 2 50    0.25 10.06 < 1 .
i 2 50.25 0.25 <     < < .
i 2 50.5  0.25 <     < < .
i 2 50.75 0.25 11.07 < 0 .

i 2 51    0.25 10.10 <  1 .
i 2 51.25 0.25 <     <  < .
i 2 51.5  0.25 <     <  < .
i 2 51.75 0.25 9.11  <  0 .
i 2 52    0.25 10.00 72 1 .
i 2 52.25 0.25 <     <  < .
i 2 52.5  0.25 <     <  < .
i 2 52.75 0.25 11.01 <  0 .

i 2 53    0.25 10.04 < 1 .
i 2 53.25 0.25 <     < < .
i 2 53.5  0.25 <     < < .
i 2 53.75 0.25 11.05 < 0 .

i 2 54    0.25 10.01 < 1 .
i 2 54.25 0.25 <     < < .
i 2 54.5  0.25 <     < < .
i 2 54.75 0.25 11.02 < 0 .

i 2 55    0.25 10.05 <  1 .
i 2 55.25 0.25 <     <  < .
i 2 55.5  0.25 <     <  < .
i 2 55.75 0.25 11.06 <  0 .
i 2 56    0.25 10.07 64 1 .
i 2 56.25 0.25 <     <  < .
i 2 56.5  0.25 <     <  < .
i 2 56.75 0.25 11.08 <  0 .

i 2 57    0.25 10.09 < 1 .
i 2 57.25 0.25 <     < < .
i 2 57.5  0.25 <     < < .
i 2 57.75 0.25 11.10 < 0 .

i 2 58    0.25 10.06 < 1 .
i 2 58.25 0.25 <     < < .
i 2 58.5  0.25 <     < < .
i 2 58.75 0.25 11.07 < 0 .

i 2 59    0.25 10.10 <  1 .
i 2 59.25 0.25 <     <  < .
i 2 59.5  0.25 <     <  < .
i 2 59.75 0.25 9.11  <  0 .
i 2 60    0.25 10.00 72 1 .
i 2 60.25 0.25 <     <  < .
i 2 60.5  0.25 <     <  < .
i 2 60.75 0.25 11.01 <  0 .

i 2 61    0.25 10.04 < 1 .
i 2 61.25 0.25 <     < < .
i 2 61.5  0.25 <     < < .
i 2 61.75 0.25 11.05 < 0 .

i 2 62    0.25 10.01 < 1 0.15
i 2 62.25 0.25 <     < < <
i 2 62.5  0.25 <     < < <
i 2 62.75 0.25 11.02 < 0 <

i 2 63    0.25 10.05 <  1 <
i 2 63.25 0.25 <     <  < <
i 2 63.5  0.25 <     <  < <
i 2 63.75 0.25 11.06 56 0 0.3

; 1/5 NOTE: 3
i 2 40 0.2 12.01 56 0 0.15
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   11.00 <  1 .

i 2 41 0.2 12.05 < 0 .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   11.04 < 1 .

i 2 42 0.2 12.02 < 0 .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   11.01 < 1 .

i 2 43 0.2 12.06 <  0 .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   11.05 <  1 .
i 2 44 0.2 12.08 64 0 .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   11.07 <  1 .

i 2 45 0.2 12.10 < 0 .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   11.19 < 1 .

i 2 46 0.2 12.07 < 0 .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   11.06 < 1 .

i 2 47 0.2 10.11 <  0 .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   11.10 <  1 .
i 2 48 0.2 12.01 72 0 .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   11.00 <  1 .

i 2 49 0.2 12.05 < 0 .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   11.04 < 1 .

i 2 50 0.2 12.02 < 0 .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   11.01 < 1 .

i 2 51 0.2 12.06 <  0 .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   11.05 <  1 .
i 2 52 0.2 12.08 64 0 .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   11.07 <  1 .

i 2 53 0.2 12.10 < 0 .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   11.19 < 1 .

i 2 54 0.2 12.07 < 0 .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   11.06 < 1 .

i 2 55 0.2 10.11 <  0 .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   11.10 <  1 .
i 2 56 0.2 12.01 72 0 .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   11.00 <  1 .

i 2 57 0.2 12.05 < 0 .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   11.04 < 1 .

i 2 58 0.2 12.02 < 0 .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   11.01 < 1 .

i 2 59 0.2 12.06 <  0 .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   11.05 <  1 .
i 2 60 0.2 12.08 64 0 .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   11.07 <  1 .

i 2 61 0.2 12.10 < 0 .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   11.19 < 1 .

i 2 62 0.2 12.07 < 0 0.15
i 2 +  .   <     < < <
i 2 +  .   <     < < <
i 2 +  .   <     < < <
i 2 +  .   11.06 < 1 <

i 2 63 0.2 10.11 <  0 <
i 2 +  .   <     <  < <
i 2 +  .   <     <  < <
i 2 +  .   <     <  < <
i 2 +  .   11.10 56 1 0.3

; 1/6 NOTE: 4
i 2 44      0.1667 12.01 56 1 0.15
i 2 44.1667 .      <     <  < .
i 2 44.3333 .      <     <  < .
i 2 44.5    .      <     <  < .
i 2 44.6667 .      <     <  < .
i 2 44.8333 .      11.00 <  0 .

i 2 45      0.1667 12.05 < 1 .
i 2 45.1667 .      <     < < .
i 2 45.3333 .      <     < < .
i 2 45.5    .      <     < < .
i 2 45.6667 .      <     < < .
i 2 45.8333 .      11.04 < 0 .

i 2 46      0.1667 12.02 < 1 .
i 2 46.1667 .      <     < < .
i 2 46.3333 .      <     < < .
i 2 46.5    .      <     < < .
i 2 46.6667 .      <     < < .
i 2 46.8333 .      11.01 < 0 .

i 2 47      0.1667 12.06 <  1 .
i 2 47.1667 .      <     <  < .
i 2 47.3333 .      <     <  < .
i 2 47.5    .      <     <  < .
i 2 47.6667 .      <     <  < .
i 2 47.8333 .      11.05 <  0 .
i 2 48      0.1667 12.08 64 1 .
i 2 48.1667 .      <     <  < .
i 2 48.3333 .      <     <  < .
i 2 48.5    .      <     <  < .
i 2 48.6667 .      <     <  < .
i 2 48.8333 .      11.07 <  0 .

i 2 49      0.1667 12.10 < 1 .
i 2 49.1667 .      <     < < .
i 2 49.3333 .      <     < < .
i 2 49.5    .      <     < < .
i 2 49.6667 .      <     < < .
i 2 49.8333 .      11.19 < 0 .

i 2 50      0.1667 12.07 < 1 .
i 2 50.1667 .      <     < < .
i 2 50.3333 .      <     < < .
i 2 50.5    .      <     < < .
i 2 50.6667 .      <     < < .
i 2 50.8333 .      11.06 < 0 .

i 2 51      0.2    10.11 <  1 .
i 2 51.1667 .      <     <  < .
i 2 51.3333 .      <     <  < .
i 2 51.5    .      <     <  < .
i 2 51.6667 .      <     <  < .
i 2 51.8333 .      11.10 <  0 .
i 2 52      0.1667 12.01 72 1 .
i 2 52.1667 .      <     <  < .
i 2 52.3333 .      <     <  < .
i 2 52.5    .      <     <  < .
i 2 52.6667 .      <     <  < .
i 2 52.8333 .      11.00 <  0 .

i 2 53      0.1667 12.05 < 1 .
i 2 53.1667 .      <     < < .
i 2 53.3333 .      <     < < .
i 2 53.5    .      <     < < .
i 2 53.6667 .      <     < < .
i 2 53.8333 .      11.04 < 0 .

i 2 54      0.1667 12.02 < 1 .
i 2 54.1667 .      <     < < .
i 2 54.3333 .      <     < < .
i 2 54.5    .      <     < < .
i 2 54.6667 .      <     < < .
i 2 54.8333 .      11.01 < 0 .

i 2 55      0.1667 12.06 <  1 .
i 2 55.1667 .      <     <  < .
i 2 55.3333 .      <     <  < .
i 2 55.5    .      <     <  < .
i 2 55.6667 .      <     <  < .
i 2 55.8333 .      11.05 <  0 .
i 2 56      0.1667 12.08 64 1 .
i 2 56.1667 .      <     <  < .
i 2 56.3333 .      <     <  < .
i 2 56.5    .      <     <  < .
i 2 56.6667 .      <     <  < .
i 2 56.8333 .      11.07 <  0 .

i 2 57      0.1667 12.10 < 1 .
i 2 57.1667 .      <     < < .
i 2 57.3333 .      <     < < .
i 2 57.5    .      <     < < .
i 2 57.6667 .      <     < < .
i 2 57.8333 .      11.19 < 0 .

i 2 58      0.1667 12.07 < 1 .
i 2 58.1667 .      <     < < .
i 2 58.3333 .      <     < < .
i 2 58.5    .      <     < < .
i 2 58.6667 .      <     < < .
i 2 58.8333 .      11.06 < 0 .

i 2 59      0.2    10.11 <  1 .
i 2 59.1667 .      <     <  < .
i 2 59.3333 .      <     <  < .
i 2 59.5    .      <     <  < .
i 2 59.6667 .      <     <  < .
i 2 59.8333 .      11.10 <  0 .
i 2 60      0.1667 12.01 72 1 .
i 2 60.1667 .      <     <  < .
i 2 60.3333 .      <     <  < .
i 2 60.5    .      <     <  < .
i 2 60.6667 .      <     <  < .
i 2 60.8333 .      11.00 <  0 .

i 2 61      0.1667 12.05 < 1 .
i 2 61.1667 .      <     < < .
i 2 61.3333 .      <     < < .
i 2 61.5    .      <     < < .
i 2 61.6667 .      <     < < .
i 2 61.8333 .      11.04 < 0 .

i 2 62      0.1667 12.02 < 1 0.15
i 2 62.1667 .      <     < < <
i 2 62.3333 .      <     < < <
i 2 62.5    .      <     < < <
i 2 62.6667 .      <     < < <
i 2 62.8333 .      11.01 < 0 <

i 2 63      0.1667 12.06 <  1 <
i 2 63.1667 .      <     <  < <
i 2 63.3333 .      <     <  < <
i 2 63.5    .      <     <  < <
i 2 63.6667 .      <     <  < <
i 2 63.8333 .      11.05 56 0 0.3

; 1/7 NOTE: 5
i 2 48      0.1429 9.00  56 0 0.15
i 2 48.1429 .      <     <  < .
i 2 48.2857 .      <     <  < .
i 2 48.4286 .      10.01 <  < .
i 2 48.5714 .      <     <  < .
i 2 48.7143 .      <     <  < .
i 2 48.8571 .      7.11  <  1 .

i 2 49      0.1429 8.08 < 0 .
i 2 49.1429 .      <    < < .
i 2 49.2857 .      <    < < .
i 2 49.4286 .      9.09 < < .
i 2 49.5714 .      <    < < .
i 2 49.7143 .      <    < < .
i 2 49.8571 .      7.07 < 1 .

i 2 50      0.1429 9.02  < 0 .
i 2 50.1429 .      <     < < .
i 2 50.2857 .      <     < < .
i 2 50.4286 .      10.03 < < .
i 2 50.5714 .      <     < < .
i 2 50.7143 .      <     < < .
i 2 50.8571 .      8.01  < 1 .

i 2 51      0.1429 8.11  <  0 .
i 2 51.1429 .      <     <  < .
i 2 51.2857 .      <     <  < .
i 2 51.4286 .      10.00 <  < .
i 2 51.5714 .      <     <  < .
i 2 51.7143 .      <     <  < .
i 2 51.8571 .      7.10  <  1 .
i 2 52      0.1429 9.04  <  0 .
i 2 52.1429 .      <     <  < .
i 2 52.2857 .      <     <  < .
i 2 52.4286 .      10.05 64 < .
i 2 52.5714 .      <     <  < .
i 2 52.7143 .      <     <  < .
i 2 52.8571 .      8.03  <  1 .

i 2 53      0.1429 9.01  <  0 .
i 2 53.1429 .      <     <  < .
i 2 53.2857 .      <     <  < .
i 2 53.4286 .      10.02 72 < .
i 2 53.5714 .      <     <  < .
i 2 53.7143 .      <     <  < .
i 2 53.8571 .      8.00  <  1 .

i 2 54      0.1429 9.05  <  0 .
i 2 54.1429 .      <     <  < .
i 2 54.2857 .      <     <  < .
i 2 54.4286 .      10.06 64 < .
i 2 54.5714 .      <     <  < .
i 2 54.7143 .      <     <  < .
i 2 54.8571 .      8.04  <  1 .

i 2 55      0.1429 8.10  <  0 .
i 2 55.1429 .      <     <  < .
i 2 55.2857 .      <     <  < .
i 2 55.4286 .      9.11  <  < .
i 2 55.5714 .      <     <  < .
i 2 55.7143 .      <     <  < .
i 2 55.8571 .      7.09  <  1 .
i 2 56      0.1429 9.00  <  0 .
i 2 56.1429 .      <     <  < .
i 2 56.2857 .      <     <  < .
i 2 56.4286 .      10.01 72 < .
i 2 56.5714 .      <     <  < .
i 2 56.7143 .      <     <  < .
i 2 56.8571 .      7.11  <  1 .

i 2 57      0.1429 8.08 < 0 .
i 2 57.1429 .      <    < < .
i 2 57.2857 .      <    < < .
i 2 57.4286 .      9.09 < < .
i 2 57.5714 .      <    < < .
i 2 57.7143 .      <    < < .
i 2 57.8571 .      7.07 < 1 .

i 2 58      0.1429 9.02  <  0 .
i 2 58.1429 .      <     <  < .
i 2 58.2857 .      <     <  < .
i 2 58.4286 .      10.03 64 < .
i 2 58.5714 .      <     <  < .
i 2 58.7143 .      <     <  < .
i 2 58.8571 .      8.01  <  1 .

i 2 59      0.1429 8.11  <  0 .
i 2 59.1429 .      <     <  < .
i 2 59.2857 .      <     <  < .
i 2 59.4286 .      10.00 <  < .
i 2 59.5714 .      <     <  < .
i 2 59.7143 .      <     <  < .
i 2 59.8571 .      7.10  <  1 .
i 2 60      0.1429 9.04  <  0 .
i 2 60.1429 .      <     <  < .
i 2 60.2857 .      <     <  < .
i 2 60.4286 .      10.05 72 < .
i 2 60.5714 .      <     <  < .
i 2 60.7143 .      <     <  < .
i 2 60.8571 .      8.03  <  1 .

i 2 61      0.1429 9.01  <  0 .
i 2 61.1429 .      <     <  < .
i 2 61.2857 .      <     <  < .
i 2 61.4286 .      10.02 64 < .
i 2 61.5714 .      <     <  < .
i 2 61.7143 .      <     <  < .
i 2 61.8571 .      8.00  <  1 .

i 2 62      0.1429 9.05  <  0 0.15
i 2 62.1429 .      <     <  < <
i 2 62.2857 .      <     <  < <
i 2 62.4286 .      10.06 72 < <
i 2 62.5714 .      <     <  < <
i 2 62.7143 .      <     <  < <
i 2 62.8571 .      8.04  <  1 <

i 2 63      0.1429 8.10 <  0 <
i 2 63.1429 .      <    <  < <
i 2 63.2857 .      <    <  < <
i 2 63.4286 .      9.11 <  < <
i 2 63.5714 .      <    <  < <
i 2 63.7143 .      <    <  < <
i 2 63.8571 .      7.09 56 1 0.3

; 1/8 NOTE: 6
i 2 52 0.125 9.00  56 1 .
i 2 +  .     <     <  < .
i 2 +  .     <     <  < .
i 2 +  .     10.01 <  < .
i 2 +  .     <     <  < .
i 2 +  .     <     <  < .
i 2 +  .     <     <  < .
i 2 +  .     7.11  <  0 .

i 2 53 . 8.08 < 1 .
i 2 +  . <    < < .
i 2 +  . <    < < .
i 2 +  . <    < < .
i 2 +  . 9.09 < < .
i 2 +  . <    < < .
i 2 +  . <    < < .
i 2 +  . 7.07 < 0 .

i 2 54 . 9.02  < 1 .
i 2 +  . <     < < .
i 2 +  . <     < < .
i 2 +  . 10.03 < < .
i 2 +  . <     < < .
i 2 +  . <     < < .
i 2 +  . <     < < .
i 2 +  . 8.01  < 0 .

i 2 55 . 8.11  <  1 .
i 2 +  . <     <  < .
i 2 +  . <     <  < .
i 2 +  . <     <  < .
i 2 +  . 10.00 <  < .
i 2 +  . <     <  < .
i 2 +  . <     <  < .
i 2 +  . 7.10  <  0 .
i 2 56 . 9.04  64 1 .
i 2 +  . <     <  < .
i 2 +  . <     <  < .
i 2 +  . 10.05 <  < .
i 2 +  . <     <  < .
i 2 +  . <     <  < .
i 2 +  . <     <  < .
i 2 +  . 8.03  <  0 .

i 2 57 . 9.01  <  1 .
i 2 +  . <     <  < .
i 2 +  . <     <  < .
i 2 +  . <     <  < .
i 2 +  . 10.02 72 < .
i 2 +  . <     <  < .
i 2 +  . <     <  < .
i 2 +  . 8.00  <  0 .

i 2 58 . 9.05  < 1 .
i 2 +  . <     < < .
i 2 +  . <     < < .
i 2 +  . 10.06 < < .
i 2 +  . <     < < .
i 2 +  . <     < < .
i 2 +  . <     < < .
i 2 +  . 8.04  < 0 .

i 2 59 .     8.10  <  1 .
i 2 +  .     <     <  < .
i 2 +  .     <     <  < .
i 2 +  .     <     <  < .
i 2 +  .     9.11  64 < .
i 2 +  .     <     <  < .
i 2 +  .     <     <  < .
i 2 +  .     7.09  <  0 .
i 2 60 0.125 9.00  <  1 .
i 2 +  .     <     <  < .
i 2 +  .     <     <  < .
i 2 +  .     10.01 <  < .
i 2 +  .     <     <  < .
i 2 +  .     <     <  < .
i 2 +  .     <     <  < .
i 2 +  .     7.11  <  0 .

i 2 61 . 8.08 <  1 .
i 2 +  . <    <  < .
i 2 +  . <    <  < .
i 2 +  . <    <  < .
i 2 +  . 9.09 72 < .
i 2 +  . <    <  < .
i 2 +  . <    <  < .
i 2 +  . 7.07 <  0 .

i 2 62 . 9.02  < 1 0.15
i 2 +  . <     < < <
i 2 +  . <     < < <
i 2 +  . 10.03 < < <
i 2 +  . <     < < <
i 2 +  . <     < < <
i 2 +  . <     < < <
i 2 +  . 8.01  < 0 <

i 2 63 . 8.11  64 1 <
i 2 +  . <     <  < <
i 2 +  . <     <  < <
i 2 +  . <     <  < <
i 2 +  . 10.00 <  < <
i 2 +  . <     <  < <
i 2 +  . <     <  < <
i 2 +  . 7.10  56 0 0.3

; 1/9 NOTE: 7
i 2 56      0.1111 12.03 56 0   0.15
i 2 56.1111 .      13.01 <  0.5 .
i 2 56.2222 .      11.05 <  0.9 .
i 2 56.3333 .      10.06 <  0.2 .
i 2 56.4444 .      9.02  <  0.7 .
i 2 56.5555 .      10.08 <  0.4 .
i 2 56.6666 .      12.11 <  0.3 .
i 2 56.7777 .      10.04 <  0.8 .
i 2 56.8888 .      8.07  <  1   .
i 2 57      0.1111 8.04  64 0   .
i 2 57.1111 .      8.01  <  0.5 .
i 2 57.2222 .      10.06 <  0.9 .
i 2 57.3333 .      13.07 <  0.2 .
i 2 57.4444 .      9.04  <  0.7 .
i 2 57.5555 .      11.09 <  0.4 .
i 2 57.6666 .      10.03 <  0.8 .
i 2 57.7777 .      12.11 <  0.3 .
i 2 57.8888 .      11.07 <  1   .
i 2 58      0.1111 10.02 72 0   .
i 2 58.1111 .      8.01  <  0.5 .
i 2 58.2222 .      13.00 <  0.9 .
i 2 58.3333 .      10.05 <  0.2 .
i 2 58.4444 .      12.09 <  0.7 .
i 2 58.5555 .      11.06 <  0.4 .
i 2 58.6666 .      9.08  <  0.3 .
i 2 58.7777 .      10.03 <  0.8 .
i 2 58.8888 .      8.06  <  1   .
i 2 59      0.1111 12.03 64 0   .
i 2 59.1111 .      13.01 <  0.5 .
i 2 59.2222 .      11.05 <  0.9 .
i 2 59.3333 .      10.06 <  0.2 .
i 2 59.4444 .      9.02  <  0.7 .
i 2 59.5555 .      10.08 <  0.4 .
i 2 59.6666 .      12.11 <  0.3 .
i 2 59.7777 .      10.04 <  0.8 .
i 2 59.8888 .      8.07  <  1   .
i 2 60      0.1111 10.02 72 0   .
i 2 60.1111 .      8.01  <  0.5 .
i 2 60.2222 .      13.00 <  0.9 .
i 2 60.3333 .      10.05 <  0.2 .
i 2 60.4444 .      12.09 <  0.7 .
i 2 60.5555 .      11.06 <  0.4 .
i 2 60.6666 .      9.08  <  0.3 .
i 2 60.7777 .      10.03 <  0.8 .
i 2 60.8888 .      8.06  <  1   .
i 2 61      0.1111 12.03 64 0   .
i 2 61.1111 .      13.01 <  0.5 .
i 2 61.2222 .      11.05 <  0.9 .
i 2 61.3333 .      10.06 <  0.2 .
i 2 61.4444 .      9.02  <  0.7 .
i 2 61.5555 .      10.08 <  0.4 .
i 2 61.6666 .      12.11 <  0.3 .
i 2 61.7777 .      10.04 <  0.8 .
i 2 61.8888 .      8.07  <  1   .
i 2 62      0.1111 12.03 72 0   0.15
i 2 62.1111 .      13.01 <  0.5 <
i 2 62.2222 .      11.05 <  0.9 <
i 2 62.3333 .      10.06 <  0.2 <
i 2 62.4444 .      9.02  <  0.7 <
i 2 62.5555 .      10.08 <  0.4 <
i 2 62.6666 .      12.11 <  0.3 <
i 2 62.7777 .      10.04 <  0.8 <
i 2 62.8888 .      8.07  <  1   <

i 2 63      0.1111 8.04  64 0   <
i 2 63.1111 .      8.01  <  0.5 <
i 2 63.2222 .      10.06 <  0.9 <
i 2 63.3333 .      13.07 <  0.2 <
i 2 63.4444 .      9.04  <  0.7 <
i 2 63.5555 .      11.09 <  0.4 <
i 2 63.6666 .      10.03 <  0.8 <
i 2 63.7777 .      12.11 <  0.3 <
i 2 63.8888 .      11.07 56 1   0.3

; 1/10 NOTE: 8
i 2 60 0.1 12.03 56 1   0.15
i 2 +  .   <     <  0.8 .
i 2 +  .   <     <  0.3 .
i 2 +  .   10.06 <  0.4 .
i 2 +  .   <     <  0.5 .
i 2 +  .   <     <  0.7 .
i 2 +  .   11.08 <  0.2 .
i 2 +  .   <     <  0.9 .
i 2 +  .   <     <  0.3 .
i 2 +  .   8.07  <  0   .
i 2 61 0.1 9.04  64 1   .
i 2 +  .   <     <  0.8 .
i 2 +  .   <     <  0.3 .
i 2 +  .   13.07 <  0.4 .
i 2 +  .   <     <  0.5 .
i 2 +  .   <     <  0.7 .
i 2 +  .   11.09 <  0.2 .
i 2 +  .   <     <  0.9 .
i 2 +  .   <     <  0.3 .
i 2 +  .   12.07 <  0   .
i 2 62 0.1 10.02 72 1   0.15
i 2 +  .   <     <  0.8 <
i 2 +  .   <     <  0.3 <
i 2 +  .   12.05 <  0.4 <
i 2 +  .   <     <  0.5 <
i 2 +  .   <     <  0.7 <
i 2 +  .   11.06 <  0.2 <
i 2 +  .   <     <  0.9 <
i 2 +  .   <     <  0.3 <
i 2 +  .   8.06  <  0   <
i 2 63 0.1 12.03 64 1   <
i 2 +  .   <     <  0.8 <
i 2 +  .   <     <  0.3 <
i 2 +  .   10.06 <  0.4 <
i 2 +  .   <     <  0.5 <
i 2 +  .   <     <  0.7 <
i 2 +  .   11.08 <  0.2 <
i 2 +  .   <     <  0.9 <
i 2 +  .   <     <  0.3 <
i 2 +  .   8.07  56 0   0.3

; GENERAL CONTROL - REVERBERATION
; p1       p2        p3        p4
; INS STRT DUR REVERBTIME
i 13  62   106 2

; INSTRUMENT-3
p1 p2 p3 p4 p5 p6
;   START AT THE  62ND SECOND
i 3 62    2  6.00 68   0.3
i 3 64    5  5.06 72   .
i 3 69    1  6.00 64   0.25
i 3 70    2  5.05 68   .
i 3 72    1  5.04 64   .
i 3 73    2  5.08 68   <
i 3 75    2  5.07 64   <
i 3 77    1  5.11 <    <
i 3 78    1  5.10 <    <
i 3 79    1  6.02 <    <
i 3 80    4  6.01 72   0.2
i 3 84    4  6.07 76   <
i 3 88    4  6.06 74   <
i 3 92    4  7.00 78   <
i 3 96    8  5.11 72   0.5

; GENERAL CONTROL - REVERBERATION
; p1       p2        p3        p4
; INS STRT DUR REVERBTIME
i 13  104  68  2

; INSTRUMENT-4, 5, 6
; P1       p2             p3        p4        p5        p6
;   START AT THE  104TH SECOND
i 4 104   3  7.00 72    0.1
i 4 107   .  6.08 .     .
i 4 110   .  6.10 .     .
i 4 113   .  6.06 .     .

i 4 116 . 6.08 .  .
i 4 119 . 6.04 .  .
i 4 122 . 6.06 .  .
i 4 125 . 6.02 .  .
i 4 128 3 7.00 72 .
i 4 131 . 6.08 .  .
i 4 134 . 6.10 .  .
i 4 137 . 6.06 .  .

i 4 140 . 6.08 .  .
i 4 143 . 6.04 .  .
i 4 146 . 6.06 .  .
i 4 149 . 6.02 .  .
i 4 152 1 7.00 72 .
i 4 153 . 6.08 .  .
i 4 154 . 6.10 .  .
i 4 155 . 6.06 .  .

i 4 156 . 6.08 .  .
i 4 157 . 6.04 .  .
i 4 158 . 6.06 .  .
i 4 159 . 6.02 .  .
i 4 160 1 7.00 72 .
i 4 161 . 6.08 .  .
i 4 162 . 6.10 .  .
i 4 163 . 6.06 .  .

i 4 164 . 6.08 . .
i 4 165 . 6.04 . .
i 4 166 . 6.06 . .
i 4 167 . 6.02 . .
; END ON 168

; START AT 104
i 5 105 2 8.00 68 0.15
i 5 108 . 7.08 .  .
i 5 111 . 7.10 .  .
i 5 114 . 7.06 .  .

i 5 117   .   7.08 .  .
i 5 120   .   7.04 .  .
i 5 123   .   7.06 .  .
i 5 126   .   7.02 .  .
i 5 128.5 2.5 8.00 68 .
i 5 131.5 .   7.08 .  .
i 5 134.5 .   7.10 .  .
i 5 137.5 .   7.06 .  .

i 5 140.5    .      7.08 .  .
i 5 143.5    .      7.04 .  .
i 5 146.5    .      7.06 .  .
i 5 149.5    .      7.02 .  .
i 5 152.3333 0.6667 8.00 68 .
i 5 153.3333 .      7.08 .  .
i 5 154.3333 .      7.10 .  .
i 5 155.3333 .      7.06 .  .

i 5 156.3333 .      7.08 .  .
i 5 157.3333 .      7.04 .  .
i 5 158.3333 .      7.06 .  .
i 5 159.3333 .      7.02 .  .
i 5 160.3333 0.6667 8.00 68 .
i 5 161.3333 .      7.08 .  .
i 5 162.3333 .      7.10 .  .
i 5 163.3333 .      7.06 .  .

i 5 164.3333 . 7.08 . .
i 5 165.3333 . 7.04 . .
i 5 166.3333 . 7.06 . .
i 5 167.3333 . 7.02 . .
; END ON 168

; START AT 104
i 6 106 1 9.00 68 0.2
i 6 109 . 8.08 .  .
i 6 112 . 8.10 .  .
i 6 115 . 8.06 .  .

i 6 118 . 8.08 .  .
i 6 121 . 8.04 .  .
i 6 124 . 8.06 .  .
i 6 127 . 8.02 .  .
i 6 129 2 9.00 68 .
i 6 132 . 8.08 .  .
i 6 135 . 8.10 .  .
i 6 138 . 8.06 .  .

i 6 141      .      8.08 .  .
i 6 144      .      8.04 .  .
i 6 147      .      8.06 .  .
i 6 150      .      8.02 .  .
i 6 152.6667 0.3333 9.00 68 .
i 6 153.6667 .      8.08 .  .
i 6 154.6667 .      8.10 .  .
i 6 155.6667 .      8.06 .  .

i 6 156.6667 .      8.08 .  .
i 6 157.6667 .      8.04 .  .
i 6 158.6667 .      8.06 .  .
i 6 159.6667 .      8.02 .  .
i 6 160.6667 0.3333 9.00 68 .
i 6 161.6667 .      8.08 .  .
i 6 162.6667 .      8.10 .  .
i 6 163.6667 .      8.06 .  .

i 6 164.6667 . 8.08 . .
i 6 165.6667 . 8.04 . .
i 6 166.6667 . 8.06 . .
i 6 167.6667 . 8.02 . .
; END ON 168

; GENERAL CONTROL - REVERBERATION
; p1       p2        p3        p4
; INS STRT DUR REVERBTIME
i 13  170  35  2

; INSTRUMENT-7
; START AT 170
; p1 p2  p3   p4   p5 p6   p7 p8
i 7  170 0.10 8.08 80 0.15 1  0.2
i 7  +   .    8.10 76 0.25 .  .

i 7 172.51 0.08 8.08 80 0.8  . 0
i 7 +      .    9.11 <  0.85 . <
i 7 +      .    9.06 <  0.9  . <
i 7 +      .    9.01 76 1    . 0.2

i 7 175.39 0.06 8.11 78 0.59  . 0
i 7 +      .    8.06 <  0.13  . .
i 7 +      .    8.11 74 0.432 . .
i 7 +      0.5  8.08 80 0     3 0.2

i 7 178.659 0.05 8.09 72 0.76  1 .
i 7 +       .    8.03 <  0.654 . .
i 7 +       .    8.02 <  0.476 . .
i 7 +       .    8.08 <  0.5   . .
i 7 +       .    8.07 <  0.43  . .
i 7 +       .    8.01 <  0.323 . .
i 7 +       .    8.00 <  0.133 . .
i 7 +       .    8.06 80 0.236 . .
i 7 +       0.5  8.08 80 0     4 0
i 7 +       .    8.09 .  .     . <
i 7 +       .    8.10 .  .     . <
i 7 +       .    8.11 .  .     . <
i 7 +       .    9.00 72 .     . <

i 7 183 1.5 8.08 80 . 2 0.2

i 7 185.23 0.05 9.09 80 0.83 1 .
i 7 +      .    10.2 <  <    . .
i 7 +      0.1  9.04 <  <    . .
i 7 +      0.05 9.01 72 0.01 . .
i 7 +      .    9.05 <  <    . .
i 7 +      .    8.07 <  <    . .
i 7 +      .    8.06 64 0.52 . .

i 7 + 0.1   6.03 60 0   . 0.25
i 7 + 0.097 <    <  <   . <
i 7 + 0.095 <    <  <   . <
i 7 + 0.092 <    <  <   . <
i 7 + 0.09  <    <  <   . <
i 7 + 0.087 <    <  <   . <
i 7 + 0.085 <    <  <   . <
i 7 + 0.082 <    <  <   . <
i 7 + 0.08  <    <  <   . <
i 7 + 0.076 <    <  <   . <
i 7 + 0.073 <    <  <   . <
i 7 + 0.07  <    <  <   . <
i 7 + 0.067 <    <  <   . <
i 7 + 0.065 <    <  <   . <
i 7 + 0.062 <    <  <   . <
i 7 + 0.06  <    <  <   . <
i 7 + 0.056 <    <  <   . <
i 7 + 0.053 <    <  <   . <
i 7 + 0.05  <    <  <   . <
i 7 + 0.046 <    <  <   . <
i 7 + 0.043 <    <  <   . <
i 7 + 0.04  <    <  <   . <
i 7 + 0.036 <    <  <   . <
i 7 + 0.033 <    <  <   . <
i 7 + 0.03  <    <  <   . <
i 7 + 0.028 <    <  <   . <
i 7 + 0.026 <    <  <   . <
i 7 + 0.024 <    <  <   . <
i 7 + 0.022 <    <  <   . <
i 7 + 0.02  <    <  <   . <
i 7 + 0.018 <    <  <   . <
i 7 + 0.016 <    <  <   . <
i 7 + 0.014 <    <  <   . <
i 7 + 0.012 <    <  <   . <
i 7 + 0.01  8.11 80 0.5 . 0
i 7 + 0.011 <    <  <   . <
i 7 + 0.012 <    <  <   . <
i 7 + 0.014 <    <  <   . <
i 7 + 0.016 <    <  <   . <
i 7 + 0.018 <    <  <   . <
i 7 + 0.02  <    <  <   . <
i 7 + 0.021 <    <  <   . <
i 7 + 0.023 <    <  <   . <
i 7 + 0.024 <    <  <   . <
i 7 + 0.025 <    <  <   . <
i 7 + 0.027 <    <  <   . <
i 7 + 0.03  <    <  <   . <
i 7 + 0.032 <    <  <   . <
i 7 + 0.035 <    <  <   . <
i 7 + 0.037 <    <  <   . <
i 7 + 0.04  <    <  <   . <
i 7 + 0.042 <    <  <   . <
i 7 + 0.045 <    <  <   . <
i 7 + 0.048 <    <  <   . <
i 7 + 0.05  <    <  <   . <
i 7 + 0.052 <    <  <   . <
i 7 + 0.055 <    <  <   . <
i 7 + 0.058 <    <  <   . <
i 7 + 0.06  <    <  <   . <
i 7 + 0.062 <    <  <   . <
i 7 + 0.065 <    <  <   . <
i 7 + 0.068 <    <  <   . <
i 7 + 0.07  <    <  <   . <
i 7 + 0.072 <    <  <   . <
i 7 + 0.075 <    <  <   . <
i 7 + 0.076 <    <  <   . <
i 7 + 0.078 <    <  <   . <
i 7 + 0.08  <    <  <   . <
i 7 + 0.082 <    <  <   . <
i 7 + 0.085 <    <  <   . <
i 7 + 0.088 <    <  <   . <
i 7 + 0.09  <    <  <   . <
i 7 + 0.092 <    <  <   . <
i 7 + 0.095 <    <  <   . <
i 7 + 0.097 <    <  <   . <
i 7 + 0.1   6.01 64 0   . 0.25

i 7 187 3 8.00 80 0 5 0.2

i 7 190 0.5 10.01 72 . 3 0
i 7 +   .   <     <  . . <
i 7 +   .   10.02 80 . 4 0.2
i 7 +   .   <     <  . . <
i 7 +   .   10.01 72 . 3 0
i 7 +   .   <     <  . 4 0.2
i 7 +   .   10.00 80 . 3 0
i 7 +   .   <     72 . 4 0.2

i 7 194 5 11.06 76 . 2 0.2

i 7 195.359 0.05 8.10 80 0.76  1 0.1
i 7 +       .    8.04 <  0.654 . .
i 7 +       .    8.05 <  0.476 . .
i 7 +       .    8.09 <  0.5   . .
i 7 +       .    8.08 <  0.43  . .
i 7 +       .    8.02 <  0.323 . .
i 7 +       .    8.01 <  0.133 . .
i 7 +       .    8.07 <  0.236 . .

i 7 197.6 0.05 8.11 72 0.76  1 .
i 7 +     .    8.05 <  0.654 . .
i 7 +     .    8.04 <  0.476 . .
i 7 +     .    8.10 <  0.5   . .
i 7 +     .    8.09 <  0.43  . .
i 7 +     .    8.03 <  0.323 . .
i 7 +     .    8.02 <  0.133 . .
i 7 +     .    8.08 80 0.236 . .

i 7 199 4 10.07 76 . 2 0.2

i 7 200.359 0.05 9.10 80 0.76  1 0.1
i 7 +       .    9.04 <  0.654 . .
i 7 +       .    9.05 <  0.476 . .
i 7 +       .    9.09 <  0.5   . .
i 7 +       .    9.08 <  0.43  . .
i 7 +       .    9.02 <  0.323 . .
i 7 +       .    9.01 <  0.133 . .
i 7 +       .    9.07 <  0.236 . .

i 7 202.6 0.05 9.11 72 0.76  1 <
i 7 +     .    9.05 <  0.654 . <
i 7 +     .    9.04 <  0.476 . <
i 7 +     .    9.10 <  0.5   . <
i 7 +     .    9.09 <  0.43  . <
i 7 +     .    9.03 <  0.323 . <
i 7 +     .    9.02 <  0.133 . <
i 7 +     .    9.08 80 0.236 . 0.3
; END AT 203

; ALL PASS ARROW
; p1 p2  p3 p4   p5 p6 p7  p8   p9    p10 p11 p12
i 8  203 8  0    8  6  9.7 13.1 14.73 249 418 1
i .  207 .  0.05 8  6  9.7 13.1 14.73 249 418 1

i . 211 . 0.10 8 6 9.7 13.1 14.73 249 418 1
i . 213 . 0.15 8 6 9.7 13.1 14.73 249 418 1

i . 215 . 0.2  8 6 9.7 13.1 14.73 249 418 1
i . 216 . 0.25 8 6 9.7 13.1 14.73 249 418 1

i . 217   . 0.3  8 6 9.7 13.1 14.73 249 418 1
i . 217.5 . 0.35 8 6 9.7 13.1 14.73 249 418 1

i . 218    . 0.4  8 6 9.7 13.1 14.73 249 418 1
i . 218.25 . 0.45 8 6 9.7 13.1 14.73 249 418 1

i . 218.5   . 0.5  8 6 9.7 13.1 14.73 249 418 1
i . 218.625 . 0.55 8 6 9.7 13.1 14.73 249 418 1

i . 218.85  . 0.6  8 6 9.7 13.1 14.73 249 418 1
i . 219.475 . 0.65 8 6 9.7 13.1 14.73 249 418 1

i . 219.506 . 0.7  8 6 9.7 13.1 14.73 249 418 1
i . 219.537 . 0.75 8 6 9.7 13.1 14.73 249 418 1
i . 219.568 . 0.8  8 6 9.7 13.1 14.73 249 418 1
i . 219.6   . 0.85 8 6 9.7 13.1 14.73 249 418 1
i . 219.631 . 0.9  8 6 9.7 13.1 14.73 249 418 1
i . 219.662 . 0.95 8 6 9.7 13.1 14.73 249 418 1
i . 219.693 . 1    8 6 9.7 13.1 14.73 249 418 1
i . 219.724 . 1    8 6 9.7 13.1 14.73 249 418 1
e
</CsScore>
</CsoundSynthesizer>
