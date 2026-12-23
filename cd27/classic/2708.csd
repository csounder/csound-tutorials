<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2708.csd: A De-Esser
; Erez Webman. From The Csound Book, CD-ROM chapter 27. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

          instr     1                 ; DE-ESSER: A COMPRESSOR WITH A SIDE CHAIN
ithresh   =         p4
iratio    =         1/p5
iattack   =         p6
irelease  =         p7
ain       diskin2   "speech.wav", 1
; THE SIDE CHAIN: HIGH-PASS AT 1500 HZ, AND 12 DB MORE FROM 5 TO 9 KHZ
aside     butterhp  ain, 1500
aside     butterhp  aside, 1500
aess      butterbp  aside, 6700, 4000
aside     =         aside+aess*ampdb(12)
; 3. ENVELOPE FOLLOWER. 3.1 INITIALIZATION
irelcrvi  =         2                 ; TABLE OF THE RELEASE CURVE
irelcrvs  =         4096              ; ITS SIZE
kptime    init      0                 ; TIME OF THE LAST PEAK
kpeak     init      0                 ; ITS VALUE
ktime     line      0, p3, p3         ; A CLOCK
; 3.2 MAIN ENVELOPE FOLLOWER
kin       downsamp  aside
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
aout      =         ain*ampdb(areduce)
          outall    (p8 == 0 ? aout : ain-aout)
          endin
</CsInstruments>
<CsScore>
f2   0  4097  6 1 4097 0 ; RELEASE CURVE

; WITHOUT DE-ESSING
; ins  strt  dur  thresh  ratio  attack  release  what
i 1    0     6    0       1      .003    .009     0

; WITH
; ins  strt  dur  thresh  ratio  attack  release  what
i 1    6.2   6    -20     10     .003    .009     0

; ONLY WHAT IT TOOK AWAY
; ins  strt  dur  thresh  ratio  attack  release  what
i 1    12.4  6    -20     10     .003    .009     1
</CsScore>
</CsoundSynthesizer>
