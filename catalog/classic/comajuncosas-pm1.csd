<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; comajuncosas-pm1.csd: One Mass and a Spring
; Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     2
asig      oscil     .854, 440, 3
          outall    asig
          endin

; """"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
          instr     1                   ; MASS LINKED TO GROUND (DAMPED SINE WAVE)
; coded by Josep M Comajuncosas / gelida@intercom.es
; """"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

i2pi2     =         39.47841760436      ; (2pi)^2

; SET INITIAL POSITION AND VELOCITY OF THE MASS
iv0       =         0
ix0       =         .854

; SET FREQUENCY, Z AND M
ifreq     =         cpspch(p4)
iz        =         p5
im1       =         30

; NORMALIZE (DON´T TOUCH THIS!)
iz        =         iz/(1000000000*sr)  ; Z GIVEN IN N*s/(kg*10e-9)
im1       =         im1/1000000000      ; MASS GIVEN IN kg*10e-9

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
;       freq  damping
i 1 0 2 8.00 5000
i 1 2 2 8.00 1000
i 1 4 2 8.00 200
i 1 6 2 8.00 50
i 1 8 2 8.00 10

s
i 1 0 2 6.00  100
i 1 2 2 7.00  100
i 1 4 2 8.00  100
i 1 6 2 9.00  100
i 1 8 2 10.00 100
e
</CsScore>
</CsoundSynthesizer>
