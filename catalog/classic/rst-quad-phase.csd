<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-quad-phase.csd: A Band-Limited Pulse in Quadrature
; Victor Lazzarini. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    Lagrange, aa, ak
          setksmps  (1)
aph, kn   xin
kdn       =         sin(k(aph))
          if abs(kdn) > 0.0002 then
aphn      =         aph *(2* kn + 1)
ac        =         sin(aphn)/kdn - 1
as        =         (cos(aph) - cos(aphn))/kdn
          else
ac        =         2 * kn
as        =         0
          endif
          xout      ac, as
          endop

          opcode    QuadPulse, aa, kkk
ka, kf, kn xin
aph       =         3.1415927*phasor(kf)
ac, as    Lagrange  aph, int(kn)
ksc       =         ka/(2*kn)
          xout      ac*ksc, as*ksc
          endop
          instr     1999                     ; the end
          event_i   "e", 0, 30
          endin

          instr     1
ia        =         p4                       ; amp
ifr       =         p5                       ; lowest freq
imax      =         p6                       ; max freq
kn        =         2 + (oscili(0.5, 0.2) + 0.5)*imax/ifr
kfm       =         ifr/sqrt(2)              ;
ac, as    QuadPulse ia, ifr, kn
acos      =         oscili(1, kfm, -1, .25)  ; cos
asin      =         oscili(1, kfm)           ; sine
ash       =         acos*ac - asin*as        ; ssb
aout      =         linen(ash, 0.01, p3, 0.1)
          outall    aout
          endin

          schedule(1,0,30,0.5,300,4000)
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
