<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3403.csd: The Program Composes Henon
; John ffitch. From The Csound Book, CD-ROM chapter 34. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gicym1    init      .3
gicym2    init      .3

          instr     1                 ; THE COMPOSER: THE C PROGRAM OF THE CHAPTER
; TABLE 3: FROM BEATS TO SECONDS, WITH THE ACCELERANDO OF TABLE 2
icount    =         0
isecs     =         0
while icount < 1000 do
          tableiw   isecs, icount, 3
idur1     table     icount, 2
idur2     table     icount+1, 2
isecs     =         isecs+(idur1+idur2)/2
icount    =         icount+1
od
; START WITH A GESTURE OF THE CYMBALS
          event_i   "i", 2, 0, .1, 0
ix        =         0
iy        =         0
ibeat     =         1
inext     =         0                 ; THE NEXT BEAT OF THE 4/4
icount    =         0
while icount < 500 do
ipitch    =         7.7+ix*2.4
ibeat     =         ibeat+int(abs(10*iy))
; THE FIRST NOTE ON OR AFTER A BEAT IS LOUDER
iamp      =         8000
if ibeat >= inext then
iacc      table     int(ibeat/8)%4, 5
iamp      =         iamp+iacc
inext     =         inext+8
endif
ion       tablei    ibeat, 3
ioff      tablei    ibeat+20, 3
          event_i   "i", 10+icount%6, ion, ioff-ion, int(ipitch*100+.5)/100, p4*iamp/32768, .15
; A LOW NOTE CALLS THE CYMBALS
if ipitch < 5 then
          event_i   "i", 2, ion, .1, ibeat+1
endif
; THE HENON MAP
ixold     =         ix
ix        =         iy+1-(1.4*(ixold*ixold))
iy        =         .3*ixold
icount    =         icount+1
od
; REINFORCE THE LAST NOTE
ioff      tablei    ibeat+40, 3
          event_i   "i", 7, ion, 5, ipitch+1, p4*7000/32768, .5
          event_i   "i", 6, ion, ioff-ion, ipitch-1, p4*9000/32768, 10, .5
          endin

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
istart    tablei    p4 > 0 ? p4-1 : 0, 3
itime     =         p4+1
icount    =         0
while icount < 7 do
; THE TORUS MAP, ONCE FOR EVERY NOTE
gicym1    =         gicym1+iK*sin(gicym2)
gicym1    =         gicym1-6.283185307179586*floor(gicym1/6.283185307179586)
gicym2    =         gicym2+gicym1
gicym2    =         gicym2-6.283185307179586*floor(gicym2/6.283185307179586)
inext     =         ispeed+gicym1/3.141592653589793
ion       tablei    itime, 3
ioff      tablei    itime+10+inext, 3
          event_i   "i", 7, ion-istart, ioff-ion, ipitch+.1*gicym2/3.141592653589793, .32, ipan
itime     =         itime+inext
icount    =         icount+1
od
          endin

          instr     6                 ; SHIMMER
i1        =         cpsoct(p4-2)
k1        linseg    0,p3/2,p5,p3/2,0  ; ENV
k2        randi     2,25
k3        oscil     .03,4+k2,1        ; RAND TREM
a1        gbuzz     .33+k3,i1,p6,1,50,4
k4        randi     1.2,15
k5        oscil     .03,4+k2,1        ; RAND TREM
a2        gbuzz     .33+k5,i1+(i1*.02),p6,1,50,4
k6        randi     1.5,20
k7        oscil     .03,4+k2,1        ; RAND TREM
a3        gbuzz     .33+k7,i1-(i1*.021),p6,1,50,4
a4        =         (a1+a2+a3)*k1
aleft     =         a4*p7
aright    =         a4*(1-p7)
          outch     1, aleft, 2, aright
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

          instr     10, 11, 12, 13, 14, 15 ; SIMPLE MARIMBA
i1        =         cpsoct(p4)
i2        =         log(i1)/10.0 - p6
k1        expseg    .0001,.03,p5,p3-.03,.001 ; ENV
k25       linseg    1,.03,1,p3-.03,3
k1        =         k25*k1
k10       linseg    2.25,.03,3,p3-.03,2 ; POWER TO PARTIALS
a1        gbuzz     k1,i1,k10,0,35,4
a2        reson     a1,500,50,1       ; FILT
a3        reson     a2,1500,100,1     ; FILT
a4        reson     a3,2500,150,1     ; FILT
a5        reson     a4,3500,150,1     ; FILT
a6        balance   a5,a1
aleft     =         a6*i2
aright    =         a6*(1-i2)
          outch     1, aleft, 2, aright
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1                                   ; SINE
f2   0  1025  -7 .272727 400 .25 400 .234375 225 .22 ; SECONDS PER BEAT, FOR 220 TO 256 BEATS PER MINUTE
f3   0  1025  -2 0                                   ; EMPTY, FOR THE TIME OF EVERY BEAT
f4   0  8192  9 1 1 90                               ; COSINE, FOR GBUZZ
f5   0  8     -2 1000 200 700 200                    ; ACCENTS OF THE FOUR BEATS

; ins  strt  dur  gain
i 1    0     .1   1.15
f0 202
</CsScore>
</CsoundSynthesizer>
