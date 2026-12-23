<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2901.csd: A Small SubSub
; Noel Bush. From The Csound Book, CD-ROM chapter 29. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ginum     =         64                ; POINTS ON THE CURVE

          instr     1                 ; READ THE CURVE: MAKE THE SERIES R
ilow      =         7.5               ; LOWEST PITCH, IN OCTAVES
irange    =         1.75
istep     =         p5                ; STEPS FROM ONE EVENT TO THE NEXT
in        =         0
nextpoint:
ipt       =         in*istep
ix        table     ipt, 1
iy        table     ipt, 2
; TWO PITCHES, ONE FROM X AND ONE FROM Y, IN 12 STEPS PER OCTAVE
ip1       =         int((ilow+irange*ix)*12+.5)/12
ip2       =         int((ilow+irange*iy)*12+.5)/12
; HOW TIGHT IS THE CURVE HERE? THE ANGLE BETWEEN TWO STEPS
iprev     =         (ipt < 1 ? 0 : ipt-1)
inxt      =         (ipt > ginum-2 ? ginum-1 : ipt+1)
ixa       table     iprev, 1
iya       table     iprev, 2
ixb       table     inxt, 1
iyb       table     inxt, 2
ia1       =         taninv2(iy-iya, ix-ixa+.000001)
ia2       =         taninv2(iyb-iy, ixb-ix+.000001)
iturn     =         abs(ia2-ia1)
iturn     =         (iturn > 3.1416 ? 6.2832-iturn : iturn)
; A TIGHTER TURN IS A SHORTER NOTE, IN SIXTEENTHS
idur      =         int(8/(1+4*iturn)+.5)/4
idur      =         (idur < .25 ? .25 : idur)
; REACH: STEEP PARTS LOOK FAR AHEAD, OR BACK WHERE THE CURVE FALLS
ireach    =         int((iyb-iya)*70)
ireach    =         (ireach > 7 ? 7 : ireach)
ireach    =         (ireach < -7 ? -7 : ireach)
          tablew    ip1, in, 11
          tablew    ip2, in, 12
          tablew    idur, in, 13
          tablew    ireach, in, 14
          looplt    in, 1, int(ginum/istep), nextpoint
; PLAY R, OR P
          schedule  p4, 0, 1, int(ginum/istep), p6
          endin

          instr     2                 ; R: THE REFERENCE BACKGROUND
in        =         0
itime     =         0
nextr:
ip1       table     in, 11
ip2       table     in, 12
idur      table     in, 13
idur      =         idur*p5
          schedule  10, itime, idur*1.3, ip1, 0, .22
          schedule  10, itime, idur*1.3, ip2, 1, .22
itime     =         itime+idur
          looplt    in, 1, p4, nextr
          endin

          instr     3                 ; P: THE SERIES THAT R BECOMES
in        =         0
itime     =         0
nextt:
idurt     table     in, 13            ; DURATION OF THIS ELEMENT OF R
ireach    table     in, 14
; THE LAST ELEMENT THAT THE REACH CAN TOUCH
iend      =         in+ireach
iend      =         (iend < 0 ? 0 : iend)
iend      =         (iend > p4-1 ? p4-1 : iend)
idir      =         (iend < in ? -1 : 1)
icount    =         abs(iend-in)+1
; THE DURATIONS OF THE SUBSERIES, TOGETHER
isum      =         0
iu        =         0
addup:
id        table     in+iu*idir, 13
isum      =         isum+id
          looplt    iu, 1, icount, addup
; THE INTERVALS FROM HERE TO THE END OF THE REACH
ip1t      table     in, 11
ip2t      table     in, 12
ip1e      table     iend, 11
ip2e      table     iend, 12
idiff1    =         ip1t-ip1e
idiff2    =         ip2t-ip2e
iu        =         0
nextu:
idu       table     in+iu*idir, 13
ip1       table     in+iu*idir, 11
ip2       table     in+iu*idir, 12
; D(P) = D(R) / D(SUBSERIES) * D(THIS ELEMENT OF R)
idur      =         idu/isum*idurt*p5*3
; X TAKES THE INTERVAL OF Y, AND Y THAT OF X. STAY WITHIN 7 AND 10
ipx       =         ip1+idiff2
ipy       =         ip2+idiff1
ipx       =         (ipx > 10 ? ipx-1 : ipx)
ipx       =         (ipx < 7 ? ipx+1 : ipx)
ipy       =         (ipy > 10 ? ipy-1 : ipy)
ipy       =         (ipy < 7 ? ipy+1 : ipy)
          schedule  10, itime, idur*1.5+.05, ipx, 0, .17
          schedule  10, itime, idur*1.5+.05, ipy, 1, .17
itime     =         itime+idur
          looplt    iu, 1, icount, nextu
          looplt    in, 1, p4, nextt
          endin

          instr     10                ; A PLUCKED NOTE
icps      =         cpsoct(p4)
kenv      expsegr   1, 2, .05, .1, .01
a1        pluck     p6, icps, icps, 0, 1
a1        =         a1*kenv
          outch     1, a1*(1-.7*p5), 2, a1*(.3+.7*p5)
          endin
</CsInstruments>
<CsScore>
f1   0  64    -2 0.207 0.266 0.305 0.309 0.293 0.257 0.204 0.145 0.090 0.051 0.022 0.002 0.000 0.011 0.040 0.083 0.131 0.188 0.247 0.305 0.360 0.384 0.390 0.396 0.424 0.473 0.492 0.505 0.516 0.524 0.538 0.555 0.572 0.584 0.599 0.610 0.627 0.647 0.676 0.717 0.725 0.730 0.732 0.734 0.739 0.749 0.761 0.780 0.821 0.879 0.932 0.971 0.996 1.000 0.992 0.948 0.890 0.853 0.832 0.845 0.898 0.940 0.928 0.872 ; THE DRAWING, X
f2   0  64    -2 0.548 0.549 0.603 0.681 0.754 0.815 0.843 0.838 0.808 0.750 0.683 0.610 0.532 0.456 0.389 0.337 0.291 0.274 0.282 0.302 0.292 0.222 0.145 0.067 0.000 0.028 0.101 0.177 0.254 0.331 0.406 0.481 0.556 0.632 0.708 0.784 0.859 0.932 1.000 0.990 0.912 0.835 0.757 0.679 0.601 0.524 0.448 0.375 0.321 0.315 0.349 0.408 0.478 0.556 0.633 0.682 0.677 0.618 0.546 0.472 0.445 0.495 0.565 0.554 ; THE DRAWING, Y
f11  0  64    -2 0                                                                       ; PITCHES FROM X
f12  0  64    -2 0                                                                       ; PITCHES FROM Y
f13  0  64    -2 0                                                                       ; DURATIONS
f14  0  64    -2 0                                                                       ; REACHES

; R, THE REFERENCE BACKGROUND
; ins  strt  dur  plays  step  tempo
i 1    0     1    2      2     .25

; P, MADE FROM R
; ins  strt  dur  plays  step  tempo
i 1    13    1    3      2     .25
</CsScore>
</CsoundSynthesizer>
