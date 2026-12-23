<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3402.csd: The Torus Map as Finger Cymbals
; John ffitch. From The Csound Book, CD-ROM chapter 34. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gicym1    init      .3
gicym2    init      .3

          instr     2                 ; SEVEN CYMBALS, FROM THE TORUS MAP
iK        =         1+p4/10000        ; K GROWS THROUGH THE PIECE
; THE TORUS MAP, ONCE FOR THE WHOLE GESTURE
gicym1    =         gicym1+iK*sin(gicym2)
gicym1    =         gicym1-6.283185307179586*floor(gicym1/6.283185307179586)
gicym2    =         gicym2+gicym1
gicym2    =         gicym2-6.283185307179586*floor(gicym2/6.283185307179586)
ipitch    =         gicym1+9          ; BASIC PITCH OF THE GESTURE
ispeed    =         .75*gicym2/3.141592653589793 ; ITS SPEED
ipan      =         frac(ispeed*100)  ; MORE DIGITS OF THE SPEED
itime     =         0
icount    =         0
while icount < 7 do
; THE TORUS MAP, ONCE FOR EVERY NOTE
gicym1    =         gicym1+iK*sin(gicym2)
gicym1    =         gicym1-6.283185307179586*floor(gicym1/6.283185307179586)
gicym2    =         gicym2+gicym1
gicym2    =         gicym2-6.283185307179586*floor(gicym2/6.283185307179586)
inext     =         ispeed+gicym1/3.141592653589793
          event_i   "i", 7, itime*.27, (10+inext)*.27, ipitch+.1*gicym2/3.141592653589793, .22, ipan
itime     =         itime+inext
icount    =         icount+1
od
          endin

          instr     7                 ; FINGER CYMBALS
; FINGER CYMBALS WHEN HIGH F, LOWER PITCHES INTERESTING TOO
i1        =         cpsoct(p4)
k1        expseg    .0001,.05,p5,p3-.05,.0001 ; ENV
k2        linseg    1.69,.1,1.75,p3-.1,1.69 ; POWER TO PARTIALS
a1        foscil    k1,i1,1,2.01,k2,1
aleft     =         a1*p6
aright    =         a1*(1-p6)
          outch     1, aleft, 2, aright
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; SINE

; ins  strt  dur  beat
i 2    0     1    0
i 2    5     1    100
i 2    10    1    200
i 2    15    1    400
i 2    20    1    600
i 2    25    1    766
f0 32
</CsScore>
</CsoundSynthesizer>
