<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-tremolodoppler.csd: Organ with Four Tremolos
; Juno Chen. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1               ; SLOW TREMOLO (1-CYCLE/SECOND)
iamp      =         ampdb(p4)
ioct      =         octpch(p5)
ktremo    oscil     1, 1, 50
kdopp     oscil     0.0058, 1, 1
asignal   oscil     iamp, cpsoct(ioct+kdopp), 101
atremo    =         asignal*ktremo
amute     =         asignal*(1-ktremo)
          outs      atremo/36818, amute/36818
          endin

          instr     2               ; FAST TREMOLO (16-CYCLE/SECOND)
iamp      =         ampdb(p4)
ioct      =         octpch(p5)
ktremo    oscil     1, 8, 50
kmute     oscil     0, 0, 50
kdopp     oscil     0.0058, 16, 1
asignal   oscil     iamp, cpsoct(ioct+kdopp), 101
atremo    =         asignal*ktremo
amute     =         asignal*(1-ktremo)
          outs      atremo/36818, amute/36818
          endin

          instr     3               ; SPEED INCREASE
iamp      =         ampdb(p4)
ioct      =         octpch(p5)
kincr     expon     1, p3, 8
ktremo    oscil     1, kincr, 50
kmute     oscil     0, 0, 50
kdopp     oscil     0.0058, kincr, 1
asignal   oscil     iamp, cpsoct(ioct+kdopp), 101
atremo    =         asignal*ktremo
amute     =         asignal*(1-ktremo)
          outs      atremo/36818, amute/36818
          endin

          instr     4               ; SPEED DECREASE
iamp      =         ampdb(p4)
ioct      =         octpch(p5)
kdecr     expon     8, p3, 1
ktremo    oscil     1, kdecr, 50
kmute     oscil     0, 0, 50
kdopp     oscil     0.0058, kdecr, 1
asignal   oscil     iamp, cpsoct(ioct+kdopp), 101
atremo    =         asignal*ktremo
amute     =         asignal*(1-ktremo)
          outs      atremo/36818, amute/36818
          endin

; eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee

          instr     5               ; DOUBLE BASS
; GENERAL CONTROLLOR:
iamp      =         ampdb(p4)

; OPERATOR-6
icps6     =         cpspch(p5)*0.5  ; Modulator-6
iatt6     =         1/74*p3
idec6     =         1/49*p3
idel6     =         1/75*p3
ire6      =         1/44*p3
isus6     =         p3-iatt6-idec6-idel6-ire6
kEG6      linseg    0, iatt6, iamp*0.96, idec6, iamp*0.97, idel6, iamp*0, isus6, iamp*0, ire6, iamp*0
; 6666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666
; OPERATOR-5
icps5     =         cpspch(p5)*1    ; Carrier-5
iatt5     =         1/1*p3
idec5     =         1/48*p3
idel5     =         1/100*p3
ire5      =         1/100*p3
isus5     =         p3-iatt5-idec5-idel5-ire5
kEG5      linseg    0, iatt5, iamp*0.99, idec5, iamp*0.74, idel6, iamp*0, isus5, iamp*0, ire5, iamp*0
; 5555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555
aOP6      oscil     kEG6*0.87, icps6, 1
aOP5      oscil     kEG5*0.75, icps5+aOP6, 1

; OPERATOR-4
icps4     =         cpspch(p5)*0.5  ; pitch ratio-4
iatt4     =         1/19*p3
idec4     =         1/60*p3
idel4     =         1/71*p3
ire4      =         1/46*p3
isus4     =         p3-iatt4-idec4-idel4-ire4
kEG4      linseg    0, iatt4, iamp*0.93, idec4, iamp*0.57, idel4, iamp*0, isus4, iamp*0, ire4, iamp*0
; 4444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444
; OPERATOR-3
icps3     =         cpspch(p5)*1    ; pitch ratio-3
iatt3     =         1/26*p3
idec3     =         1/74*p3
idel3     =         1/67*p3
ire3      =         1/69*p3
isus3     =         p3-iatt3-idec3-idel3-ire3
kEG3      linseg    0, iatt3, iamp*0.97, idec3, iamp*0.78, idel3, iamp*0, isus3, iamp*0, ire3, iamp*0
; 3333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333
aOP4      oscil     kEG4*0.99, icps4, 1
aOP3      oscil     kEG3*0.68, icps3+aOP4, 1

