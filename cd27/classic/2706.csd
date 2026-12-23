<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2706.csd: A Compressor That Looks Ahead
; Erez Webman. From The Csound Book, CD-ROM chapter 27. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

          instr     1                 ; READ THE SOUND FILE, FOR ALL
gasig     diskin2   "guitar.wav", 1
          endin

          instr     2                 ; LOOK-AHEAD PEAK DETECTION NET
ilookahd  =         p4                ; LOOK-AHEAD WINDOW, IN SECONDS
idetid    =         p5                ; ID OF THIS DETECTOR, FROM 0
idetnum   =         p6                ; NUMBER OF DETECTORS, UP TO 10
ioverlap  =         4/sr
idelta    =         2/sr
; WINDOW SIZE OF THIS DETECTOR, IN SECONDS
iwinsize  =         (idetid == idetnum-1 ? ilookahd/idetnum-idelta : ilookahd/idetnum+ioverlap)
idelay    =         ilookahd*1000*idetid/idetnum
kptime    init      0                 ; TIME OF THE CURRENT PEAK
kpval     init      0                 ; ITS VALUE
ktime     line      0, p3, p3
gklap0    init      0
gklap1    init      0
gklap2    init      0
gklap3    init      0
gklap4    init      0
gklap5    init      0
gklap6    init      0
gklap7    init      0
gklap8    init      0
gklap9    init      0
; THE SIGNAL, LATER FOR EVERY DETECTOR
ain       vdelay    gasig, idelay, idelay+1
kin       downsamp  ain
kin       =         abs(kin)
; IF THE PEAK HAS EXPIRED, REPLACE IT WITH THE CURRENT LEVEL
kpval     =         (kptime < ktime-iwinsize ? kin : kpval)
kptime    =         (kptime < ktime-iwinsize ? ktime : kptime)
; IF THE CURRENT SAMPLE IS HIGHER, IT IS THE NEW PEAK
kptime    =         (kin >= kpval ? ktime : kptime)
kpval     =         (kin >= kpval ? kin : kpval)
; UPDATE THE LIST OF PEAKS
gklap0    =         (idetid == 0 ? kpval : gklap0)
gklap1    =         (idetid == 1 ? kpval : gklap1)
gklap2    =         (idetid == 2 ? kpval : gklap2)
gklap3    =         (idetid == 3 ? kpval : gklap3)
gklap4    =         (idetid == 4 ? kpval : gklap4)
gklap5    =         (idetid == 5 ? kpval : gklap5)
gklap6    =         (idetid == 6 ? kpval : gklap6)
gklap7    =         (idetid == 7 ? kpval : gklap7)
gklap8    =         (idetid == 8 ? kpval : gklap8)
gklap9    =         (idetid == 9 ? kpval : gklap9)
          endin

          instr     3                 ; ENVELOPE FOLLOWER AND COMPRESSOR
ithresh   =         p4                ; THRESHOLD, IN DB (0 OR LESS)
iratio    =         1/p5              ; RATIO, 1 OR MORE
iattack   =         1/p6              ; ATTACK, IN SECONDS
irelease  =         p7                ; RELEASE, IN SECONDS
ireamp    =         ampdb(p8)         ; COMPENSATION, IN DB
ilookahd  =         p9                ; LOOK-AHEAD, IN SECONDS
irelcrvi  =         2                 ; TABLE OF THE RELEASE CURVE
irelcrvs  =         4096              ; ITS SIZE
idelay    =         ilookahd*1000
krtime    init      0                 ; START OF THIS RELEASE STAGE
kpval     init      0                 ; VALUE OF THE CURRENT PEAK
kenv      init      0
ktime     line      0, p3, p3
ain       vdelay    gasig, idelay, idelay+1
kin       downsamp  ain
kin       =         abs(kin)
; THE HIGHEST LOOK-AHEAD PEAK
klapval   =         gklap0
klapval   =         (gklap1 > klapval ? gklap1 : klapval)
klapval   =         (gklap2 > klapval ? gklap2 : klapval)
klapval   =         (gklap3 > klapval ? gklap3 : klapval)
klapval   =         (gklap4 > klapval ? gklap4 : klapval)
klapval   =         (gklap5 > klapval ? gklap5 : klapval)
klapval   =         (gklap6 > klapval ? gklap6 : klapval)
klapval   =         (gklap7 > klapval ? gklap7 : klapval)
klapval   =         (gklap8 > klapval ? gklap8 : klapval)
klapval   =         (gklap9 > klapval ? gklap9 : klapval)
; CALCULATE THE RELEASE VALUE
kindex    =         irelcrvs*(ktime-krtime)/irelease
kindex    =         (kindex >= irelcrvs-1 ? irelcrvs-1 : kindex)
kweight   tablei    kindex, irelcrvi
krval     =         kweight*kpval
; IF A HIGHER PEAK IS COMING, FREEZE THE ENVELOPE
krval     =         (klapval >= kenv ? kenv : krval)
krtime    =         (klapval >= kenv ? ktime : krtime)
kpval     =         (klapval >= kenv ? kenv : kpval)
; UPDATE THE ENVELOPE
kenv      =         krval
          if        krval > kin kgoto noattack
kpval     =         kin               ; A NEW PEAK
kenv      =         kin
krtime    =         ktime
noattack:
; HARD-KNEE GAIN REDUCTION UNIT
kenvd     =         dbamp(kenv+.000001)
kreduce   =         (kenvd >= ithresh ? (kenvd-ithresh)*(iratio-1) : 0)
areduce   interp    kreduce
areduce   butterlp  areduce, iattack  ; APPLY THE ATTACK
aout      =         ain*ampdb(areduce)*ireamp
          outall    aout
          endin
</CsInstruments>
<CsScore>
f2   0  4097  6 1 4097 0 ; RELEASE CURVE

; ins  strt  dur
i 1    0     5
i 1    5.2   5
; ins  strt  dur   ahead  id  number
i 2    0     5.05  .05    0   10
i 2    0     5.05  .05    1   10
i 2    0     5.05  .05    2   10
i 2    0     5.05  .05    3   10
i 2    0     5.05  .05    4   10
i 2    0     5.05  .05    5   10
i 2    0     5.05  .05    6   10
i 2    0     5.05  .05    7   10
i 2    0     5.05  .05    8   10
i 2    0     5.05  .05    9   10
i 2    5.2   5.05  .05    0   10
i 2    5.2   5.05  .05    1   10
i 2    5.2   5.05  .05    2   10
i 2    5.2   5.05  .05    3   10
i 2    5.2   5.05  .05    4   10
i 2    5.2   5.05  .05    5   10
i 2    5.2   5.05  .05    6   10
i 2    5.2   5.05  .05    7   10
i 2    5.2   5.05  .05    8   10
i 2    5.2   5.05  .05    9   10
; ins  strt  dur   thresh  ratio  attack  release  comp  ahead
i 3    0     5.05  -20     4      .001    .1       6     .05
i 3    5.2   5.05  -30     8      .001    .03      14    .05
</CsScore>
</CsoundSynthesizer>
