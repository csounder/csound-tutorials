<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1116.csd: A Cloud of Grains
; Rajmil Fischman, 1997. From The Csound Book, chapter 11. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1116                     ; GRANULAR SYNTHESIS
idur      =         p3                       ; DURATION
iseed     =         p27                      ; RANDOM NUMBER SEED

; OVERALL AMPLITUDE
imaxamp   =         p4                       ; MAXIMUM AMPLITUDE
iampfunc  =         p5                       ; AMPLITUDE FUNCTION TABLE
kenv      oscil1    0, imaxamp, idur, iampfunc ; OVERALL ENVELOPE

; GRAIN DURATION AND RATE
imingd    =         p6/1000.0                ; MINIMUM GRAIN DURATION
imaxgd    =         p7/1000.0                ; MAXIMUM GRAIN DURATION
igddiff   =         imaxgd-imingd            ; DIFFERENCE
igdfunc   =         p8                       ; GRAIN DURATION FUNC TABLE
kgdur     oscil1    0, igddiff, idur, igdfunc; GRAIN DURATION FLUCTUATION
kgdur     =         imingd+kgdur             ; GRAIN DURATION
kgrate    =         1.0/kgdur                ; GRAIN RATE

; FREQUENCY BAND: LOWER LIMIT
ilfbmin   =         p11                      ; MINIMUM
ilfbmax   =         p12                      ; MAXIMUM
ilfbdiff  =         ilfbmax-ilfbmin          ; DIFFERENCE
ilbffunc  =         p13                      ; FUNCTION TABLE
klfb      oscil1    0, ilfbdiff, idur, ilbffunc ; FLUCTUATION
klfb      =         ilfbmin+klfb

; FREQUENCY BAND: UPPER LIMIT
iufbmin   =         p14                      ; MINIMUM
iufbmax   =         p15                      ; MAXIMUM
iufbdiff  =         iufbmax-iufbmin          ; DIFFERENCE
iubffunc  =         p16                      ; FUNCTION TABLE
kufb      oscil1    0, iufbdiff, idur, iubffunc ; FLUCTUATION
kufb      =         iufbmin+kufb

; CARRIER TO MODULATOR RATIO
icmrmin   =         p17                      ; MINIMUM
icmrmax   =         p18                      ; MAXIMUM
icmrdiff  =         icmrmax-icmrmin          ; DIFFERENCE
icmrfunc  =         p19                      ; FUNCTION TABLE
kcmr      oscil1    0, icmrdiff, idur, icmrfunc ; FLUCTUATION
kcmr      =         icmrmin+kcmr

; INDEX
iidxmin   =         p20                      ; MINIMUM
iidxmax   =         p21                      ; MAXIMUM
iidxdiff  =         iidxmax-iidxmin          ; DIFFERENCE
iidxfunc  =         p22                      ; FUNCTION TABLE
kidx      oscil1    0, iidxdiff, idur, iidxfunc ; FLUCTUATION
kidx      =         iidxmin+kidx

; SCATTER AND PANNING
imaxscat  =         p25                      ; MAXIMUM SCATTER
isctfunc  =         p26                      ; SCATTER FUNCTION
kscat     oscil1    0, imaxscat, idur, isctfunc ; CURRENT MAXIMUM SCATTER
kgscat    randh     kscat, kgrate, iseed/5   ; GRAIN RANDOM SCATTER
isr2b2    =         sqrt(2.0)/2.0            ; HALF OF SQUARE ROOT OF 2
imaxpan   =         p23                      ; MAXIMUM POSSIBLE PAN
ipanfunc  =         p24                      ; PAN FUNCTION
kpan      oscil1    0, imaxpan, idur, ipanfunc ; PAN WITHOUT SCATTER
kpan      =         kpan+kgscat              ; ADD GRAIN SCATTER
          if kpan < -1 kgoto beyondl         ; PAN BEYOND LEFT SPEAKER?
          if kpan > 1  kgoto beyondr         ; PAN BEYOND RIGHT SPEAKER?
ktemp     =         sqrt(1+kpan*kpan)        ; PAN BETWEEN SPEAKERS
kpleft    =         isr2b2*(1-kpan)/ktemp
kpright   =         isr2b2*(1+kpan)/ktemp
          kgoto     donepan
