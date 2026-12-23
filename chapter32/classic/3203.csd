<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3203.csd: The Algorithm of DAM, Line by Line
; New in this edition, for chapter 32 of The Csound Book. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE ALGORITHM OF THIS CHAPTER IN CSOUND ITSELF, WITH THE NAMES OF THE C CODE
          opcode    dynamics, a, akiiii
ain, kthreshold, icomp1, icomp2, irtime, iftime xin
isize     =         1000              ; POWER_BUFSIZE
kpowerBuffer[] init isize             ; THE LAST 1000 SAMPLES
kpowerPos init      0
kpower    init      0
kgain     init      1
irspeed   =         1/(sr*irtime)     ; GAIN CHANGE PER SAMPLE
ifspeed   =         1/(sr*iftime)
aout      init      0
kfirst    init      1
          if kfirst == 1 then         ; THE BUFFER BEGINS AT THE THRESHOLD
kpowerBuffer = kthreshold/isize
kpower    =         kthreshold
kfirst    =         0
          endif
ki        =         0
          while ki < ksmps do
; ESTIMATES THE CURRENT POWER LEVEL
klevel    =         abs(ain[ki])/(isize*sqrt(2))
kpower    =         kpower-kpowerBuffer[kpowerPos]+klevel
kpower    =         (kpower < 0 ? 0 : kpower)
kpowerBuffer[kpowerPos] = klevel
kpowerPos =         (kpowerPos+1)%isize
; LOOKS WHERE THE POWER IS RELATED TO THE THRESHOLD AND COMPUTES THE TARGET GAIN
          if kpower > kthreshold then
ktg       =         ((kpower-kthreshold)*icomp1+kthreshold)/kpower
          elseif kpower > 0 then
ktg       =         kthreshold*pow(kpower/kthreshold, 1/icomp2)/kpower
          endif
; MOVES THE GAIN TOWARD THE TARGET
          if kgain < ktg then
kgain     =         min(kgain+irspeed, ktg)
          else
kgain     =         max(kgain-ifspeed, ktg)
          endif
; COMPUTES THE OUTPUT
aout[ki]  =         ain[ki]*kgain
ki        +=        1
          od
          xout      aout
          endop

          instr     3203
ain       soundin   "guitar.aif"
anoise    rand      .003
aout      dynamics  ain+anoise, p4, p5, p6, p7, p8
          outall    aout*p9
          endin
</CsInstruments>
<CsScore>
; THE GUITAR, WITH A LITTLE NOISE
; ins   strt  dur  thresh  comp1  comp2  rtime  ftime  gain
i 3203  0     4    .1      1      1      .01    .1     1

; COMPRESSOR
; ins   strt  dur  thresh  comp1  comp2  rtime  ftime  gain
i 3203  4.3   4    .008    .3     1      .01    .1     2

; EXPANDER
; ins   strt  dur  thresh  comp1  comp2  rtime  ftime  gain
i 3203  8.6   4    .05     1      2      .1     .1     0.8

; LIMITER
; ins   strt  dur  thresh  comp1  comp2  rtime  ftime  gain
i 3203  12.9  4    .008    .01    1      .1     .005   2.5

; NOISE GATE
; ins   strt  dur  thresh  comp1  comp2  rtime  ftime  gain
i 3203  17.2  4    .012    1      .05    .01    .1     1
</CsScore>
</CsoundSynthesizer>
