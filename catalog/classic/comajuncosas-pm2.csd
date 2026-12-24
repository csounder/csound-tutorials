<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; comajuncosas-pm2.csd: Two Masses in a Row
; Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; """"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
          instr     1                   ; : m1<-->m2<-->(grnd)
; coded by Josep M Comajuncosas / gelida@intercom.es
; """"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

i2pi2     =         39.47841760436      ; (2pi)^2

; SET INITIAL POSITION AND VELOCITY OF THE MASS
iv0       =         0
ix0       =         .946

; SET FREQUENCY, Z AND M
; ifreq  =       cpspch(p4)
ifreq     =         500
iz        =         p5
im1       =         30
im2       =         30

; NORMALIZE (DON'T TOUCH THIS!)
iz        =         iz/(1000000000*sr)  ; z given in N*s/(kg*10e-9)
im1       =         im1/1000000000      ; mass given in kg*10e-9
im2       =         im2/1000000000      ; mass given in kg*10e-9

; CALCULATE K ACCORDING TO GIVEN FREQ
ik        =         i2pi2*ifreq*ifreq*im1
ik        =         ik/(sr*sr)

ax1       init      ix0
axprev1   init      ix0-1000*iv0/sr

ax2       init      0
axprev2   init      0

af1       =         ik*(ax2-ax1) + iz*((ax2-axprev2)-(ax1-axprev1))
af2       =         -af1 + ik*(-ax2) + iz*(-(ax2-axprev2))

anext1    =         af1/im1 + 2*ax1-axprev1
anext2    =         af2/im2 + 2*ax2-axprev2

          outall    anext2

axprev1   =         ax1
axprev2   =         ax2
ax1       =         anext1
ax2       =         anext2
          endin
</CsInstruments>
<CsScore>
;       freq  damping
i 1 0 2 8.00 5000
i 1 2 2 8.00 1000
i 1 4 2 8.00 200
i 1 6 2 8.00 50
i 1 8 2 8.00 10
e
s
i 1 0 2 6.00  100
i 1 2 2 7.00  100
i 1 4 2 8.00  100
i 1 6 2 9.00  100
i 1 8 2 10.00 100
e
</CsScore>
</CsoundSynthesizer>
