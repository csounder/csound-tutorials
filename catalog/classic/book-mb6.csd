<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-mb6.csd: A Recording That Flies
; Rajmil Fischman. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; MB6.ORC   Filters the output of any soundfile (file code SOUNDIN.NNN)
; with time-varying pulsation frequency,
; filter centre frequency and bandwidth.
; Spatializes the output and applies Doppler shift
; (c) Rajmil Fischman, 1997

          instr     6
; ;PARAMETER LIST
; p4: SCALING AMPLITUDE FACTOR, SCALES THE FILTER OUTPUT
; p5: OVERALL ATTACK
; p6: OVERALL DECAY
; p7: SOUNDFILE CODE
; p8: SOUNDFILE SKIP
; p9: MINIMUM PULSATION FREQUENCY
; p10: MAXIMUM PULSATION FREQUENCY
; p11: PULSATION FREQUENCY FLUCTUATION FUNCTION
; p12: PULSATION ENVELOPE FUNCTION
; p13: MINIMUM CENTRE FREQUENCY OF BAND-PASS FILTER
; p14: MAXIMUM CENTRE FREQUENCY OF BAND-PASS FILTER
; p15: CENTRE FREQUENCY FUNCTION
; p16:  MINIMUM BANDWIDTH OF BAND-PASS FILTER (% OF CENTRE FREQUENCY)
; p17: MAXIMUM BANDWIDTH OF BAND-PASS FILTER (% OF CENTRE FREQUENCY)
; p18: BANDWIDTH FUNCTION
; p19: MAXIMUM PAN BEYOND LEFT SPEAKER < -1
; LEFT SPEAKER = -1
; BETWEEN SPEAKERS <1 AND > -1
; RIGHT SPEAKER = 1
; BEYOND RIGHT SPEAKER = -1
; p20: PAN FUNCTION
; ;INITIALIZATION BLOCK
idur      =         p3                       ; DURATION
iampf     =         p4                       ; SCALING AMPLITUDE FACTOR
iatt      =         p5                       ; OVERALL ATTACK
idec      =         p6                       ; OVERALL DECAY
isfcode   =         p7                       ; SOUNDFILE CODE
isfskip   =         p8                       ; SOUNDFILE SKIP
ipeamp    =         1.0                      ; PULSATION FREQUENCY AMPLITUDE
ipfmin    =         p9                       ; MINIMUM PULSATION FREQUENCY
ipffluc   =         p10-p9                   ; PULSATION FREQUENCY FLUCTUATION
ipffunc   =         p11                      ; PULSATION FREQUENCY FLUCTUATION FUNCTION
ipefunc   =         p12                      ; PULSATION ENVELOPE FUNCTION
icfmin    =         p13                      ; FILTER MINIMUM CENTER FREQUENCY
icffluc   =         p14-p13                  ; FILTER CENTER FREQUENCY FLUCTUATION
icffunc   =         p15                      ; FILTER CENTRE FEQUENCY FUNCTION
ibwmin    =         p16                      ; FILTER MINIMUM BANDWITH
ibwfluc   =         p17-p16                  ; FILTER BANDWIDTH FLUCTUATION
ibwfunc   =         p18                      ; FILTER BANDWIDTH FUNCTION
iampbal   =         1                        ; FILTER POWER BALANCING
; ; PULSATION
kpfreq    oscil1    0, ipffluc, idur, ipffunc ; FREQUENCY VARIATION
kpfreq    =         ipfmin+kpfreq
kpenv     oscil     ipeamp, kpfreq, ipefunc  ; ENVELOPE
; ; OVERALL ENVELOPE
kenv      linen     iampf, iatt, idur, idec
kenv      =         kenv*kpenv               ; MULTIPLY BY PULSATION ENVELOPE
; ; FILTER PARAMETERS
kcf       oscil1    0, icffluc, idur, icffunc ; CENTER FREQUENCY
kcf       =         icfmin+kcf
kbw       oscil1    0, ibwfluc, idur, ibwfunc ; BANDWIDTH
kbw       =         (ibwmin+kbw)*kcf/100.0
; ; PROCESS
ain       soundin   "soundin.5", isfskip     ; INPUT SOUNDFILE
afilt     reson     ain, kcf, kbw, iampbal   ; FILTER
; ; PANNING
imaxpan   =         p19                      ; MAXIMUM PAN
ipfreq    =         p20                      ; PAN FREQUENCY
ipanfunc  =         p21                      ; PAN FUNCTION TABLE
isr2      =         sqrt(2.0)                ; SQUARE ROOT OF 2 (FOR PANNING)
isr2b2    =         isr2/2.0                 ; HALF OF SQUARE ROOT OF 2 (FOR PANNING)
kpan      oscili    imaxpan, ipfreq, ipanfunc ; PANNING TRAJECTORY
          if kpan<-1 kgoto beyondl           ; CHECK FOR PAN BEYOND LEFT SPEAKER
          if kpan>1 kgoto beyondr            ; CHECK FOR PAN BEYOND RIGHT SPEAKER
