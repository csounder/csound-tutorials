<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-mikelson-wind.csd: Wind
; Hans Mikelson. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Wind Noise
; Hans Mikelson November 2011

; Wind Noise
          instr     64

idur      =         p3                  ; Duration
iamp      =         p4*2                ; Amplitude
ifqc      =         cpspch(p5)          ; Pitch to frequency
ipanr     =         sqrt(p6)            ; Pan right
ipanl     =         sqrt(1-p6)          ; Pan left
idstgn    =         p9                  ; Distortion gain (Fqc)
iamt      =         p10                 ; Amount of effect
iq        =         p11                 ; Resonance

ay        init      p7                  ; Initial Y value
ax        init      p8                  ; Initial X value
ajz       init      0                   ; z jerk
aaz       init      0                   ; z acceleration
avz       init      0                   ; z velocity
apz       init      0                   ; z position
ih        init      p12                 ; diff eq step size
ilk       init      .999

kamp      linseg    0, idur*.3, 1, idur*.4, 1, idur*.3, 0

; This part generates fractal noise similar to static.
axx       =         .004*ax + ay        ; This is the dynammical system
ay        =         (-1/ay - ay)/ax     ; save X and restore after y is
ax        =         axx                 ; updated.

; This part uses the noise as a source for 4th derivative
; positioning of a particle. Basically this acts like a
; filter.
ajz       =         ilk*(ajz + ay*ih)   ; Update Jerk da/dt
aaz       =         ilk*(aaz + ajz*ih)  ; Update Acceleration dv/dt
avz       =         ilk*(avz + aaz*ih)  ; Update Velocity dx/dt
apz       =         apz + avz*ih        ; Update Position

abpz      buthp     apz, 5              ; Remove any DC offsets

; At this point abpz should be a bit like a Sample/Hold
; random LFO that has been low pass filtered.

anz       noise     1, 0                ; Make some noise

; Get the cut off frequency
; idstgn is a pre-distortion (tanh) gain that determines
; how frequently the static is generated.
; iamt controls the amount of the amplitude of the

; frequency modulation signal before it is added to the
; central frequency which is used for cut off.

afco      =         ifqc + tanh(abpz*.01*idstgn/iamt)*ifqc*iamt

afnz      rezzy     anz, afco, iq

          outs      afnz*iamp*ipanl*kamp, -afnz*iamp*ipanr*kamp ; Amplify and output

          endin
</CsInstruments>
<CsScore>
; Wind Noise
; by Hans Mikelson November, 2011
f 1 0 65536 10 1

; Wind Noise
;    Sta Dur Amp  Pitch Pan XSeed YSeed Fqc Amt Q    H
i 64 0   46  1.28 7.00  0.3 -.3   3.4   10  .2  20   .0002
i 64 12  22  1.07 8.00  0.9 .22   -.23  2   .3  30   .0005
i 64 16  16  .977 8.03  0.2 .10   -.12  4   .1  40   .0011
i 64 20  12  .366 9.00  0.7 1.3   -2.4  8   .5  80   .0008
i 64 32  8   .244 9.03  0.4 .256  .45   12  .6  70   .0012
i 64 36  11  .366 10.00 0.8 .56   -.55  16  .3  10   .0010
i 64 38  21  .977 7.05  0.5 -.56  1.55  1   .4  150  .0020
i 64 45  11  .305 10.07 0.3 1.6   -1.52 20  .2  250  .0025
i 64 50  18  .61  8.05  0.9 -.6   .083  1   .1  1000 .0002
i 1  0   10
</CsScore>
</CsoundSynthesizer>