; OPERATOR-2
icps2     =         cpspch(p5)*0.51 ; pitch ratio-2
iatt2     =         1/71*p3
idec2     =         1/62*p3
idel2     =         1/57*p3
ire2      =         1/49*p3
isus2     =         p3-iatt2-idec2-idel2-ire2
kEG2      linseg    0, iatt2, iamp*0.99, idec2, iamp*0, idel2, iamp*0, isus2, iamp*0, ire2, iamp*0
; 2222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222
; OPERATOR-1
icps1     =         cpspch(p5)*0.5  ; pitch ratio-1
iatt1     =         1/24*p3
idec1     =         1/62*p3
idel1     =         1/81*p3
ire1      =         1/36*p3
isus1     =         p3-iatt1-idec1-idel1-ire1
kEG1      linseg    0, iatt1, iamp*0.99, idec1, iamp*0.70, idel1, iamp*0, isus1, iamp*0, ire1, iamp*0
; 1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
aOP2      oscil     kEG2*0.80, icps2, 1
aMix3     oscil     kEG1*0.99, icps1+aOP5, 1
aMix2     oscil     kEG1*0.99, icps1+aOP3, 1
aMix1     oscil     kEG1*0.99, icps1+aOP2, 1

asig      =         aMix1+aMix2+aMix3
          outs      (asig*0.7071)/36818, (asig*(1-0.7071))/36818
          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1  ; SINEWAVE & DOPPLER EFFECT
f 101 0 512 10 1 1 1 1 1 1 1 1 1 1  ; B-3 (ORGAN)
f 50 0 512 7 1 128 0.5 128 0.25 128 0.5 128 1  ; PANNING

; ORGAN PART:
; INSTRUMENT-1: SLOW TREMOLO
; INSTRUMENT-2: FAST TREMOLO
; INSTRUMENT-3: SPEED INCREASE
; INSTRUMENT-4: SPEED DECREASE

t 0 120
; BAR-1: F-7 CHORD
i 1 0 4 72 10.00
i 1 0 4 72 9.07
i 1 0 4 72 9.02
i 1 0 4 72 8.07
i 1 0 4 72 8.03
i 1 0 4 72 7.09

;   BAR-2: B FLAT-7 CHORD
i 1 4      4 72     9.10
i 1 4      4 72     9.05
i 1 4      4 72     9.00
i 1 4      4 72     8.07
i 1 4      4 72     8.02
i 1 4      4 72     7.08

; BAR-9: G MINOR-7
i 1 32 4 72 9.05
i 1 32 4 72 9.00
i 1 32 4 72 8.09
i 1 32 4 72 8.02
i 1 32 4 72 7.10
i 1 32 4 72 7.05

; BAR-10: C ALTERED-7
i 1 36 2 72 9.03
i 1 36 2 72 9.00
i 1 36 2 72 8.08
i 1 38 2 72 9.01
i 1 38 2 72 8.10
i 1 38 2 72 8.06
i 1 36 4 72 8.03
i 1 36 4 72 7.10
i 1 36 4 72 7.04

; BAR-4: C MINOR-7 & F ALTERED-7
i 2 12 2 72 9.10
i 2 12 2 72 9.05
i 2 12 2 72 9.02
i 2 12 2 72 8.07
i 2 12 2 72 8.03
i 2 12 2 72 7.10

i 2 14 2 72 10.01
i 2 14 2 72 9.08
i 2 14 2 72 9.05
i 2 14 2 72 9.01
i 2 14 2 72 8.08
i 2 14 2 72 8.03
i 2 14 2 72 7.09

