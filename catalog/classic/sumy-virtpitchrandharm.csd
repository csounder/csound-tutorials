<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; sumy-virtpitchrandharm.csd: Westminster from Random Partials
; Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; VIRTUAL PITCH WITH RANDOM HARMONICS

; THIS DEMONSTRATION COMPARES THE VIRTUAL PITCH AND THE TIMBRE OF COMPLEX TONES WITH LOW AND HIGH HAR
; MONICS OF A MISSING FUNDAMENTAL. WITHIN THREE GROUPS (LOW,MEDIUM,HIGH HARMONICS) THE HARMONIC NUMBER
; ARE RANDOMLY CHOSEN. THE WESTMINISTER CHIME MELODY IS CLEARLY RECOGNIZABLE IN ALL THREE CASES. THIS
; SHOWS THAT THE VIRTUAL-PITCH MELODY IS NOT BASED ON AURAL TRACKING OF A PARTICULAR HARMONIC IN THE
; SUCCESSIVE COMPLEX-TONE STIMULI.
; THE TUNE OF THE WESTMINISTER CHIME IS PLAYED WITH TONE COMPLEXES OF THREE RANDOM SUCCESSIVE HARMON
; ICS. IN THE FIRST PRESENTATION HARMONIC NUMBERS ARE LIMITED BETWEEN 2 AND 6, THEN BETWEEN 5 AND 9,
; AND FINALLY BETWEEN 8 AND 12.

; HEADER

          instr     1

iamp      =         ampdb(p4)
ifunc     =         p6
k1        linen     iamp, .03, p3, .03
a1        oscili    k1, p5, ifunc
          outs      a1/7620, a1/7620
          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 0 .5 .5 .5 0 0  ; HARMONICS 2,3,4
f 2 0 512 10 0 0 .5 .5 .5 0  ; HARMONICS 3,4,5
f 3 0 512 10 0 0 0 .5 .5 .5  ; HARMONICS 4,5,6
f 4 0 512 10 0 0 0 0 .5 .5 .5 0 0  ; HARMONICS 5,6,7
f 5 0 512 10 0 0 0 0 0 .5 .5 .5 0  ; HARMONICS 6,7,8
f 6 0 512 10 0 0 0 0 0 0 .5 .5 .5  ; HARMONICS 7,8,9
f 7 0 512 10 0 0 0 0 0 0 0 .5 .5 .5 0 0  ; HARMONICS 8,9,10
f 8 0 512 10 0 0 0 0 0 0 0 0 .5 .5 .5 0  ; HARMONICS 9,10,11
f 9 0 512 10 0 0 0 0 0 0 0 0 0 .5 .5 .5  ; HARMONICS 10,11,12

; MASKING SPECTRAL AND VIRTUAL PITCH

; RANDOM HARMONICS 2 - 6
t 0 75
;    p1      p2      p3    p4       p5       p6
; inst strt  isus amp ifc    ifunc
i 1    1.00  .5   76  261.63 1
i 1    2.00  .5   76  329.63 3
i 1    3.00  .5   76  293.66 1
i 1    4.00  .75  76  196.00 2
i 1    5.50  .5   76  261.63 2
i 1    6.50  .5   76  293.66 3
i 1    7.50  .5   76  329.63 1
i 1    8.50  .75  76  261.63 2
i 1    10.00 .5   76  329.63 1
i 1    11.00 .5   76  293.66 3
i 1    12.00 .5   76  261.63 2
i 1    13.00 .75  76  196.00 2
i 1    14.50 .5   76  261.63 1
i 1    15.50 .5   76  293.66 1
i 1    16.50 .5   76  329.63 3
i 1    17.50 .75  76  261.63 1
s
; RANDOM HARMONICS 5 - 9

t 0 75
;    p1      p2      p3    p4       p5       p6
; inst strt  isus amp ifc    ifunc
i 1    1.00  .5   76  261.63 4
i 1    2.00  .5   76  329.63 6
i 1    3.00  .5   76  293.66 5
i 1    4.00  .75  76  196.00 5
i 1    5.50  .5   76  261.63 5
i 1    6.50  .5   76  293.66 4
i 1    7.50  .5   76  329.63 6
i 1    8.50  .75  76  261.63 4
i 1    10.00 .5   76  329.63 5
i 1    11.00 .5   76  293.66 6
i 1    12.00 .5   76  261.63 4
i 1    13.00 .75  76  196.00 4
i 1    14.50 .5   76  261.63 5
i 1    15.50 .5   76  293.66 4
i 1    16.50 .5   76  329.63 6
i 1    17.50 .75  76  261.63 6
s
; RANDOM HARMONICS 8 - 12

t 0 75
;    p1      p2      p3    p4       p5       p6
; inst strt  isus amp ifc    ifunc
i 1    1.00  .5   76  261.63 9
i 1    2.00  .5   76  329.63 7
i 1    3.00  .5   76  293.66 7
i 1    4.00  .75  76  196.00 8
i 1    5.50  .5   76  261.63 9
i 1    6.50  .5   76  293.66 7
i 1    7.50  .5   76  329.63 8
i 1    8.50  .75  76  261.63 8
i 1    10.00 .5   76  329.63 9
i 1    11.00 .5   76  293.66 7
i 1    12.00 .5   76  261.63 9
i 1    13.00 .75  76  196.00 7
i 1    14.50 .5   76  261.63 7
i 1    15.50 .5   76  293.66 8
i 1    16.50 .5   76  329.63 9
i 1    17.50 .75  76  261.63 7

e
</CsScore>
</CsoundSynthesizer>
