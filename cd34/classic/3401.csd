<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3401.csd: The Hénon Map, Simply
; John ffitch. From The Csound Book, CD-ROM chapter 34. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; THE HENON MAP
ix        =         0
iy        =         0
icount    =         0
itime     =         0
while icount < p4 do
; X IS THE PITCH, IN OCTAVES
ipitch    =         7.7+2.4*ix
          event_i   "i", 10, itime, 1.5, ipitch, p7, .15
; |Y| IS THE TIME UNTIL THE NEXT NOTE
itime     =         itime+.06+abs(iy)
ixold     =         ix
ix        =         iy+1-p5*(ixold*ixold)
iy        =         p6*ixold
icount    =         icount+1
od
          endin

          instr     10                ; SIMPLE MARIMBA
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
f1   0  8192  10 1     ; SINE
f4   0  8192  9 1 1 90 ; COSINE, FOR GBUZZ

; A = 1.4: IT NEVER REPEATS EXACTLY
; ins  strt  dur  notes  A     B   amp
i 1    0     1    80     1.4   .3  .35

; A = 1: A CYCLE OF FOUR NOTES
; ins  strt  dur  notes  A     B   amp
i 1    25    1    40     1     .3  .35

; A = 1.25: A CYCLE OF SEVEN
; ins  strt  dur  notes  A     B   amp
i 1    37    1    60     1.25  .3  .35
f0 58
</CsScore>
</CsoundSynthesizer>
