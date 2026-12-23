<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2405.csd: Any Order from 1 to 5
; Themis Katsianos. From The Csound Book, CD-ROM chapter 24. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; ANY ORDER FROM 1 TO 5
icut      =         p4                ; CUTOFF FREQUENCY
iord      =         p5                ; ORDER
ifn       =         p6                ; 1 = BUTTERWORTH (TABLE 3), 2 = CHEBYSHEV (TABLE 5)
ihigh     =         p7                ; 0 = LOW-PASS, 1 = HIGH-PASS
; THE CONSTANT C, FROM TABLE 4
iw        =         3.14159265*icut/sr
ic        =         (ihigh==1 ? sin(iw)/cos(iw) : cos(iw)/sin(iw))
; TABLES 1 AND 2: SUM THE ANALOG COEFFICIENTS, ROW BY ROW
itmp      ftgentmp  0, 0, 16, -2, 0   ; 0 TO 5: NUMERATOR, 8 TO 13: DENOMINATOR
icol      =         0
nextcol:
inum      table     icol, 10+iord     ; ONLY A0 IS NOT ZERO IN THE NUMERATOR
ib0       table     iord*6, ifn
inum      =         inum*ib0
iden      =         0
irow      =         0
nextrow:
ibi       table     iord*6+irow, ifn
imul      table     irow*(iord+1)+icol, 10+iord
iden      =         iden+ibi*ic^irow*imul
          loople    irow, 1, iord, nextrow
isign     =         (ihigh==1&&icol%2==1 ? -1 : 1)
          tableiw   inum*isign, icol, itmp
          tableiw   iden*isign, icol+8, itmp
          loople    icol, 1, iord, nextcol
; DIVIDE EVERYTHING BY A, THE FIRST TERM OF THE DENOMINATOR
idiv      table     8, itmp
ia0       table     0, itmp
ia1       table     1, itmp
ia2       table     2, itmp
ia3       table     3, itmp
ia4       table     4, itmp
ia5       table     5, itmp
ib1       table     9, itmp
ib2       table     10, itmp
ib3       table     11, itmp
ib4       table     12, itmp
ib5       table     13, itmp
; FILTER2 IS EQUATION (3)
ain       diskin2   "test_sound.wav", 1, 0, 1
aout      filter2   ain, 6, 5, ia0/idiv, ia1/idiv, ia2/idiv, ia3/idiv, ia4/idiv, ia5/idiv, ib1/idiv, ib2/idiv, ib3/idiv, ib4/idiv, ib5/idiv
aenv      linseg    0, .02, 1, p3-.04, 1, .02, 0
          outall    aout*aenv*p8
          endin
</CsInstruments>
<CsScore>
f1   0  64    -2 0 0 0 0 0 0 1 1 0 0 0 0 1 1.4142136 1 0 0 0 1 2 2 1 0 0 1 2.6131259 3.4142136 2.6131259 1 0 1 3.2360680 5.2360680 5.2360680 3.2360680 1 ; TABLE 3
f2   0  64    -2 0 0 0 0 0 0 1.9652267 1 0 0 0 0 1.1025103 1.0977343 1 0 0 0 0.4913067 1.2384092 0.9883412 1 0 0 0.2756276 0.7426194 1.4539248 0.9528114 1 0 0.1228267 0.5805342 0.9743961 1.6888160 0.9368201 1 ; TABLE 5
f11  0  64    -2 1 1 1 -1                                                                ; TABLE 1, ORDER 1
f12  0  64    -2 1 2 1 1 0 -1 1 -2 1                                                     ; TABLE 1, ORDER 2
f13  0  64    -2 1 3 3 1 1 1 -1 -1 1 -1 -1 1 1 -3 3 -1                                   ; TABLE 1, ORDER 3
f14  0  64    -2 1 4 6 4 1 1 2 0 -2 -1 1 0 -2 0 1 1 -2 0 2 -1 1 -4 6 -4 1                ; TABLE 2, ORDER 4
f15  0  64    -2 1 5 10 10 5 1 1 3 2 -2 -3 -1 1 1 -2 -2 1 1 1 -1 -2 2 1 -1 1 -3 2 2 -3 1 1 -5 10 -10 5 -1 ; TABLE 2, ORDER 5

; BUTTERWORTH LOW-PASS, ORDERS 1 TO 5
; ins  strt  dur  cutoff  order  type  high  gain
i 1    0     1    700     1      1     0     1.1
i 1    1     1    700     2      1     0     1.1
i 1    2     1    700     3      1     0     1.1
i 1    3     1    700     4      1     0     1.1
i 1    4     1    700     5      1     0     1.1

; CHEBYSHEV LOW-PASS, ORDERS 1 TO 5
; ins  strt  dur  cutoff  order  type  high  gain
i 1    5     1    700     1      2     0     1
i 1    6     1    700     2      2     0     1
i 1    7     1    700     3      2     0     1
i 1    8     1    700     4      2     0     1
i 1    9     1    700     5      2     0     1

; BUTTERWORTH HIGH-PASS, ORDERS 1 TO 5
; ins  strt  dur  cutoff  order  type  high  gain
i 1    10    1    1500    1      1     1     1.4
i 1    11    1    1500    2      1     1     1.4
i 1    12    1    1500    3      1     1     1.4
i 1    13    1    1500    4      1     1     1.4
i 1    14    1    1500    5      1     1     1.4
</CsScore>
</CsoundSynthesizer>