;   BAR-5: B FLAT-7 CHORD
i 2 16     4 72     9.10
i 2 16     4 72     9.05
i 2 16     4 72     9.00
i 2 16     4 72     8.07
i 2 16     4 72     8.02
i 2 16     4 72     7.08

;   BAR-6: E FLAT-7 CHORD
i 2 20     4 72     9.10
i 2 20     4 72     9.05
i 2 20     4 72     9.00
i 2 20     4 72     8.05
i 2 20     4 72     8.01
i 2 20     4 72     7.07

; BAR-7: A MINOR-7
i 2 24 4 72 9.07
i 2 24 4 72 9.02
i 2 24 4 72 8.11
i 2 24 4 72 8.04
i 2 24 4 72 8.00
i 2 24 4 72 7.07

i 2 42 2 72 9.05
i 2 42 2 72 9.02
i 2 42 2 72 8.10
i 2 42 2 72 8.05
i 2 42 2 72 8.00
i 2 42 2 72 7.06

; BAR-12: G MINOR-7
i 2 44 2 72 9.05
i 2 44 2 72 9.00
i 2 44 2 72 8.09
i 2 44 2 72 8.02
i 2 44 2 72 7.10
i 2 44 2 72 7.05

; BAR-11: F-7 & D  ALTERED
i 3       40  2 72 9.00
i 3       40  2 72 8.09
i 3       40  2 72 8.07
i 3       40  2 72 8.02
i 3       40  2 72 7.09
i 3       40  2 72 7.03

; BAR-3: F-7 CHORD
i 3 8 4 72 10.00
i 3 8 4 72 9.07
i 3 8 4 72 9.02
i 3 8 4 72 8.07
i 3 8 4 72 8.03
i 3 8 4 72 7.09

; BAR-8: D ALTERED-7
i 4 28 4 72 9.10
i 4 28 4 72 9.05
i 4 28 4 72 9.02
i 4 28 4 72 8.10
i 4 28 4 72 8.05
i 4 28 4 72 8.00
i 4 28 4 72 7.06

i 4 46 2 72 9.08
i 4 46 2 72 9.03
i 4 46 2 72 9.00
i 4 46 2 72 8.08
i 4 46 2 72 8.03
i 4 46 2 72 7.10
i 4 46 2 72 7.04
; Chord chord chord chord chord chord chord chord chord chord chord chord chord chord chord

; BASS PART:

i 5 0 1 80 6.05
i 5 + . 83 6.09
i 5 + . 80 7.02
i 5 + . 83 7.00

i 5 + . 80 6.10
i 5 + . 83 6.02
i 5 + . 80 6.07
i 5 + . 83 6.06

i 5 + . 80 6.05
i 5 + . 83 5.09
i 5 + . 80 6.02
i 5 + . 83 6.01

i 5 + . 80 6.00
i 5 + . 83 6.03
i 5 + . 80 6.05
i 5 + . 83 6.09

i 5 + . 80 6.10
i 5 + . 83 6.09
i 5 + . 80 6.05
i 5 + . 83 6.04

i 5 + . 80 6.03
i 5 + . 83 5.07
i 5 + . 80 6.00
i 5 + . 83 5.10

i 5 + . 80 5.09
i 5 + . 83 5.11
i 5 + . 80 6.00
i 5 + . 83 6.01

i 5 + . 80 6.02
i 5 + . 83 6.04
i 5 + . 80 6.05
i 5 + . 83 6.06

i 5 + . 80 6.07
i 5 + . 83 5.07
i 5 + . 80 5.10
i 5 + . 83 5.11

i 5 + . 80 6.00
i 5 + . 83 6.02
i 5 + . 80 6.03
i 5 + . 83 6.04

i 5 + . 80 6.05
i 5 + . 83 5.09
i 5 + . 80 6.02
i 5 + . 83 5.08

i 5 + . 80 5.07
i 5 + . 83 6.01
i 5 + . 80 6.00
i 5 + . 83 6.04
e
</CsScore>
</CsoundSynthesizer>
