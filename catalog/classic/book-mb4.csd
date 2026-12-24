<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-mb4.csd: A Recording That Pulsates
; Rajmil Fischman. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; MB4.ORC       Filters the output of any soundfile (file code SOUNDIN.NNN)
; with time-varying pulsation frequency,
; filter centre frequency and bandwidth
; (c) Rajmil Fischman, 1997

          instr     4
; ; PARAMETER LIST
; p4:     SCALING AMPLITUDE FACTOR, SCALES THE FILTER OUTPUT
; p5:     OVERALL ATTACK
; p6:     OVERALL DECAY
; p7:     SOUNDFILE CODE
; p8:     SOUNDFILE SKIP
; p9:     MINIMUM PULSATION FREQUENCY
; p10:    MAXIMUM PULSATION FREQUENCY
; p11:    PULSATION FREQUENCY FLUCTUATION FUNCTION
; p12:    PULSATION ENVELOPE FUNCTION
; p13:    MINIMUM CENTRE FREQUENCY OF BAND-PASS FILTER
; p14:    MAXIMUM CENTRE FREQUENCY OF BAND-PASS FILTER
; p15:    CENTRE FREQUENCY FUNCTION
; p16:    MINIMUM BANDWIDTH OF BAND-PASS FILTER (% OF CENTRE FREQUENCY)
; p17:    MAXIMUM BANDWIDTH OF BAND-PASS FILTER (% OF CENTRE FREQUENCY)
; p18:    BANDWIDTH FUNCTION
; ; INITIALIZATION BLOCK
idur      =         p3                         ; DURATION
iampf     =         p4                         ; SCALING AMPLITUDE FACTOR
iatt      =         p5                         ; OVERALL ATTACK
idec      =         p6                         ; OVERALL DECAY
isfcode   =         p7                         ; SOUNDFILE CODE
isfskip   =         p8                         ; SOUNDFILE SKIP
ipeamp    =         1.0                        ; PULSATION FREQUENCY AMPLITUDE
ipfmin    =         p9                         ; MINIMUM PULSATION FREQUENCY
ipffluc   =         p10-p9                     ; PULSATION FREQUENCY FLUCTUATION
ipffunc   =         p11                        ; PULSATION FREQUENCY FLUCTUATION FUNCTION
ipefunc   =         p12                        ; PULSATION ENVELOPE FUNCTION
icfmin    =         p13                        ; FILTER MINIMUM CENTER FREQUENCY
icffluc   =         p14-p13                    ; FILTER CENTER FREQUENCY FLUCTUATION
icffunc   =         p15                        ; FILTER CENTER FEQUENCY FUNCTION
ibwmin    =         p16                        ; FILTER MINIMUM BANDWITH
ibwfluc   =         p17-p16                    ; FILTER BANDWIDTH FLUCTUATION
ibwfunc   =         p18                        ; FILTER BANDWIDTH FUNCTION
iampbal   =         1                          ; FILTER POWER BALANCING
; ; PULSATION
kpfreq    oscil1    0, ipffluc, idur, ipffunc  ; FREQUENCY VARIATION
kpfreq    =         ipfmin+kpfreq
kpenv     oscil     ipeamp, kpfreq, ipefunc    ; ENVELOPE
; ; OVERALL ENVELOPE
kenv      linen     iampf, iatt, idur, idec
kenv      =         kenv*kpenv                 ; MULTIPLY BY PULSATION ENVELOPE
; ; FILTER PARAMETERS
kcf       oscil1    0, icffluc, idur, icffunc  ; CENTER FREQUENCY
kcf       =         icfmin+kcf
kbw       oscil1    0, ibwfluc, idur, ibwfunc  ; bandwidth
kbw       =         (ibwmin+kbw)*kcf/100.0
; ; PROCESS
ain       soundin   "soundin.5", isfskip       ; INPUT SOUNDFILE
afilt     reson     ain, kcf, kbw, iampbal     ; FILTER
          outall    (kenv*afilt)*.36           ; OUTPUT
          endin
</CsInstruments>
<CsScore>
; MB4.SC  Produces pulsations of soundfile SOUNDIN.5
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
;            |p4 |p5   p6  |p7   p8  |p9   p10  p11 p12|p13  p14  p15|p16 p17 p18
; stt dur |scl|ENVELOPE |SFILE |PULSATION |CENTER FREQ |BANDWIDTH
;            |fct|att  dec |cde  skp |freq          pls|min  max  fn |min max fn
;            |   |         |            |min  max  fn  fn |             |%   %
i 4 0 8.547 70 .001 .005 5 0 0.11 0.12 5 6 2000 2020 7 .1 .3 8
i 4 . .     .  .    .    . . 0.22 0.24 . . 2500 2510 . .  .  .
i 4 . .     .  .    .    . . 0.33 0.36 . . 1900 1920 . .  .  .
i 4 . .     .  .    .    . . 0.44 0.48 . . 750  754  . .  .  .
i 4 . .     .  .    .    . . 0.55 0.60 . . 350  353  . .  .  .
i 4 . .     .  .    .    . . 0.66 0.72 . . 900  906  . .  .  .
i 4 . .     .  .    .    . . 0.77 0.84 . . 450  455  . .  .  .
i 4 . .     .  .    .    . . 0.88 0.96 . . 144  146  . .  .  .
i 4 . .     .  .    .    . . 0.99 1.08 . . 305  307  . .  .  .
i 4 . .     .  .    .    . . 1.10 1.2  . . 310  312  . .  .  .
i 4 . .     .  .    .    . . 1.21 1.32 . . 190  192  . .  .  .
e
</CsScore>
</CsoundSynthesizer>
