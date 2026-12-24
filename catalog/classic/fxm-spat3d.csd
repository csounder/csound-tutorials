<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-spat3d.csd: A Sound That Moves in a Room
; Istvan Varga. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

idep      =         3

itmp      ftgen     1, 0, 64, -2, idep, 48, -1, 0.01, 0.25, 123, 1, 21.982, 0.05, 0.87, 4000.0, 0.6, 0.7, 2, 1, 1.753, \
                      0.05, 0.87, 3500.0, 0.5, 0.7, 2, 1, 15.220, 0.05, 0.87, 5000.0, 0.8, 0.7, 2, 1, 9.317, 0.05, \
                      0.87, 5000.0, 0.8, 0.7, 2, 1, 17.545, 0.05, 0.87, 5000.0, 0.8, 0.7, 2, 1, 12.156, 0.05, 0.87, \
                      5000.0, 0.8, 0.7, 2

          instr     1

a1        phasor    150                       ; oscillator
a1        butterbp  a1, 500, 200              ; filter
a1        =         taninv(a1 * 100)
a2        phasor    3                         ; envelope
a2        mirror    40*a2, -100, 5
a2        limit     a2, 0, 1
a1        =         a1 * a2 * 9000

kazim     line      0, 2.5, 360               ; move sound source around
kdist     line      1, 10, 4                  ; distance

; convert polar coordinates
kX        =         sin(kazim * 3.14159 / 180) * kdist
kY        =         cos(kazim * 3.14159 / 180) * kdist
kZ        =         0

a1        =         a1 + 0.000001 * 0.000001  ; avoid underflows

imode     =         1                         ; change this to 3 for 8 spk in a cube,
; or 1 for simple stereo

aW, aX, aY, aZ spat3d    a1, kX, kY, kZ, 1.0, 1, imode, 2, 2

aW        =         aW * 1.4142

; stereo
aL        =         aW + aY
aR        =         aW - aY

; quad (square)
; aFL     =  aW + aX + aY
; aFR     =  aW + aX - aY
; aRL     =  aW - aX + aY
; aRR     =  aW - aX - aY

; eight channels (cube)
; aUFL   =  aW + aX + aY + aZ
; aUFR   =  aW + aX - aY + aZ
; aURL   =  aW - aX + aY + aZ
; aURR   =  aW - aX - aY + aZ
; aLFL   =  aW + aX + aY - aZ
; aLFR   =  aW + aX - aY - aZ
; aLRL   =  aW - aX + aY - aZ
; aLRR   =  aW - aX - aY - aZ

          outs      aL/32768, aR/32768

          endin
</CsInstruments>
<CsScore>
; spat3d_stereo.sco
; Written by Istvan Varga
i 1 0 10
e
; spat3d_stereo.sco
</CsScore>
</CsoundSynthesizer>
