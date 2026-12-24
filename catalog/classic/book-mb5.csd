<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-mb5.csd: A Recording That Pulsates, Balanced
; Rajmil Fischman. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; MB5.ORC   Filters the output of any soundfile (file code SOUNDIN.NNN)
; with time-varying pulsation frequency,
; filter centre frequency and bandwidth.
; Balances the output
; (c) Rajmil Fischman, 1997

          instr     5
; ; PARAMETER LIST
; p4: SCALING AMPLITUDE FACTOR, SCALES THE FILTER OUTPUT
; p5  OVERALL ATTACK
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
; p16: MINIMUM BANDWIDTH OF BAND-PASS FILTER (% OF CENTRE FREQUENCY)
; p17: MAXIMUM BANDWIDTH OF BAND-PASS FILTER (% OF CENTRE FREQUENCY)
; p18: BANDWIDTH FUNCTION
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
icffunc   =         p15                        ; FILTER CENTRE FEQUENCY FUNCTION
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
kbw       oscil1    0, ibwfluc, idur, ibwfunc  ; BANDWIDTH
kbw       =         (ibwmin+kbw)*kcf/100.0
; ; PROCESS
ain       soundin   "soundin.5", isfskip       ; INPUT SOUNDFILE
afilt     reson     ain, kcf, kbw, iampbal     ; FILTER
aout      balance   afilt, ain                 ; BALANCE
          outall    (kenv*aout)*.47            ; OUTPUT
          endin
</CsInstruments>
<CsScore>
; MB5.SC  Produces pulsations of soundfile SOUNDIN.5
; Balanced output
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
;            |p4 |p5   p6  |p7   p8 |p9   p10  p11 p12|p13  p14  p15|p16 p17 p18
; stt dur |scl|ENVELOPE |SFILE |PULSATION |CENTER FREQ |BANDWIDTH
;            |fct|att  dec |cde     skp|freq          pls|min  max  fn |min max fn
;            |   |         |           |min  max  fn  fn |             |%   %
i 5 0 8.547 1 .001 .005 5 0 5   5.3 5 6 200 202 7 .1 .3 8
i 5 . .     . .    .    . . 5.2 5.5 . . 250 251 . .  .  .
i 5 . .     . .    .    . . 5.4 5.7 . . 190 192 . .  .  .
i 5 . .     . .    .    . . 5.6 5.9 . . 750 754 . .  .  .
i 5 . .     . .    .    . . 5.8 6.1 . . 350 353 . .  .  .
i 5 . .     . .    .    . . 6   6.4 . . 900 906 . .  .  .
i 5 . .     . .    .    . . 6.2 6.7 . . 450 455 . .  .  .
i 5 . .     . .    .    . . 6.4 7   . . 144 146 . .  .  .
i 5 . .     . .    .    . . 6.8 7.2 . . 305 307 . .  .  .
i 5 . .     . .    .    . . 7   7.4 . . 310 312 . .  .  .
i 5 . .     . .    .    . . 7.2 7.6 . . 190 192 . .  .  .
e
</CsScore>
</CsoundSynthesizer>
