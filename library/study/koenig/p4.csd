<CsoundSynthesizer>
; Eight tones, chosen with a window that moves
; Study Room Koenig, Dr.B's Csound Instrument Library
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

gaL    init 0
gaR    init 0
giSine ftgen 0, 0, 16384, 10, 1
; a row of steps. Slow, it is a melody. Fast, it is a wave
opcode Steps, a, kkikk
 kn, kcyc, itab, kbase, krange xin
 aph   phasor kcyc
 asi   table aph*kn, itab                 ; no interpolation: it jumps from step to step
 kst   downsamp asi
 kst   portk kst, .004
 kfa   = limit((log(max(.05, kcyc))-log(11))/(log(30)-log(11)), 0, 1)
 kcp   = kbase*2^(kst*krange/12)
 am    oscili 1.4*kcp, kcp*2, giSine
 amel  oscili .3, kcp+am, giSine
 awav  = asi-.5
 awav  dcblock2 awav
 awav  tone awav, 7000
       xout amel*sqrt(1-kfa)+awav*.5*sqrt(kfa)
endop
; sound out of numbers. 16 segments, each with 8 levels and 8 lengths, joined by straight lines
opcode Segments, a, ikkk
 itab, kuse, kpr, kslow xin
       setksmps 1
 kdk[] init 16
 kx    init 0
 kgo   init 0
 kin   init 0
 kpt   init 8
 kseg  init 0
 kpos  init 99
 krep  init 0
 kcnt  init 0
 if kgo <= 0 then
  if kpt >= 8 then
   kpt = 0
   kn  = limit(int(kuse), 1, 16)
   if kpr == 0 then                       ; alea
    kseg = int(random:k(0, kn-.001))
   elseif kpr == 1 then                   ; series
    if kpos >= kn then
     kpos = 0
     ki   = 0
     while ki < 16 do
      kdk[ki] = ki
      ki  += 1
     od
    endif
    kj   = kpos+int(random:k(0, kn-kpos-.001))
    kh   = kdk[kj]
    kdk[kj] = kdk[kpos]
    kdk[kpos] = kh
    kseg = kh
    kpos += 1
   elseif kpr == 2 then                   ; group
    if krep <= 0 then
     krep = int(random:k(6, 40))
     kseg = int(random:k(0, kn-.001))
    endif
    krep -= 1
   elseif kpr == 3 then                   ; tendency
    kce  = (kn-1)*(.5-.5*cos(kcnt*.004))
    kseg = limit(int(kce+random:k(-1.2, 1.99)), 0, kn-1)
   else                                   ; sequence
    kseg = kcnt % kn
   endif
   kcnt += 1
  endif
  kgo  tablekt kseg*16+8+kpt, itab
  kto  tablekt kseg*16+kpt, itab
  kgo  = max(2, int(kgo*kslow))
  kin  = (kto-kx)/kgo
  kpt += 1
 endif
 kx   += kin
 kgo  -= 1
 asi   = kx
       xout asi
endop

instr 2                              ; the second player: a string
kt     line p4, p3, p4+p3
ke     = min(1, max(0, (p8-kt)*40))
a1     pluck .5, p7, p7, 0, 1
a1     butterlp a1, 1200+p7*3+5000*p5
aL     = a1*interp(ke)*.62
aR     = aL
gaL    = gaL+aL*sqrt(limit(2*(1-p6), 0, 1))*p5
gaR    = gaR+aR*sqrt(limit(2*p6, 0, 1))*p5
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.8, 7000
       outs tanh((gaL+awL*0.2)*1), tanh((gaR+awR*0.2)*1)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 2 0.3 0.5 0 0.81 0.5 146.832 0.5
i 2 0.58 0.5 0 0.81 0.5 146.832 0.5
i 2 0.86 0.5 0 0.81 0.5 220 0.5
i 2 1.14 0.5 0 0.81 0.5 195.998 0.5
i 2 1.42 0.5 0 0.81 0.5 261.626 0.5
i 2 1.7 0.5 0 0.81 0.5 261.626 0.5
i 2 1.98 0.5 0 0.81 0.5 261.626 0.5
i 2 2.26 0.5 0 0.81 0.5 261.626 0.5
i 2 2.54 0.5 0 0.81 0.5 220 0.5
i 2 2.82 0.5 0 0.81 0.5 195.998 0.5
i 2 3.1 0.5 0 0.81 0.5 195.998 0.5
i 2 3.38 0.5 0 0.81 0.5 220 0.5
i 2 3.66 0.5 0 0.81 0.5 261.626 0.5
i 2 3.94 0.5 0 0.81 0.5 329.628 0.5
i 2 4.22 0.5 0 0.81 0.5 261.626 0.5
i 2 4.5 0.5 0 0.81 0.5 261.626 0.5
i 2 4.78 0.5 0 0.81 0.5 369.994 0.5
i 2 5.06 0.5 0 0.81 0.5 369.994 0.5
i 2 5.34 0.5 0 0.81 0.5 369.994 0.5
i 2 5.62 0.5 0 0.81 0.5 369.994 0.5
i 2 5.9 0.5 0 0.81 0.5 329.628 0.5
i 2 6.18 0.5 0 0.81 0.5 369.994 0.5
i 2 6.46 0.5 0 0.81 0.5 329.628 0.5
i 2 6.74 0.5 0 0.81 0.5 493.883 0.5
i 2 7.02 0.5 0 0.81 0.5 261.626 0.5
i 2 7.3 0.5 0 0.81 0.5 369.994 0.5
i 2 7.58 0.5 0 0.81 0.5 329.628 0.5
i 2 7.86 0.5 0 0.81 0.5 369.994 0.5
i 2 8.14 0.5 0 0.81 0.5 369.994 0.5
i 2 8.42 0.5 0 0.81 0.5 369.994 0.5
i 2 8.7 0.5 0 0.81 0.5 369.994 0.5
i 2 8.98 0.5 0 0.81 0.5 587.33 0.5
i 90 0 11
e
</CsScore>
</CsoundSynthesizer>
