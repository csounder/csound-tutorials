<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; glasgow-water.csd: Water
; Mark Newton. From The Csound Catalog: University of Glasgow, students of Eduardo Miranda. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; CENTRE FOR MUSIC TECHNOLOGY - GLASGOW UNIVERSITY
; SOFTWARE SYNTHESIS AND COMPOSITION SYSTEMS
; TUTOR: DR MIRANDA
; STUDENT NAME: MARK NEWTON
; INSTRUMENT: WATER.ORC
          instr     1

itab1     table     (p11*4)-4, 10                               ; RETRIEVE SET OF NUMBERS FROM F-TABLE 10. THESE DETERMINE THE F-TABLES WHICH
itab2     table     (p11*4)-3, 10                               ; WILL BE USED TO PROVIDE THE NUMBERS TO CREATE ENVELOPE FUNCTIONS TO CONTROL
itab3     table     (p11*4)-2, 10                               ; THE KRIS PARAMETER.
itab4     table     (p11*4)-1, 10

ivowel    =         (p3*0.2)-p10                                ; SET TIME TO KEEP EACH VOWEL SOUND UNALTERED, BETWEEN TRANSITIONS, IN SECONDS
idb       =         dbamp(p18)                                  ; CONVERT THE AMPLITUDE GIVEN IN P18 INTO dB

iindex    init      5

table:
id1       table     (p5*5)-iindex, 2                            ; RETRIEVE THE CORRECT SETS OF AMPLITUDES, CENTRE FREQUENCIES AND BANDWIDTHS
if1       table     (p5*5)-iindex, 3                            ; FROM F-TABLES 2 TO 4 FOR THE VOWELS A,E,I,O,U WHOSE ORDER IS SPECIFIED
ib1       table     (p5*5)-iindex, 4                            ; IN P-FIELDS P5,P6,P7,P8 AND P9.
ir1       table     (p10*5)-iindex, itab1
id2       table     (p6*5)-iindex, 2
if2       table     (p6*5)-iindex, 3
ib2       table     (p6*5)-iindex, 4
ir2       table     (p10*5)-iindex, itab2
id3       table     (p7*5)-iindex, 2
if3       table     (p7*5)-iindex, 3
ib3       table     (p7*5)-iindex, 4
ir3       table     (p10*5)-iindex, itab3
id4       table     (p8*5)-iindex, 2
if4       table     (p8*5)-iindex, 3
ib4       table     (p8*5)-iindex, 4
ir4       table     (p10*5)-iindex, itab4
id5       table     (p9*5)-iindex, 2
if5       table     (p9*5)-iindex, 3
ib5       table     (p9*5)-iindex, 4

ia1       =         ampdb(idb+id1)                              ; SCALE AMPLITUDES OF FORMANT FREQUENCIES BY THE AMPLITUDE GIVEN IN p18
ia2       =         ampdb(idb+id2)
ia3       =         ampdb(idb+id3)
ia4       =         ampdb(idb+id4)
ia5       =         ampdb(idb+id5)

          if iindex!=5 igoto amp2
aamp1     linseg    ia1, ivowel, ia1, p10, ia2, ivowel, ia2, p10, ia3, ivowel, ia3, p10, ia4, ivowel, ia4, p10, ia5, (p3*0.2), ia5 ; CREATE ENVELOPES
aform1    linseg    if1, ivowel, if1, p10, if2, ivowel, if2, p10, if3, ivowel, if3, p10, if4, ivowel, if4, p10, if5, (p3*0.2), if5 ; FOR MORPHING OF
kband1    linseg    ib1, ivowel, ib1, p10, ib2, ivowel, ib2, p10, ib3, ivowel, ib3, p10, ib4, ivowel, ib4, p10, ib5, (p3*0.2), ib5 ; THE FIRST FORMANT
kris1     expseg    ir1, p3*0.3, ir2, p3*0.3, ir3, p3*0.4, ir4
iindex    =         4
          igoto table

amp2:
          if iindex!=4 igoto amp3