; ; PAN BETWEEN SPEAKERS
ktemp     =         sqrt(1+kpan*kpan)
kpleft    =         isr2b2*(1-kpan)/ktemp
kpright   =         isr2b2*(1+kpan)/ktemp
          kgoto donepan
beyondl:                                     ; PAN BEYOND LEFT SPEAKER
kpleft    =         2.0/(1+kpan*kpan)
kpright   =         0
          kgoto donepan
beyondr:                                     ; PAN BEYOND RIGHT SPEAKER
kpleft    =         0
kpright   =         2.0/(1+kpan*kpan)
donepan:
; ; DOPPLER SHIFT (FROM CSOUND MANUAL)
ihspeakd  =         5.0                      ; HALF OF THE DISTANCE BETWEEN SPEAKERS (M)
isndsp    =         331.45                   ; SOUND SPEED IN AIR (M/SEC)
impandel  =         imaxpan*ihspeakd/isndsp  ; MAXIMUM PAN DELAY

kpdel     =         kpan*ihspeakd/isndsp     ; FIND PAN DELAY
adump     delayr    impandel                 ; SET MAXIMUM
aout      deltapi   abs(kpdel)               ; TAP DELAY ACCORDING TO PAN
          delayw    afilt                    ; DELAY SIGNAL
; ; OUTPUT
          outs      (kenv*kpleft*aout)*.5, (kenv*kpright*aout)*.5
          endin
</CsInstruments>
<CsScore>
; MB6.SC  Produces stereo pulsations with mono soundfile SOUNDIN.5
; (c) Rajmil Fischman, 1997
; Functions
; Pulsation frequency fluctuation
f 5 0 4096 7 1 4096 0
; Pulsation envelope
f 6 0 4096 19 1 1 270 1
; Filter center frequency
f 7 0 4096 7 0 1024 1 1024 0.3 1024 0.8 1024 0.4
; Filter bandwidth
f 8 0 4096 7 1 1024 0 1024 0.3 1024 0.4 1024 0
; Pan function
f 9 0 4096 9 3.1 0.9 0 5.43 0.7 24 7.57 0.2 106 9.9 0.1 90
;          |p4|p5   p6  |p7   p8 |p9   p10  p11 p12|p13  p14  p15|p16 p17 p18|p19  p20 p21
; |sc|ENVELOPE |SFILE |PULSATION |CENTER FREQ |BANDWIDTH |PAN
;          |fc|att  dec |cd  sk |freq          pls|min  max  fn |min max fn |max  frq fn
;          |  |         |          |min  max  fn  fn |             |%   %      |
i 6 0 8.547 70 .001 .005 5 0 0.11 0.12 5 6 2000 2020 7 .1 .3 8 1.3  .12 9
i 6 . .     .  .    .    . . 0.22 0.24 . . 2500 2510 . .  .  . 1.4  .24 .
i 6 . .     .  .    .    . . 0.33 0.36 . . 1900 1920 . .  .  . 1.5  .36 .
i 6 . .     .  .    .    . . 0.44 0.48 . . 750  754  . .  .  . 1.6  .48 .
i 6 . .     .  .    .    . . 0.55 0.60 . . 350  353  . .  .  . 1.55 .60 .
i 6 . .     .  .    .    . . 0.66 0.72 . . 900  906  . .  .  . 1.45 .70 .
i 6 . .     .  .    .    . . 0.77 0.84 . . 450  455  . .  .  . 1.35 .84 .
i 6 . .     .  .    .    . . 0.88 0.96 . . 144  146  . .  .  . 1.25 .96 .
i 6 . .     .  .    .    . . 0.99 1.08 . . 305  307  . .  .  . 1.15 .05 .
i 6 . .     .  .    .    . . 1.10 1.2  . . 310  312  . .  .  . 1.05 .11 .
i 6 . .     .  .    .    . . 1.21 1.32 . . 190  192  . .  .  . 1    .86 .
e
</CsScore>
</CsoundSynthesizer>
