<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2707.csd: Compressor, Gate, Expander: One Table
; Erez Webman. From The Csound Book, CD-ROM chapter 27. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

          instr     1
itrans    =         p4                ; TABLE OF THE TRANSFER FUNCTION
iattack   =         p5                ; ATTACK TIME, IN SECONDS
irelease  =         p6                ; RELEASE TIME, IN SECONDS
ireamp    =         ampdb(p7)         ; COMPENSATION, IN DB
ain       diskin2   "speech.wav", 1
; 3. ENVELOPE FOLLOWER. 3.1 INITIALIZATION
irelcrvi  =         2                 ; TABLE OF THE RELEASE CURVE
irelcrvs  =         4096              ; ITS SIZE
kptime    init      0                 ; TIME OF THE LAST PEAK
kpeak     init      0                 ; ITS VALUE
ktime     line      0, p3, p3         ; A CLOCK
; 3.2 MAIN ENVELOPE FOLLOWER
kin       downsamp  ain
kin       =         abs(kin)
; 3.3 CALCULATE THE RELEASE WEIGHT
kindex    =         irelcrvs*(ktime-kptime)/irelease
kindex    =         (kindex >= irelcrvs-1 ? irelcrvs-1 : kindex)
kweight   tablei    kindex, irelcrvi
krval     =         kweight*kpeak
          if        krval > kin kgoto releasestage
; 3.4 ATTACK STAGE: A NEW PEAK
kptime    =         ktime
kpeak     =         kin
kenv      =         kin
          kgoto     cont
; 3.5 RELEASE STAGE
releasestage:
kenv      =         krval             ; FOLLOW THE RELEASE CURVE
cont:
; 4. GAIN REDUCTION UNIT
iatckfr   =         1/iattack
kenvd     =         dbamp(kenv+.000001)
; THE TRANSFER FUNCTION: INPUT LEVEL TO OUTPUT LEVEL, IN DB
koutd     tablei    kenvd+96, itrans
areduce   interp    koutd-kenvd
areduce   butterlp  areduce, iatckfr
aout      =         ain*ampdb(areduce)*ireamp
          outall    aout
          endin
</CsInstruments>
<CsScore>
f2   0  4097  6 1 4097 0                               ; RELEASE CURVE
f11  0  97    -7 -96 96 0                              ; OUTPUT = INPUT
f12  0  97    -7 -96 66 -30 6 -25 6 -21 6 -18.5 12 -16 ; SOFT-KNEE COMPRESSOR
f13  0  97    -7 -96 60 -96 0 -36 36 0                 ; NOISE GATE, BELOW -36 DB
f14  0  97    -7 -96 36 -90 20 -40 20 -20 20 -13       ; COMPRESSOR AND EXPANDER
f15  0  97    -7 -96 26 -50 46 -26 24 0                ; INVERSE EXPANDER

; NO CHANGE
; ins  strt  dur  table  attack  release  comp
i 1    0     6    11     .001    .1       0

; SOFT-KNEE COMPRESSOR
; ins  strt  dur  table  attack  release  comp
i 1    6.2   6    12     .001    .1       9

; NOISE GATE
; ins  strt  dur  table  attack  release  comp
i 1    12.4  6    13     .001    .1       0

; COMPRESSOR AND EXPANDER
; ins  strt  dur  table  attack  release  comp
i 1    18.6  6    14     .001    .1       6

; INVERSE EXPANDER
; ins  strt  dur  table  attack  release  comp
i 1    24.8  6    15     .001    .1       0
</CsScore>
</CsoundSynthesizer>