aamp2     linseg    ia1, ivowel, ia1, p10, ia2, ivowel, ia2, p10, ia3, ivowel, ia3, p10, ia4, ivowel, ia4, p10, ia5, (p3*0.2), ia5 ; CREATE ENVELOPES
aform2    linseg    if1, ivowel, if1, p10, if2, ivowel, if2, p10, if3, ivowel, if3, p10, if4, ivowel, if4, p10, if5, (p3*0.2), if5 ; FOR MORPHING OF
kband2    linseg    ib1, ivowel, ib1, p10, ib2, ivowel, ib2, p10, ib3, ivowel, ib3, p10, ib4, ivowel, ib4, p10, ib5, (p3*0.2), ib5 ; THE SECOND FORMANT
kris2     expseg    ir1, p3*0.2, ir2, p3*0.4, ir3, p3*0.4, ir4
iindex    =         3
          igoto table

amp3:
          if iindex!=3 igoto amp4
aamp3     linseg    ia1, ivowel, ia1, p10, ia2, ivowel, ia2, p10, ia3, ivowel, ia3, p10, ia4, ivowel, ia4, p10, ia5, (p3*0.2), ia5 ; CREATE ENVELOPES
aform3    linseg    if1, ivowel, if1, p10, if2, ivowel, if2, p10, if3, ivowel, if3, p10, if4, ivowel, if4, p10, if5, (p3*0.2), if5 ; FOR MORPHING OF
kband3    linseg    ib1, ivowel, ib1, p10, ib2, ivowel, ib2, p10, ib3, ivowel, ib3, p10, ib4, ivowel, ib4, p10, ib5, (p3*0.2), ib5 ; THE THIRD FORMANT
kris3     expseg    ir1, p3*0.4, ir2, p3*0.1, ir3, p3*0.5, ir4
iindex    =         2
          igoto table

amp4:
          if iindex!=2 igoto amp5
aamp4     linseg    ia1, ivowel, ia1, p10, ia2, ivowel, ia2, p10, ia3, ivowel, ia3, p10, ia4, ivowel, ia4, p10, ia5, (p3*0.2), ia5 ; CREATE ENVELOPES
aform4    linseg    if1, ivowel, if1, p10, if2, ivowel, if2, p10, if3, ivowel, if3, p10, if4, ivowel, if4, p10, if5, (p3*0.2), if5 ; FOR MORPHING OF
kband4    linseg    ib1, ivowel, ib1, p10, ib2, ivowel, ib2, p10, ib3, ivowel, ib3, p10, ib4, ivowel, ib4, p10, ib5, (p3*0.2), ib5 ; THE FOURTH FORMANT
kris4     expseg    ir1, p3*0.5, ir2, p3*0.2, ir3, p3*0.3, ir4
iindex    =         1
          igoto table

amp5:
aamp5     linseg    ia1, ivowel, ia1, p10, ia2, ivowel, ia2, p10, ia3, ivowel, ia3, p10, ia4, ivowel, ia4, p10, ia5, (p3*0.2), ia5 ; CREATE ENVELOPES
aform5    linseg    if1, ivowel, if1, p10, if2, ivowel, if2, p10, if3, ivowel, if3, p10, if4, ivowel, if4, p10, if5, (p3*0.2), if5 ; FOR MORPHING OF
kband5    linseg    ib1, ivowel, ib1, p10, ib2, ivowel, ib2, p10, ib3, ivowel, ib3, p10, ib4, ivowel, ib4, p10, ib5, (p3*0.2), ib5 ; THE FIFTH FORMANT
kris5     expseg    ir1, p3*0.5, ir2, p3*0.1, ir3, p3*0.4, ir4

klin      linseg    1, p3*0.250, 6, p3*0.250, 6, p3*0.125, 2, p3*0.375, 2 ; ENVLELOPE TO CHANGE FREQUENCY OF VIBRATO OSCILLATOR
          if p17=1 goto env                                     ; DO WE WANT TO USE THE VIBRATO FREQUENCY ENVELOPE?
kvib      oscil     p16, p15, 1                                 ; IF NOT THEN MAKE A NORMAL OSCILLATOR WITH FREQUENCY p15

          goto fof
env:
kvib      oscil     p16, klin, 1                                ; IF YES THEN MAKE AN OSCILLATOR WITH THE FREQUENCY ENVELOPE

fof:
a1        fof       aamp1, p4-(15000*kris1*p13)+(kvib*p14), aform1, kris1*1000*p12, kband1, kris1, 0.017, 0.007, 50, 1, 19, p3
a2        fof       aamp2, p4-(15000*kris2*p13)+(kvib*p14), aform2, kris1*1000*p12, kband2, kris2, 0.017, 0.007, 50, 1, 19, p3
a3        fof       aamp3, p4-(15000*kris3*p13)+(kvib*p14), aform3, kris1*1000*p12, kband3, kris3, 0.017, 0.007, 50, 1, 19, p3
a4        fof       aamp4, p4-(15000*kris4*p13)+(kvib*p14), aform4, kris1*1000*p12, kband4, kris4, 0.017, 0.007, 50, 1, 19, p3
a5        fof       aamp5, p4-(15000*kris5*p13)+(kvib*p14), aform5, kris1*1000*p12, kband5, kris5, 0.017, 0.007, 50, 1, 19, p3

