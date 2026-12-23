<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2001.csd: One Mass and the Ground
; Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 20. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

          instr     1                 ; MASS LINKED TO GROUND: A DAMPED SINE WAVE
i2pi2     =         39.47841760436    ; (2PI)^2
; SET INITIAL POSITION AND VELOCITY OF THE MASS
iv0       =         0
ix0       =         .35
; SET FREQUENCY, Z AND M
ifreq     =         cpspch(p4)
iz        =         p5
im1       =         30
; NORMALIZE (DON'T TOUCH THIS!)
iz        =         iz/(1000000000*sr) ; Z GIVEN IN N*S/(KG*10E-9)
im1       =         im1/1000000000    ; MASS GIVEN IN KG*10E-9
; CALCULATE K ACCORDING TO GIVEN FREQ
ik        =         i2pi2*ifreq*ifreq*im1
ik        =         ik/(sr*sr)
ax1       init      ix0
axprev1   init      ix0-1000*iv0/sr
; CALCULATE ACTUAL FORCE AND THEN NEXT POSITION
af1       =         ik*(-ax1) + iz*(-(ax1-axprev1))
anext1    =         af1/im1 + 2*ax1-axprev1
          outall    anext1
; PREPARE FOR NEXT PASS
axprev1   =         ax1
ax1       =         anext1
          endin
</CsInstruments>
<CsScore>
; THE EFFECT OF THE DAMPING
; ins  strt  dur  pch    damping
i 1    0     1.5  8.00   5000
i 1    1.5   1.5  8.00   1000
i 1    3     1.5  8.00   200
i 1    4.5   1.5  8.00   50
i 1    6     1.5  8.00   10

; THE EFFECT OF THE RESTORING FORCE
; ins  strt  dur  pch    damping
i 1    8     1.5  6.00   100
i 1    9.5   1.5  7.00   100
i 1    11    1.5  8.00   100
i 1    12.5  1.5  9.00   100
i 1    14    1.5  10.00  100
</CsScore>
</CsoundSynthesizer>
