<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2705.csd: A Better Envelope Follower
; Erez Webman. From The Csound Book, CD-ROM chapter 27. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

          instr     1
ithresh   =         p4                ; THRESHOLD, IN DB (-96 TO 0)
iratio    =         1/p5              ; RATIO, 1 OR MORE
iattack   =         p6                ; ATTACK TIME, IN SECONDS
irelease  =         p7                ; RELEASE TIME, IN SECONDS
ireamp    =         ampdb(p8)         ; COMPENSATION, IN DB
ain       diskin2   "guitar.wav", 1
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
kreduce   =         (kenvd >= ithresh ? (kenvd-ithresh)*(iratio-1) : 0)
areduce   interp    kreduce
areduce   butterlp  areduce, iatckfr  ; APPLY THE ATTACK RESPONSE
aout      =         ain*ampdb(areduce)*ireamp
          outall    aout
          endin
</CsInstruments>
<CsScore>
f2   0  4097  6 1 4097 0 ; RELEASE CURVE

; THE SETTINGS OF THE CHAPTER
; ins  strt  dur  thresh  ratio  attack  release  comp
i 1    0     5    -20     4      .001    .1       0

; MORE, WITH COMPENSATION
; ins  strt  dur  thresh  ratio  attack  release  comp
i 1    5.2   5    -30     6      .001    .1       12

; A SLOW ATTACK LETS THE PLUCKS THROUGH
; ins  strt  dur  thresh  ratio  attack  release  comp
i 1    10.4  5    -30     6      .05     .1       9
</CsScore>
</CsoundSynthesizer>