kamp      expseg    0.7, p3*0.5, 0.7, p3*0.2, 1, p3*0.3, 0.001  ; AMPLITUDE ENVELOPE FOR THE OUTPUT SOUND
          outall    (kamp*(a1+a2+a3+a4+a5)/5)/32768             ; OUTPUT ALL FORMANTS SCALED BY THE AMPLITUDE ENVELOPE KAMP

          endin
</CsInstruments>
<CsScore>
; Centre for music technology - glasgow university
; Software synthesis and composition systems
; TUTOR: DR MIRANDA
; STUDENT NAME: MARK NEWTON
; SCORE FOR: WATER.ORC
f 1 0 4096 10 1  ; SINEWAVE
f 2 0 32 -2 0 -6 -7 -8 -22 0 -14 -12 -14 -20 0 -15 -18 -20 -30 0 -10 -12 -12 -26 0 -20 -17 -14 -26  ; VOLUME IN DB FOR FORMANTS
f 3 0 32 -2 650 1080 2650 2900 3250 400 1700 2600 3200 3580 290 1870 2800 3250 3540 400 800 2600
    2800 3000 350 600 2700 2900 3300  ; CENTRE FREQUENCIES OF FORMANTS
f 4 0 32 -2 80 90 120 130 140 70 80 100 120 120 40 90 100 120 120 40 80 100 120 120 40 60 100 120
    120  ; BANDWIDTHS OF FORMANTS
f 5 0 8 -2 0.006 0.009 0.012 0.0001 0.0001  ; VALUES FOR ENVELOPES WHICH ARE USED TO CONTROL VARIOUS PARAMETERS IN THE
f 6 0 8 -2 0.003 0.003 0.003 0.003 0.003  ; FOF OPCODE - SEE THE ORCHESTRA FILE FOR MORE DETAILS
f 7 0 8 -2 0.004 0.005 0.002 0.0001 0.002
f 8 0 8 -2 0.001 0.002 0.003 0.0001 0.004
f 9 0 8 -2 0.003 0.003 0.003 0.003 0.003
f 10 0 32 -2 9 9 9 9 5 6 7 8 5 6 8 7 5 7 8 6 5 7 6 8 5 8 6 7 5 8 7 6 6 5 7 8 6 5 8 7 6 7 8 5 6 7 5 8
    6 8 7 5 6 8 5 7 7 5 6 8 7 5 8 6 7 6 5 8 7 6 8 5 7 8 5 6 7 8 6 5 8 5 6 7 8 5 7 6 8 6 5 7 8 6 7 5
    8 7 6 5 8 7 5 6  ; PERMUTATIONS OF THE NUMBERS 5,6,7,8,9 WHICH DETERMINE
; The order of f-tables 5,6,7,8 and 9 to create envelope functions

f 19 0 1024 19 .5 .5 270 .5  ; F-TABLE USED BY FOF OPCODE FOR THE IFNB PARAMETER
; pfields:
; p4 = ifq
; p5 = vowel 1
; p6 = vowel 2
; p7 = vowel 3
; p8 = vowel 4
; p9 = vowel 5
; p10 = transition time between vowels in seconds
; p11 = kris-pattern (1-25)
; p12 = koct-change (0=Off 1=On)
; p13 = xfund-change (0=Off 1=On)
; p14 = kvib (0=Off 1=On)
; p15 = kvibrate
; p16 = kvibamp
; p17 = kvibenv (0=Off 1=On)
; p18 = amplitude
i 1 0 11.5 200 1 2 1 4 1 1 2 1 1 0 0.5 150 1 10760
i 1 0 11.5 200 1 2 1 4 1 1 3 1 1 0 0.5 150 1 6800
i 1 0 11.5 200 1 2 1 4 1 1 4 1 1 1 0.5 150 1 8000
i 1 0 11.5 200 1 2 1 4 1 1 5 1 1 1 0.5 150 1 10980
e
</CsScore>
</CsoundSynthesizer>
