<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-travis-planets.csd: One Planet, Three Stars
; Hans Mikelson. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     14
          setksmps  1

kampenv   linseg    0, .001, p4, p3-.002, p4, .001, 0
ifr       =         1                         ; Friction
ih        =         p5                        ; Step

; Planet 1
kx        init      p11
ky        init      p12
kz        init      p13
kvx       init      p14
kvy       init      p15
kvz       init      p16
; Star 1
imass1    init      p6
is1x      init      0
is1y      init      0
is1z      init      p9
; Star 2
imass2    init      p7
is2x      init      0
is2y      init      0
is2z      init      -p9
; Star 3
imass3    init      p8
is3x      init      p10
is3y      init      p10
is3z      init      0

; Calculate distance to Star 1
kdx       =         is1x-kx
kdy       =         is1y-ky
kdz       =         is1z-kz
ksqradius =         kdx*kdx+kdy*kdy+kdz*kdz+1
kradius   =         sqrt(ksqradius)
; Determine Acceleration due to Star 1
kax       =         imass1/ksqradius*kdx/kradius
kay       =         imass1/ksqradius*kdy/kradius
kaz       =         imass1/ksqradius*kdz/kradius
; Cacl. to Star 2
kdx       =         is2x-kx
kdy       =         is2y-ky
kdz       =         is2z-kz
ksqradius =         kdx*kdx+kdy*kdy+kdz*kdz+1
kradius   =         sqrt(ksqradius)
; Determine Acceleration due to Star 2
kax       =         kax + imass2/ksqradius*kdx/kradius
kay       =         kay + imass2/ksqradius*kdy/kradius
kaz       =         kaz + imass2/ksqradius*kdz/kradius
; Cacl. to Star 3
kdx       =         is3x-kx
kdy       =         is3y-ky
kdz       =         is3z-kz
ksqradius =         kdx*kdx+kdy*kdy+kdz*kdz+1
kradius   =         sqrt(ksqradius)
; Determine Acceleration due to Star 3
kax       =         kax + imass3/ksqradius*kdx/kradius
kay       =         kay + imass3/ksqradius*kdy/kradius
kaz       =         kaz + imass3/ksqradius*kdz/kradius
; update velocity
kvx       =         ifr*kvx+ih*kax
kvy       =         ifr*kvy+ih*kay
kvz       =         ifr*kvz+ih*kaz
; update position
kx        =         kx+ih*kvx
ky        =         ky+ih*kvy
kz        =         kz+ih*kvz
anz       rand      1000

aoutx     butbp     anz*kampenv, kx*10, 10
aouty     =         ky*kampenv
aoutz     =         kz*kampenv

          outs      aoutx/32768, aouty/32768  ; +aoutz
          endin
</CsInstruments>
<CsScore>
; p1 sta dur amp h   M1 M2 M3 Sep1 Sep2 x  y  z  vx  vy  vz
i 14 0   10  100 .01 20 10 15 100  50   .1 .1 0  .5  .6  -.1  ; Planet 1
i 14 0   10  100 .01 20 10 15 100  50   1  .1 .3 1.5 -.3 -.2  ; Planet 2
i 14 0   10  100 .01 20 10 15 100  50   .1 3  .2 .2  .7  .4  ; Planet 3
</CsScore>
</CsoundSynthesizer>