beyondl:                                     ; PAN BEYOND LEFT SPEAKER
kpleft    =         2.0/(1+kpan*kpan)
kpright   =         0
          kgoto     donepan
beyondr:                                     ; PAN BEYOND RIGHT SPEAKER
kpleft    =         0
kpright   =         2.0/(1+kpan*kpan)
donepan:

; GRAIN ENVELOPE, FREQUENCY AND AMPLITUDE
igefunc   =         p10                      ; GRAIN ENVELOPE FUNC TABLE
agenv     oscili    1.0, kgrate, igefunc     ; ENVELOPE
kgband    =         kufb-klfb                ; CURRENT FREQUENCY BAND
kgfreq    randh     kgband/2, kgrate, iseed  ; GENERATE FREQUENCY
kgfreq    =         klfb+kgfreq+kgband/2     ; FREQUENCY
ihmaxfc   =         0.25                     ; HALF OF MAXIMUM AMPLITUDE DEV
agafact   randh     ihmaxfc, kgfreq, iseed/3 ; RANDOM NUMBER, -.25 TO +.25
agafact   =         1.00-(ihmaxfc+agafact)   ; SCALING FACTOR, .5 TO 1

; GRAIN GENERATOR
igfunc    =         p9                       ; GRAIN WAVE FUNCTION
agrain    foscili   agenv, kgfreq, 1, kcmr, kidx, igfunc ; FM GENERATOR

; GRAIN DELAY, UP TO ITS WHOLE DURATION
kgdel     randi     kgdur/2, kgrate, iseed/2 ; RANDOM SAMPLE DELAY
kgdel     =         kgdel+kgdur/2+1/kr       ; MAKE IT POSITIVE
adump     delayr    imaxgd+2/kr              ; DELAY LINE
adelgr    deltapi   kgdel
          delayw    agafact*agrain

; DOPPLER SHIFT
ihspeakd  =         5.0                      ; HALF OF SPEAKER DISTANCE (M)
isndsp    =         331.45                   ; SPEED OF SOUND IN AIR (M/SEC)
impandel  =         (imaxpan+imaxscat)*ihspeakd/isndsp ; MAXIMUM PAN DELAY
kpdel     =         kpan*ihspeakd/isndsp     ; FIND PAN DELAY
adump     delayr    impandel+2/kr            ; SET MAXIMUM DOPPLER DELAY
agdop     deltapi   abs(kpdel)+1/kr          ; TAP DELAY VIA PAN VALUE
          delayw    adelgr                   ; DELAY SIGNAL

asig      =         kenv*agdop
          outch     1, kpleft*asig, 2, kpright*asig    ; OUTPUT
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1                                                                 ; grain waveform
f2   0  1024  9 0.5 1 0                                                            ; overall amplitude, half sine
f3   0  2048  7 1 996 0 64 0.3 64 0 256 0.3 256 0.7 512 0.52                       ; grain duration
f4   0  1024  9 0.5 1 0                                                            ; grain envelope, half sine
f5   0  2048  7 1 1024 0.2 256 1 512 0 256 0.9                                     ; lower band limit
f6   0  2048  7 0 1024 0.8 256 0.5 512 1 256 0.8                                   ; upper band limit
f7   0  2048  7 0 128 1 128 0.16 128 0.637 512 0.23 128 0.24 256 0.8 256 0.3       ; c/m ratio
f8   0  2048  7 0 256 0.1 256 0.25 256 0.55 128 0.42 128 0.8 256 1 512 0.4 256 0.7 ; FM index
f9   0  2048  9 0.5 0.3 90 0.7 0.5 90 1.6 0.7 90 2.3 0.9 90 7.8 1 90               ; pan
f10  0  2048  10 1 1                                                               ; scatter

; ins   strt  dur  amp  efun  dmin  dmax  dfun  wave  genv  lmin  lmax  lfun  umin  umax  ufun  cmin  cmax  cfun  imin  imax  ifun  pan  pfun  sct  sfun  seed
i 1116  0     20   0.3  2     10    30    3     1     4     1000  2500  5     2500  4670  6     1     4     7     1     8     8     1.5  9     1    10    0.5
</CsScore>
</CsoundSynthesizer>
