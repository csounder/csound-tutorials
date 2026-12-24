<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-mb3.csd: Pulses through Moving Filters
; Rajmil Fischman. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; MB3.ORC    Filters the output of BUZZ and
; gives the output an  amplitude envelope
; (c) Rajmil Fischman, 1997

          instr     3
; ;PARAMETER LIST
; p4:     SCALING AMPLITUDE FACTOR: SCALES THE FILTER OUTPUT
; p5:     OVERALL ATTACK
; p6:     OVERALL DECAY
; p7:     TRAIN OF PULSES FUNDAMENTAL
; p8:     TRAIN OF PULSES NUMBER OF HARMONICS
; p9:     TRAIN OF PULSES GENERATING FUNCTION TABLE (SINEWAVE)
; p10:    PULSATION FREQUENCY
; p11:    PULSATION ENVELOPE FUNCTION
; p12:    CENTRE FREQUENCY OF BAND-PASS FILTER
; p13:    FILTER BANDWIDTH
; ;INITIALIZATION BLOCK
idur      =         p3                         ; DURATION
iampf     =         p4                         ; SCALING AMPLITUDE FACTOR
iatt      =         p5                         ; OVERALL ATTACK
idec      =         p6                         ; OVERALL DECAY
itpamp    =         1.59                       ; PULSE AMPLITUDE
itpfreq   =         p7                         ; PULSE FUNDAMENTAL
itpharm   =         p8                         ; PULSE NUMBER OF HARMONICS
itpfunc   =         p9                         ; PULSE FUNCTION TABLE
ipeamp    =         1.00                       ; PULSATION NORMALISED AMPLITUDE
ipefreq   =         p10                        ; PULSATION FREQUENCY
ipefunc   =         p11                        ; PULSATION ENVELOPE FUNCTION TABLE
icfreq    =         p12                        ; FILTER CENTRE FEQUENCY
ibw       =         p13                        ; FILTER BANDWIDTH
iampbal   =         1                          ; FILTER POWER BALANCING
kpenv     oscil     ipeamp, ipefreq, ipefunc   ; PULSATION ENVELOPE
kenv      linen     iampf, iatt, idur, idec    ; OVERALL ENVELOPE
kenv      =         kenv*kpenv                 ; MULTIPLY ENVELOPES
ain       buzz      itpamp, itpfreq, itpharm, itpfunc ; TRAIN OF PULSES
afilt     reson     ain, icfreq, ibw, iampbal  ; FILTER
          outall    kenv*afilt                 ; OUTPUT
          endin
</CsInstruments>
<CsScore>
; MB3.SC   Produces pulsations of 15 harmonics, fundamental= 75 Hz
; (c) Rajmil Fischman, 1997
; Functions
; Sinusoidal for train of pulses
f 3 0 8192 10 1
; Pulsation envelope
f 4 0 2048 9 0 1 90 1 2 90 2 2 90 3 2 90 4 2 90 5 2 90 6 2 90 7 2 90 8 2 90 9 2 90 10 2 90 11 2 90
    12 2 90 13 2 90 14 2 90 15 2 90
;           p3   p4  |p5   p6 |p7   p8   p9   |p10   p11  p12  p13
; inst strt dur  ampl|ENVEL   |TRAIN OF PULSES|PULSATION FILTER
;                fact|att dec |fund num  func |freq  func ctr   bw
;                                   harm                  freq
i 3 0 25 25 0.1 3.5 10 250 3 0.03 4 100  1
i 3 . .  .  .   .   .  .   . 0.06 . 200  1
i 3 . .  .  .   .   .  .   . 0.09 . 300  1
i 3 . .  .  .   .   .  .   . 0.12 . 400  1
i 3 . .  .  .   .   .  .   . 0.15 . 500  1
i 3 . .  .  .   .   .  .   . 0.18 . 600  1
i 3 . .  .  .   .   .  .   . 0.21 . 700  1
i 3 . .  .  .   .   .  .   . 0.24 . 800  1
i 3 . .  .  .   .   .  .   . 0.27 . 900  1
i 3 . .  .  .   .   .  .   . 0.30 . 1000 1
i 3 . .  .  .   .   .  .   . 0.33 . 1100 1
i 3 . .  .  .   .   .  .   . 0.36 . 1200 1
i 3 . .  .  .   .   .  .   . 0.39 . 1300 1
i 3 . .  .  .   .   .  .   . 0.42 . 1400 1
i 3 . .  .  .   .   .  .   . 0.45 . 1500 1
e
</CsScore>
</CsoundSynthesizer>
