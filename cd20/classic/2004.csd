<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2004.csd: A String of Twenty Masses
; Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 20. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

gimaxn    =         20
; ALLOCATE SOME ZAK SPACE
          zakinit   1,4*gimaxn        ; WE SHOULD NEED A 4-DIMENSIONAL ARRAY HERE
; (ACTUAL, PREVIOUS AND NEXT POSITIONS, AND ACTUAL FORCES)
; IMAXN IS THE MAXIMUM NUMBER OF DISCRETE MASSES YOU'LL USE

          instr     1                 ; STRING WITH N MASSES. CONSTANT LINEAR DENSITY
inm       =         20                ; 18 EFFECTIVE MASSES (BOTH GROUNDS ACT LIKE INFINITE MASSES)
kndx      init      0
; SET INITIAL POSITION AND VELOCITY OF THE MASS
          ziw       .7, 3 + inm       ; INITIALIZE ONE POSITION - HERE, THE PREVIOUS POSITION OF THE 4TH MASS
          ziw       .7, 3             ; INITIALIZE ONE POSITION - HERE, THE ACTUAL POSITION OF THE 4TH MASS
; SET K, Z AND M
ik        =         p4
iz        =         p5
im        =         30
; NORMALIZE (DON'T TOUCH THIS!)
ik        =         ik/(sr*sr)
iz        =         iz/(1000000000*sr) ; Z GIVEN IN N*S/(KG*10E-9)
im        =         im/1000000000     ; MASS GIVEN IN KG*10E-9
; CALCULATE ACTUAL FORCES AND POSITIONS OF MASSES
; MASS" ON THE LEFT - GROUND
krightx   zkr       kndx +1
kprevrightx zkr       kndx + inm +1
kf        =         ik*(krightx) + iz*((krightx-kprevrightx))
          zkw       kf, kndx + 3*inm
kndx      =         kndx + 1
; CENTRAL MASSES
loop1:
kx        zkr       kndx
kprevx    zkr       kndx + inm
krightx   zkr       kndx +1
kprevrightx zkr       kndx + inm +1
kleftf    zkr       kndx + 3*inm -1
kf        =         -kleftf + ik*(krightx-kx) + iz*((krightx-kprevrightx)-(kx-kprevx))
knextx    =         kf/im + 2*kx-kprevx
          zkw       kf, kndx + 3*inm
          zkw       knextx, kndx + 2*inm
kndx      =         kndx + 1
          if        kndx<inm-1 goto loop1
; MASS" ON THE RIGHT - GROUND
kx        zkr       kndx
kprevx    zkr       kndx + inm
kleftf    zkr       kndx + 3*inm -1
kf        =         -kleftf + ik*(-kx) + iz*(-(kx-kprevx))
          zkw       kf, kndx + 3*inm
; UPDATE VARIABLES FOR NEXT PASS
kndx      =         1
loop2:
kx        zkr       kndx
knextx    zkr       kndx + 2*inm
          zkw       kx, kndx + inm
          zkw       knextx, kndx
          zkw       0, kndx + 2*inm   ; THIS SHOULDN'T BE NECESSARY (?)
          zkw       0, kndx + 3*inm   ; ID. (?)
kndx      =         kndx + 1
if        kndx      < inm -1 goto loop2
kout      zkr       3
aout      upsamp    kout              ; I'M AFRAID THIS IS THE BEST WAY TO DO IT...
          outall    aout
kndx      =         0
          endin

          instr     2                 ; CLEARS THE ZAK SPACE
zkcl      0,        4*gimaxn          ; SORRY FOR THE TRICK !
          endin
</CsInstruments>
<CsScore>
; ins  strt  dur
i 2    0     .01
; ins  strt   dur  k    damping
i 1    0.02   2    0.4  1300
; ins  strt  dur
i 2    2.02  .01
; ins  strt   dur  k    damping
i 1    2.04   2    0.3  1100
; ins  strt  dur
i 2    4.04  .01
; ins  strt   dur  k    damping
i 1    4.06   2    0.5  1800
; ins  strt  dur
i 2    6.06  .01
; ins  strt   dur  k    damping
i 1    6.08   2    0.6  600
; ins  strt  dur
i 2    8.08  .01
; ins  strt   dur  k    damping
i 1    8.1    4    0.2  500
; ins  strt  dur
i 2    12.1  .01
; ins  strt   dur  k    damping
i 1    12.12  8    0.5  300
</CsScore>
</CsoundSynthesizer>
