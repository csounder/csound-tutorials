<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-neworbits.csd: Orbits on Three Surfaces
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ORCHESTRA

; ORBITS TRACED ON COMPLEX 3D SURFACES
; z=sin^2*(sqrt(x^2+y^2))
          instr     1

idur      =         p3
iamp      =         p4
ifqc      =         cpspch(p5)

kdclick   linseg    0, .002, iamp, idur-.004, iamp, .002, 0

krsize    linseg    .5, idur*.5, 5, idur*.5, .5  ; SWEEPS BOTH RADIUS SIZE AND CIRCLE CENTER
krad0     oscil     krsize, 1, 1
krad1     =         krad0+6                      ; MAKE A POSITIVE RADIUS.

ax0       oscil     krad1, ifqc, 1, .25          ; COSINE
ax        =         ax0+krsize
ay0       oscil     krad1, ifqc, 1               ; SINE
ay        =         ay0-krsize

az1       =         sin(sqrt(ax*ax+ay*ay))       ; COMPUTE THE SURFACE
az        =         az1*az1-.5

          outs      az*kdclick, az*kdclick

          endin

; z=ln(x^2+y^2)
          instr     2

idur      =         p3
iamp      =         p4
ifqc      =         cpspch(p5)

kdclick   linseg    0, .002, iamp, idur-.004, iamp, .002, 0

krsize    linseg    .5, idur*.5, 5, idur*.5, .5
krad0     oscil     krsize, 1, 1
krad1     =         krad0+6

ax0       oscil     krad1, ifqc, 1, .25          ; COSINE
ax        =         ax0+krsize
ay0       oscil     krad1, ifqc, 1               ; SINE
ay        =         ay0-krsize

az        =         log(ax*ax+ay*ay)-4

          outs      az*kdclick, az*kdclick

          endin

; z=-5*x/(x^2+y^2+1)
          instr     3

idur      =         p3
iamp      =         p4
ifqc      =         cpspch(p5)

kdclick   linseg    0, .002, iamp, idur-.004, iamp, .002, 0

krsize    linseg    .5, idur*.5, 5, idur*.5, .5
krad0     oscil     krsize, 1, 1
krad1     =         krad0+6

ax0       oscil     krad1, ifqc, 1, .25          ; COSINE
ax        =         ax0+krsize
ay0       oscil     krad1, ifqc, 1               ; SINE
ay        =         ay0-krsize

az        =         -5*ax/(ax*ax+ay*ay+1)

          outs      az*kdclick, az*kdclick

          endin
</CsInstruments>
<CsScore>
; SCORE
f 1 0 8192 10 1

;   Sta Dur Amp   Pch
i 1 0   2   .61   8.00
i 2 2   2   .0305 8.00
i 3 4   2   .153  8.00
</CsScore>
</CsoundSynthesizer>
