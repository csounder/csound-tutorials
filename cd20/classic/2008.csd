<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2008.csd: A Struck String with Hammer Action
; Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 20. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

gimaxn    =         20                ; THE MAXIMUM NUMBER OF DISCRETE MASSES YOU'LL USE
; ALLOCATE SOME ZAK SPACE
          zakinit   1,4*gimaxn        ; WE SHOULD NEED A 4-DIMENSIONAL ARRAY HERE
; (ACTUAL, PREVIOUS AND NEXT POSITIONS, AND ACTUAL FORCES)
; STRANGE STRUCK STRING. 20 MASSES! (BE PATIENT)

          instr     1                 ; AS 2005 WITH A HAMMER ACTION LINK, THE LAST ONE
; VARIABLES TO PLAY WITH : INM (<=GIMAXN), K (0 TO 1), Z
inm       =         20                ; 18 EFFECTIVE MASSES (BOTH GROUNDS ACT LIKE INFINITE MASSES)
kndx      init      1
; SET K AND Z
ik        =         p4
iz        =         p5
; NORMALIZE (DON'T TOUCH THIS!)
ik        =         ik/(sr*sr)
iz        =         iz/(1000000000*sr)
imaxx     =         .3
imaxm     =         40
imhammer  =         20
kskip     init      0
          if        kskip==1 kgoto noinitveloc
; INITIALIZE POSITIONS WITH A WAVEFORM (F2)
; INITIAL VELOCITIES ARE SET TO 0
loop0:
kiprevx   table     kndx/inm, 2, 1
          zkw       imaxx*(kiprevx), kndx
          zkw       imaxx*(kiprevx), inm + kndx
kndx      =         kndx +1
if        kndx      < inm -1 goto loop0
kndx      =         0
kskip     =         1
noinitveloc:
; CALCULATE ACTUAL FORCES AND POSITIONS OF MASSES
; MASS" ON THE LEFT - GROUND
krightx   zkr       kndx +1
kprevrightx zkr       kndx + inm +1
kf        =         ik*(krightx) + iz*((krightx-kprevrightx))
          zkw       kf, kndx + 3*inm
kndx      =         kndx + 1
; CENTRAL MASSES
loop1:
; INITIALIZE MASSES (F1)
km        tablei    kndx/inm, 1, 1
km        =         imaxm*(km+1)/2    ; FOR A TABLE IN (-1,1) - MASSES MUST BE > 0!
km        =         km/1000000000     ; DON'T TOUCH!
kx        zkr       kndx
kprevx    zkr       kndx + inm
krightx   zkr       kndx +1
kprevrightx zkr       kndx + inm +1
kleftf    zkr       kndx + 3*inm -1
kf        =         -kleftf + ik*(krightx-kx) + iz*((krightx-kprevrightx)-(kx-kprevx))
knextx    =         kf/km + 2*kx-kprevx
          zkw       kf, kndx + 3*inm
          zkw       knextx, kndx + 2*inm
kndx      =         kndx + 1
          if        kndx<inm-2 goto loop1
; LAST MASS,HAMMER-TYPE LINK & GROUND
km        tablei    kndx/inm, 1, 1
km        =         imaxm*(km+1)/2    ; FOR A TABLE IN (-1,1) - MASSES MUST BE > 0!
km        =         km/1000000000     ; DON'T TOUCH!
kleftx    =         kx
kx        =         krightx
kprevx    zkr       kndx + inm
krightx   zkr       kndx +1
kprevrightx zkr       kndx + inm +1
kleftf    =         kf
          if        kx>kleftx goto nolink
kf        =         -kleftf + ik*(krightx-kx) + iz*((krightx-kprevrightx)-(kx-kprevx))
kflast    =         -kf + ik*(-krightx) + iz*(-(krightx-kprevrightx))
          goto      next
nolink:
kf        =         -kleftf
kflast    =         ik*(-krightx) + iz*(-(krightx-kprevrightx))
next:
knextx    =         kf/km + 2*kx-kprevx
klastx    =         kflast/imhammer + 2*krightx-kprevrightx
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
kout      zkr       int(inm/2)
aout      upsamp    kout
          outall    aout
kndx      =         0
          endin

          instr     2                 ; CLEARS THE ZAK SPACE
zkcl      0,        4*gimaxn          ; SORRY FOR THE TRICK !
          endin
</CsInstruments>
<CsScore>
f1   0  1025  7 -1 1024 1 ; a linear distribution of the masses
f2   0  256   11 50       ; initial pulse to excite the string

; ins  strt   dur
i 2    0      .01
; ins  strt   dur  k    damping
i 1    0.02   2    0.4  1000
; ins  strt   dur
i 2    2.02   .01
; ins  strt   dur  k    damping
i 1    2.04   2    0.3  300
; ins  strt   dur
i 2    4.04   .01
; ins  strt   dur  k    damping
i 1    4.06   9    0.5  100
; ins  strt   dur
i 2    13.06  .01
; ins  strt   dur  k    damping
i 1    13.08  8    0.6  200
</CsScore>
</CsoundSynthesizer>
