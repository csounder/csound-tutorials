<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-birds.csd: The Birds
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ORCHESTRA
          zakinit   30, 30

; THE BIRDS
          instr     42

idur      =         p3
iamp      =         p4
ifqc      =         cpspch(p5)
iwrbfm    =         p6
iwrbrt    =         p7
iwrbam    =         p8
iwave     =         p9
ioutch    =         p10

iwbeg     =         (iwrbfm>0 ? 1+iwrbfm         : 1/(1-iwrbfm)) ; DETERMINE WHETHER TO
iwend     =         (iwrbfm>0 ? 1/(1+iwrbfm) : 1-iwrbfm)     ; RAMP UP OR DOWN.

kamp      linseg    0, .01, iamp, idur-.02, iamp, .01, 0     ; DECLICK

; FREQUENCY MODULATION
krate     linseg    iwbeg, idur, iwend
kfmod     oscil     iwrbam*krate, iwrbrt*krate, 1
kfmod     =         1+kfmod
kfqc      =         kfmod*ifqc

aout      oscil     kamp*kfmod, kfqc, iwave

          zawm      aout, ioutch

          endin

; MIXER
          instr     100

idur      init      p3
iamp      init      p4
ichin     init      p5
ipan      init      p6
ifader    init      p7
ioutch    init      p8

asig1     zar       ichin                                    ; READ INPUT CHANNEL 1

kfader    oscil     1, 1/idur, ifader
kpanner   oscil     1, 1/idur, ipan

kgl1      =         kfader*sqrt(kpanner)                     ; LEFT GAIN
kgr1      =         kfader*sqrt(1-kpanner)                   ; RIGHT GAIN

kdclick   linseg    0, .002, iamp, idur-.002, iamp, .002, 0  ; DECLICK

asigl     =         asig1*kgl1                               ; SCALE AND SUM
asigr     =         asig1*kgr1

          outs      kdclick*asigl, kdclick*asigr             ; OUTPUT STEREO PAIR
          zaw       kdclick*kfader*asig1, ioutch             ; OUTPUT POSTFADER

          endin

; CLEAR AUDIO & CONTROL CHANNELS
          instr     110

          zacl      0, 30                                    ; CLEAR AUDIO CHANNELS 0 TO 30
          zkcl      0, 30                                    ; CLEAR CONTROL CHANNELS 0 TO 30

          endin
</CsInstruments>
<CsScore>
; SCORE
;   Sta   Dur
a0 0 20  ; advance

; Sine Wave
f 1 0 16384 10 1
f 2 0 8192 7 -1 4096 1 4096 -1  ; Triangle Wave 1

; Mixer Tables
; 3=FadeIn, 5=FadeOut, 6=Const1, 7=Const.5
f 3 0 1024 -7 0 1024 1  ; UpSaw/FadeIn/PanRL
f 4 0 1024 -7 0 512 1 512 0  ; Tri/Pan RLR/Fade In&Out
f 5 0 1024 -7 1 1024 0  ; DnSaw/FadeOut/PanLR
f 6 0 1024 -7 1 1024 1  ; Const1/PanL
f 7 0 1024 -7 .5 1024 .5  ; Const.5/PanC
f 8 0 1024 -7 0 1024 0  ; Const0/PanR
f 9 0 1024 -7 0 256 1 768 1  ; Voice Amp
f 10 0 1024 -7 .5 256 .2 768 .8  ; Voice Pan CRL
f 11 0 1024 -7 .5 256 .8 768 .2  ; Voice Pan CLR
f 12 0 1024 -7 0 256 1 512 1 256 0  ; FadeIn-Hold-FadeOut
f 13 0 1024 7 1 1024 -1  ; DownSaw2
f 19 0 1024 19 .5 .5 270 .5

; The Birds
f 42 0 16384 10 1 0 0 0 .1
f 43 0 16384 10 1 0 .33 0 .2 0 .14 0 .11
;    Sta  Dur Amp   Pitch WarbFM WarbRate WarbAM Wave OutCh
i 42 20.0 1.5 .0183 11.00 1.2    12       .20    1    4
i 42 23.0 0.5 .0366 11.09 -2.9   74       .50    .    .
i 42 25.2 1.0 .0427 12.05 2.1    20       .04    .    .
i 42 27.0 1.0 .0305 11.04 1.1    14       .18    .    .
i 42 29.4 1.2 .0916 10.09 1.2    34       .38    .    .
i 42 30.5 0.5 .0427 12.00 -2.7   82       .52    .    .
i 42 31.2 0.5 .0366 12.00 -2.5   30       .80    .    .
i 42 33.2 1.0 .134  12.01 2.1    20       .04    .    .
i 42 34.5 0.5 .0977 12.02 -2.5   80       .48    .    .
i 42 35.2 0.7 .0671 11.08 -1.2   10       .80    .    .
i 42 36.0 1.0 .0305 11.02 2.1    16       .38    .    .
i 42 37.6 1.5 .11   11.03 1.2    12       .20    .    .
i 42 38.0 1.0 .061  11.07 1.1    14       .18    .    .
i 42 24.3 0.7 .0244 11.02 .2     60       .52    43   5
i 42 24.7 1.5 .0305 11.04 .5     15       .28    .    .
i 42 28.2 1.2 .0366 10.11 -2.5   6        .49    .    .
i 42 32.3 0.7 .0427 11.02 .2     60       .52    .    .
i 42 33.7 1.5 .061  11.04 .8     15       .28    .    .
i 42 34.2 1.0 .0977 12.00 -1.5   80       .49    .    .
i 42 35.8 0.4 .0427 11.04 .4     50       .32    .    .
i 42 36.2 1.2 .0977 10.08 -.5    8        .29    .    .
i 42 36.5 0.3 .128  11.00 2.2    4.1      .74    .    .
i 42 +    0.3 .0702 11.00 2.3    4.2      .76    .    .
i 42 .    0.3 .104  11.01 2.4    4.3      .78    .    .
i 42 .    0.3 .0763 11.01 2.5    4.4      .80    .    .
i 42 36.9 0.3 .0366 11.09 1.3    74       .40    .    .
i 42 37.2 1.2 .11   11.00 -1.1   12       .20    .    .
i 42 38.2 1.7 .0977 11.04 -.8    42       .60    .    .
i 42 38.7 0.7 .0519 12.02 1.5    62       .29    .    .
; Mixer 3=FadeIn, 5=FadeOut, 6=Const1, 7=Const.5, 8=Const0
;     Sta  Dur  Amp Ch Pan Fader OutCh
i 100 20.0 20.0 2   4  3   4     20
i 100 20.0 20.0 2   5  5   11    20

; Clear ZAK
; Clear Channels
i 110 0 40
</CsScore>
</CsoundSynthesizer>
