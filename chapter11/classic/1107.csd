<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1107.csd: Vowel Sounds from Five Formant Filters
; Rajmil Fischman, 1997. From The Csound Book, chapter 11. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1107                     ; FIVE PARALLEL BANDPASS FILTERS
idur      =         p3                       ; DURATION
iamp      =         p4                       ; AMPLITUDE
ifreq     =         p5                       ; FREQUENCY OF FUNDAMENTAL
iatt      =         p6                       ; ATTACK
idec      =         p7                       ; DECAY
iffl      =         p5/5                     ; MAXIMUM FREQUENCY FLUCTUATION
iinh      =         int(sr/2/(p5+iffl))      ; MAXIMUM NUMBER OF HARMONICS
iplfunc   =         1                        ; FUNCTION TABLE FOR BUZZ (SINE)
irfmin    =         p8                       ; MINIMUM RANDOM RATE
irfl      =         p9-p8                    ; MAXIMUM FLUCTUATION
irfunc    =         2                        ; FLUCTUATION FUNCTION
if1cf     =         500                      ; FORMANT 1: CENTER FREQUENCY
if1cff    =         100                      ;            CENTER FREQUENCY FLUCTUATION
if1bw     =         30                       ;            BANDWIDTH
if2cf     =         1000                     ; FORMANT 2: CENTER FREQUENCY
if2cff    =         200                      ;            CENTER FREQUENCY FLUCTUATION
if2bw     =         40                       ;            BANDWIDTH
if3cf     =         2000                     ; FORMANT 3: CENTER FREQUENCY
if3cff    =         300                      ;            CENTER FREQUENCY FLUCTUATION
if3bw     =         80                       ;            BANDWIDTH
if4cf     =         3500                     ; FORMANT 4: CENTER FREQUENCY
if4cff    =         500                      ;            CENTER FREQUENCY FLUCTUATION
if4bw     =         200                      ;            BANDWIDTH
if5cf     =         4800                     ; FORMANT 5: CENTER FREQUENCY
if5cff    =         800                      ;            CENTER FREQUENCY FLUCTUATION
if5bw     =         400                      ;            BANDWIDTH

kenv      linen     iamp, iatt, idur, idec   ; OVERALL ENVELOPE
krand     oscil1i   0, .5, idur, irfunc      ; OSCIL BETWEEN -.5 AND .5
krand     =         krand+.5                 ; CORRECT BETWEEN 0 AND 1
krfl      =         irfmin+irfl*krand        ; RATE OF RANDOM GENERATORS
k1        randi     1, krfl, .12             ; ONE RANDOM GENERATOR FOR
k2        randi     1, krfl, .23             ; EACH FILTER, EACH WITH A
k3        randi     1, krfl, .34             ; DIFFERENT SEED
k4        randi     1, krfl, .45
k5        randi     1, krfl, .56
kfrnd     =         ifreq+iffl*krand         ; FREQUENCY FLUCTUATION
apulse    buzz      1, kfrnd, iinh, iplfunc  ; PULSE GENERATOR
afilt1    reson     apulse, if1cf+k1*if1cff, if1bw*(1+k1), 0
afilt2    reson     apulse, if2cf+k2*if2cff, if2bw*(1+k2), 0
afilt3    reson     apulse, if3cf+k3*if3cff, if3bw*(1+k3), 0
afilt4    reson     apulse, if4cf+k4*if4cff, if4bw*(1+k4), 0
afilt5    reson     apulse, if5cf+k5*if5cff, if5bw*(1+k5), 0
afilt     =         afilt1+afilt2+afilt3+afilt4+afilt5 ; MIX FILTER OUTPUTS
abal      oscil     1, ifreq, iplfunc        ; SINEWAVE CONTROL SIGNAL
asig      balance   afilt, abal              ; OUTPUT BALANCE
          outall    kenv*asig                ; OUTPUT
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                       ; sine wave
f2   0  512   7 0 50 .6 50 .8 50 .3 50 .7 50 .9 50 .4 50 .1 50 .01 62 .2 ; pitch and random-rate changes

; one short sound
; ins   strt  dur  amp    frq  atk  dec  minr  maxr
i 1107  0     .5   0.15   70   .1   .1   10    15

; three together
; ins   strt  dur  amp    frq  atk  dec  minr  maxr
i 1107  1     5    0.075  490  4    .5   40    45
i 1107  1     5    0.075  615  4    .5   40    45
i 1107  3.5   7    0.075  60   .5   1.5  3     50
</CsScore>
</CsoundSynthesizer>
