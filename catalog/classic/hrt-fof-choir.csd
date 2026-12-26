<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-fof-choir.csd: A Choir of Six FOFs
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gasend    init      0                         ; GLOBAL VARIABLE USED TO PASS AUDIO BETWEEN INSTRUMENTS

giExp10_2000 ftgen     200, 0, 129, -25, 0, 10.0, 128, 2000.0 ; TABLE FOR EXP SLIDER
giExp1_3000 ftgen     201, 0, 129, -25, 0, 1.0, 128, 3000.0 ; TABLE FOR EXP SLIDER
giExp20_20000 ftgen     202, 0, 129, -25, 0, 20.0, 128, 20000.0 ; TABLE FOR EXP SLIDER
giExp100_8000 ftgen     203, 0, 129, -25, 0, 100.0, 128, 8000.0 ; TABLE FOR EXP SLIDER

          instr     10                        ; GUI
ktrig     metro     10
          if (ktrig == 1) then
gkOctave  init      7                         ; Fundamental and vowel input mode: Octave, 4 to 12
gkSemiStep init      0                        ; Fundamental and vowel input mode: Semitones, 0 to 12
gkIPmode  init      0                         ; Fundamental and vowel input mode: Mode, 0 to 2: Sliders or MIDI | XY Panel | Counters
gkvoice   init      0                         ; Voice, 0 to 4: Bass | Tenor | Counter-Tenor | Alto | Soprano
gkLFOmode init      0                         ; Vowel LFO: Mode, 0 to 5: Sine | Triangle | Bipolar Square | Unipolar Square | Sawtooth Up | Sawtooth Down

gkndx     init      0                         ; A, 0 to 1
kfund     init      0.576                     ; Fundamental, 0 to 1
gkfund    tablei    kfund, giExp1_3000, 1

gkoct     init      0                         ; Octaviation factor, 0 to 8
gkoutamp  init      0.3                       ; Amplitude, 0 to 1
gkporttime1 init      0.036                   ; Portamento on fundamental, 0 to 1
gkporttime2 init      0.052                   ; Portamento on formant, 0 to 1
gkVlRndType init      0                       ; Vowel randomization: Random type, 0 to 1
gkFundRndType init      0.00454545            ; Fundamental randomization: Interpolation, 0 to 1

gkmoddep  init      0.22                      ; Fundamental and amplitude LFO: Modulation depth, 0 to 1
gkmodfrq  init      5.3                       ; Fundamental and amplitude LFO: Modulation frequency, 0 to 10
gkvibdep  init      0.03                      ; Fundamental and amplitude LFO: Vibrato depth, 0 to 0.1
gktrmdep  init      0.15                      ; Fundamental and amplitude LFO: Tremolo depth, 0 to 1
gkmoddly  init      0.51                      ; Fundamental and amplitude LFO: Modulation delay, 0 to 3
gkmodris  init      0.51                      ; Fundamental and amplitude LFO: Modulation rise, 0 to 3
gkamprand init      0                         ; LFO variability: Amplitude offset, 0 to 1
gkamprandF init      1                        ; LFO variability: Amplitude offset frequency, 0 to 10
gkfrqrand init      0.5                       ; LFO variability: Frequency offset, 0 to 5
gkfrqrandF init      10                       ; LFO variability: Frequency offset frequency, 0 to 10
gkFundRndA init      0.02                     ; Fundamental randomization: Random amplitude, 0 to 2
gkFundRndF init      0                        ; Fundamental randomization: Random frequency, 1e-05 to 30
gkris     init      0.004                     ; Grain envelope: Rise, 0.001 to 0.05
gkdur     init      0.017                     ; Grain envelope: Duration, 0.017 to 1
gkdec     init      0.00541                   ; Grain envelope: Decay, 0.001 to 0.05
gkrndfund init      0                         ; Random fundamental, 0 to 0.1
gkVlLFOAmp init      0                        ; Vowel LFO: Depth, 0 to 1
gkVlLFOFrq init      1                        ; Vowel LFO: Rate, 0 to 20
gkVlRndAmp init      0                        ; Vowel randomization: Random amount, 0 to 1
gkVlRndFrq init      1                        ; Vowel randomization: Random frequency, 0 to 50
kHPF      init      0                         ; EQ: Highpass, 0 to 1
gkHPF     tablei    kHPF, giExp20_20000, 1

kcf       init      0.23                      ; EQ: Cutoff, 0 to 1
gkcf      tablei    kcf, giExp100_8000, 1

gkgain    init      1.5                       ; EQ: Gain, 0 to 15
gkq       init      2.101                     ; EQ: Resonance, 0.707 to 10
kLPF      init      0.98                      ; EQ: Lowpass, 0 to 1
gkLPF     tablei    kLPF, giExp20_20000, 1

gkEQlev   init      0.96                      ; EQ: Level, 0 to 3
gkChoRate init      0.181                     ; Chorus: Rate, 0.001 to 2
gkChoDep  init      0.48                      ; Chorus: Depth, 0 to 1
gkrvbmix  init      0.49                      ; Reverb: Mix, 0 to 1
gkrvbtim  init      0.49                      ; Reverb: Size, 0 to 1
gkhfdiff  init      0.11                      ; Reverb: High frequency diffusion, 0 to 1
gkDlyMix  init      0.48                      ; Delay: Mix, 0 to 1
gkDlyTim  init      0.94053                   ; Delay: Time, 0.001 to 2
gkDlyFB   init      0.2565                    ; Delay: Feedback, 0 to 0.95
gkDlyModDep init      0.02                    ; Delay: Modulation depth, 0 to 1
gkDlyModFrq init      0.1                     ; Delay: Modulation frequency, 0 to 10

kfund2    init      0.88214286                ; X fundamental, 0 to 1
gkfund2   tablei    kfund2, giExp10_2000, 1

gkndx2    init      0.882                     ; Y vowel, 0 to 1
          endif
          endin

          instr     1                         ; FOF INSTRUMENT
          if p4!=0 then                       ; MIDI
ioct      =         p4                        ; READ OCT VALUE FROM MIDI INPUT
; PITCH BEND
iSemitoneBendRange =         12               ; PITCH BEND RANGE IN SEMITONES
imin      =         0                         ; EQUILIBRIUM POSITION
imax      =         iSemitoneBendRange * .0833333 ; MAX PITCH DISPLACEMENT (IN oct FORMAT)
kbend     pchbend   imin, imax                ; PITCH BEND VARIABLE (IN oct FORMAT)
kfund     =         cpsoct(ioct + kbend)      ; SET FUNDEMENTAL
          else                                ; GUI
kfund     =         gkfund                    ; SET FUNDEMENTAL
          endif

; REINITILIZATION CHECK
kSwitch   changed   gkvoice, gkLFOmode        ; IF VARIABLES THAT NEED RE-INITIALIZATION ARE CHANGED kSwitch WILL BE A MOMENTARY '1', OTHERWISE IT IS ZERO
          if kSwitch=1 then                   ; IF kSwitch=1 THEN
          reinit    UPDATE                    ; BEGIN A REINITIALIZATION PASS FROM LABEL 'UPDATE'
          endif                               ; END OF CONDITIONAL BRANCHING
UPDATE:                                       ; A LABEL

; AMPLITUDE ENVELOPE
aenv      linsegr   .0001, .1, 1.5, .3, 1, .1, .0001

; PORTAMENTO FUNCTION
kporttime linseg    0, .001, 1, 1, 1          ; PORTAMENTO FUNCTION
kporttime1 =         kporttime * gkporttime1  ; PORTAMENTO FUNCTION
kporttime2 =         kporttime * gkporttime2  ; PORTAMENTO FUNCTION

iolaps    =         14850                     ; MAXIMUM NUMBER OF OVERLAPS (OVERESTIMATE)
ifna      =         101                       ; WAVEFORM FOR GRAIN CONTENTS
ifnb      =         102                       ; EXPONENTIAL SHAPE USED FOR GRAIN ENVELOPING
itotdur   =         3600                      ; NOTE WILL LAST FOR 1 HOUR (OVERESTIMATE)

; FUNDEMENTAL/FORMANT INPUT FORMAT
ivoice    table     i(gkvoice), 103
          if gkIPmode!=0 kgoto SKIP1
kndx      =         gkndx
SKIP1:
          if gkIPmode!=1 kgoto SKIP2
kndx      =         gkndx2
kfund     =         gkfund2
SKIP2:
          if gkIPmode!=2 kgoto SKIP3
kndx      =         gkndx
kfund     =         cpspch(gkOctave+(gkSemiStep*.01))
SKIP3:

; FUNDEMENTAL_RANDOM_OFFSET
irandfundrange =         i(gkrndfund)
ifundrand random    irandfundrange, -irandfundrange
kFundRndi randomi   gkFundRndA, -gkFundRndA, gkFundRndF
kFundRndh randomh   gkFundRndA, -gkFundRndA, gkFundRndF
kFundRnd  ntrpol    kFundRndi, kFundRndh, gkFundRndType
kfund     =         kfund*(1+ifundrand)*(1+kFundRnd)

; VOWEL_MODULATION
kvowelLFO lfo       gkVlLFOAmp, gkVlLFOFrq, i(gkLFOmode)
kvowelRndi randomi   -gkVlRndAmp, gkVlRndAmp, gkVlRndFrq
kvowelRndh randomh   -gkVlRndAmp, gkVlRndAmp, gkVlRndFrq
kvowelRnd ntrpol    kvowelRndi, kvowelRndh, gkVlRndType
kndx      =         kndx+kvowelLFO+kvowelRnd
kndx      mirror    kndx, 0, 1

; FOF_AMPLITUDE_BANDWIDTH_&_FORMANT_DERIVATION
k1form    table     kndx, 1+ivoice, 1
k1amp     table     kndx, 6+ivoice, 1
k1amp     =         ampdb(k1amp)
k1band    table     kndx, 11+ivoice, 1

k2form    table     kndx, 2+ivoice, 1
k2amp     table     kndx, 7+ivoice, 1
k2amp     =         ampdb(k2amp)
k2band    table     kndx, 12+ivoice, 1

k3form    table     kndx, 3+ivoice, 1
k3amp     table     kndx, 8+ivoice, 1
k3amp     =         ampdb(k3amp)
k3band    table     kndx, 13+ivoice, 1

k4form    table     kndx, 4+ivoice, 1
k4amp     table     kndx, 9+ivoice, 1
k4amp     =         ampdb(k4amp)
k4band    table     kndx, 14+ivoice, 1

k5form    table     kndx, 5+ivoice, 1
k5amp     table     kndx, 10+ivoice, 1
k5amp     =         ampdb(k5amp)
k5band    table     kndx, 15+ivoice, 1

          rireturn                            ; RETURN TO PERFORMANCE TIME PASSES

; PORTAMENTO PARAMETER SMOOTHING APPLIED TO FORMANT, BANDWIDTH AND FUNDEMENTAL PARAMETERS
k1form    portk     k1form, kporttime2
k2form    portk     k2form, kporttime2
k3form    portk     k3form, kporttime2
k4form    portk     k4form, kporttime2
k5form    portk     k5form, kporttime2
k1band    portk     k1band, kporttime2
k2band    portk     k2band, kporttime2
k3band    portk     k3band, kporttime2
k4band    portk     k4band, kporttime2
k5band    portk     k5band, kporttime2
kfund     portk     kfund, kporttime1

; MODULATION
kamprnd   randomi   0, gkamprand, gkamprandF
kmoddep   =         gkmoddep + kamprnd
kmoddep   limit     kmoddep, 0, 1
kfrqrnd   randomi   0, gkfrqrand, gkfrqrandF
kmodfrq   =         gkmodfrq+kfrqrnd
kmoddep   limit     kmoddep, 0, 10
kmodenv   linseg    0, i(gkmoddly)+.00001, 0, i(gkmodris), 1, 1, 1
kvib      oscili    gkvibdep*kmodenv*gkmoddep, kmodfrq, 101
kvib      =         kvib+1
kfund     =         kfund*kvib
ktrm      oscil     gktrmdep*.5*kmodenv*kmoddep, gkmodfrq, 101
ktrm      =         ktrm+.5

; FOF
a1        fof       k1amp, kfund, k1form, gkoct, k1band, gkris, gkdur, gkdec, iolaps, ifna, ifnb, itotdur
a2        fof       k2amp, kfund, k2form, gkoct, k2band, gkris, gkdur, gkdec, iolaps, ifna, ifnb, itotdur
a3        fof       k3amp, kfund, k3form, gkoct, k3band, gkris, gkdur, gkdec, iolaps, ifna, ifnb, itotdur
a4        fof       k4amp, kfund, k4form, gkoct, k4band, gkris, gkdur, gkdec, iolaps, ifna, ifnb, itotdur
a5        fof       k5amp, kfund, k5form, gkoct, k5band, gkris, gkdur, gkdec, iolaps, ifna, ifnb, itotdur

; OUT
avoice    =         (a1+a2+a3+a4+a5) * ktrm * gkoutamp * aenv
gasend    =         gasend + avoice
          endin

          instr     2                         ; INIT

          endin

          instr     3                         ; EQ
aEQ       pareq     gasend, gkcf, ampdb(gkgain), gkq ; APPLY PARAMETRIC EQ
aEQ       buthp     aEQ, gkHPF                ; APPLY HIGH PASS FILTER
aEQ       butlp     aEQ, gkLPF                ; APPLY LOW PASS FILTER
gasend    =         aEQ*gkEQlev               ; CREATE NEW gasend AUDIO VARIABLE
          endin

          instr     4                         ; DRY SIGNAL OUTPUT
aSigL     =         gasend*(1-gkrvbmix)       ; LEFT CHANNEL AUDIO
aSigR     =         gasend*(1-gkrvbmix)       ; RIGHT CHANNEL AUDIO
          outs      aSigL, aSigR              ; SEND AUDIO TO OUTPUTS
          endin

          instr     5                         ; CHORUS
atim1     jspline   .005*gkChoDep, 4  *gkChoRate, 4.1*gkChoRate ; RANDOM SPLINE CURVE FOR DELAY TIME TO BE USED BY CHORUS
atim2     jspline   .005*gkChoDep, 4.1*gkChoRate, 4.2*gkChoRate ; RANDOM SPLINE CURVE FOR DELAY TIME TO BE USED BY CHORUS
atim3     jspline   .005*gkChoDep, 4.2*gkChoRate, 4.3*gkChoRate ; RANDOM SPLINE CURVE FOR DELAY TIME TO BE USED BY CHORUS
; DELAY LINE
aignore   delayr    .01
atap1     deltap3   abs(atim1)+.001
atap2     deltap3   abs(atim2)+.001
atap3     deltap3   abs(atim3)+.001
          delayw    gasend
aSigL     =         atap1+(atap2*.7)          ; LEFT CHANNEL AUDIO
aSigR     =         atap3+(atap2*.7)          ; RIGHT CHANNEL AUDIO
          outs      aSigL, aSigR              ; SEND AUDIO TO OUTPUTS
          endin

          instr     100                       ; REVERB
          denorm    gasend                    ; DENORMALIZE AUDIO SIGNAL
arvbL, arvbR freeverb  gasend, gasend, gkrvbtim, gkhfdiff, sr
aSigL     =         arvbL*gkrvbmix            ; LEFT CHANNEL AUDIO
aSigR     =         arvbR*gkrvbmix            ; RIGHT CHANNEL AUDIO
          outs      aSigL, aSigR              ; SEND AUDIO TO OUTPUTS
          endin

          instr     102                       ; PING PONG DELAY
iporttime init      .2
kporttime linseg    0, .001, iporttime, 1, iporttime

kDlyTim   portk     gkDlyTim, kporttime
kDlyMod   lfo       gkDlyModDep, gkDlyModFrq, 0
kDlyTim   =         kDlyTim+kDlyMod
kDlyTim   limit     kDlyTim, .001, 2
aDlyTim   interp    kDlyTim

imaxdelay =         2                         ; MAXIMUM DELAY TIME

; LEFT CHANNEL OFFSETTING DELAY (NO FEEDBACK!)
aBuffer   delayr    imaxdelay*.5
aLeftOffset deltap3   aDlyTim*.5
          delayw    gasend*gkDlyMix

; LEFT CHANNEL DELAY WITH FEEDBACK
aFBsigL   init      0
aBuffer   delayr    imaxdelay
aDlySigL  deltap3   aDlyTim
          delayw    aLeftOffset + aFBsigL
aFBsigL   =         aDlySigL * gkDlyFB

; RIGHT CHANNEL DELAY WITH FEEDBACK
aFBsigR   init      0
aBuffer   delayr    imaxdelay
aDlySigR  deltap3   aDlyTim
          delayw    (gasend*gkDlyMix) + aFBsigR
aFBsigR   =         aDlySigR * gkDlyFB
aSigL     =         aDlySigL+aLeftOffset      ; LEFT CHANNEL AUDIO
aSigR     =         aDlySigR                  ; RIGHT CHANNEL AUDIO
          outs      aSigL, aSigR              ; SEND AUDIO TO OUTPUTS
          endin

          instr     300                       ; CLEAR GLOBAL VARIBLES
gasend    =         0
          endin
</CsInstruments>
<CsScore>
f 101 0 4096 10 1  ; SINE WAVE
f 102 0 1024 19 0.5 0.5 270 0.5  ; EXPONENTIAL CURVE USED TO DEFINE THE ENVELOPE SHAPE OF FOF PULSES
f 103 0 16 -2 0 15 30 45 60  ; INDEXING USED BY VOICE SELECTER BUTTON

; Function tables storing data for various voice formants
; BASS
f 1 0 32768 -7 600 10922 400 10922 250 10924 350  ; FREQ
f 2 0 32768 -7 1040 10922 1620 10922 1750 10924 600  ; FREQ
f 3 0 32768 -7 2250 10922 2400 10922 2600 10924 2400  ; FREQ
f 4 0 32768 -7 2450 10922 2800 10922 3050 10924 2675  ; FREQ
f 5 0 32768 -7 2750 10922 3100 10922 3340 10924 2950  ; FREQ
f 6 0 32768 -7 0 10922 0 10922 0 10924 0  ; dB
f 7 0 32768 -7 -7 10922 -12 10922 -30 10924 -20  ; dB
f 8 0 32768 -7 -9 10922 -9 10922 -16 10924 -32  ; dB
f 9 0 32768 -7 -9 10922 -12 10922 -22 10924 -28  ; dB
f 10 0 32768 -7 -20 10922 -18 10922 -28 10924 -36  ; dB
f 11 0 32768 -7 60 10922 40 10922 60 10924 40  ; BAND WIDTH
f 12 0 32768 -7 70 10922 80 10922 90 10924 80  ; BAND WIDTH
f 13 0 32768 -7 110 10922 100 10922 100 10924 100  ; BAND WIDTH
f 14 0 32768 -7 120 10922 120 10922 120 10924 120  ; BAND WIDTH
f 15 0 32768 -7 130 10922 120 10922 120 10924 120  ; BAND WIDTH
; TENOR
f 16 0 32768 -7 650 8192 400 8192 290 8192 400 8192 350  ; FREQ
f 17 0 32768 -7 1080 8192 1700 8192 1870 8192 800 8192 600  ; FREQ
f 18 0 32768 -7 2650 8192 2600 8192 2800 8192 2600 8192 2700  ; FREQ
f 19 0 32768 -7 2900 8192 3200 8192 3250 8192 2800 8192 2900  ; FREQ
f 20 0 32768 -7 3250 8192 3580 8192 3540 8192 3000 8192 3300  ; FREQ
f 21 0 32768 -7 0 8192 0 8192 0 8192 0 8192 0  ; dB
f 22 0 32768 -7 -6 8192 -14 8192 -15 8192 -10 8192 -20  ; dB
f 23 0 32768 -7 -7 8192 -12 8192 -18 8192 -12 8192 -17  ; dB
f 24 0 32768 -7 -8 8192 -14 8192 -20 8192 -12 8192 -14  ; dB
f 25 0 32768 -7 -22 8192 -20 8192 -30 8192 -26 8192 -26  ; dB
f 26 0 32768 -7 80 8192 70 8192 40 8192 40 8192 40  ; BAND WIDTH
f 27 0 32768 -7 90 8192 80 8192 90 8192 80 8192 60  ; BAND WIDTH
f 28 0 32768 -7 120 8192 100 8192 100 8192 100 8192 100  ; BAND WIDTH
f 29 0 32768 -7 130 8192 120 8192 120 8192 120 8192 120  ; BAND WIDTH
f 30 0 32768 -7 140 8192 120 8192 120 8192 120 8192 120  ; BAND WIDTH
; COUNTER TENOR
f 31 0 32768 -7 660 8192 440 8192 270 8192 430 8192 370  ; FREQ
f 32 0 32768 -7 1120 8192 1800 8192 1850 8192 820 8192 630  ; FREQ
f 33 0 32768 -7 2750 8192 2700 8192 2900 8192 2700 8192 2750  ; FREQ
f 34 0 32768 -7 3000 8192 3000 8192 3350 8192 3000 8192 3000  ; FREQ
f 35 0 32768 -7 3350 8192 3300 8192 3590 8192 3300 8192 3400  ; FREQ
f 36 0 32768 -7 0 8192 0 8192 0 8192 0 8192 0  ; dB
f 37 0 32768 -7 -6 8192 -14 8192 -24 8192 -10 8192 -20  ; dB
f 38 0 32768 -7 -23 8192 -18 8192 -24 8192 -26 8192 -23  ; dB
f 39 0 32768 -7 -24 8192 -20 8192 -36 8192 -22 8192 -30  ; dB
f 40 0 32768 -7 -38 8192 -20 8192 -36 8192 -34 8192 -30  ; dB
f 41 0 32768 -7 80 8192 70 8192 40 8192 40 8192 40  ; BAND WIDTH
f 42 0 32768 -7 90 8192 80 8192 90 8192 80 8192 60  ; BAND WIDTH
f 43 0 32768 -7 120 8192 100 8192 100 8192 100 8192 100  ; BAND WIDTH
f 44 0 32768 -7 130 8192 120 8192 120 8192 120 8192 120  ; BAND WIDTH
f 45 0 32768 -7 140 8192 120 8192 120 8192 120 8192 120  ; BAND WIDTH
; ALTO
f 46 0 32768 -7 800 8192 400 8192 350 8192 450 8192 325  ; FREQ
f 47 0 32768 -7 1150 8192 1600 8192 1700 8192 800 8192 700  ; FREQ
f 48 0 32768 -7 2800 8192 2700 8192 2700 8192 2830 8192 2530  ; FREQ
f 49 0 32768 -7 3500 8192 3300 8192 3700 8192 3500 8192 2500  ; FREQ
f 50 0 32768 -7 4950 8192 4950 8192 4950 8192 4950 8192 4950  ; FREQ
f 51 0 32768 -7 0 8192 0 8192 0 8192 0 8192 0  ; dB
f 52 0 32768 -7 -4 8192 -24 8192 -20 8192 -9 8192 -12  ; dB
f 53 0 32768 -7 -20 8192 -30 8192 -30 8192 -16 8192 -30  ; dB
f 54 0 32768 -7 -36 8192 -35 8192 -36 8192 -28 8192 -40  ; dB
f 55 0 32768 -7 -60 8192 -60 8192 -60 8192 -55 8192 -64  ; dB
f 56 0 32768 -7 50 8192 60 8192 50 8192 70 8192 50  ; BAND WIDTH
f 57 0 32768 -7 60 8192 80 8192 100 8192 80 8192 60  ; BAND WIDTH
f 58 0 32768 -7 170 8192 120 8192 120 8192 100 8192 170  ; BAND WIDTH
f 59 0 32768 -7 180 8192 150 8192 150 8192 130 8192 180  ; BAND WIDTH
f 60 0 32768 -7 200 8192 200 8192 200 8192 135 8192 200  ; BAND WIDTH
; SOPRANO
f 61 0 32768 -7 800 8192 350 8192 270 8192 450 8192 325  ; FREQ
f 62 0 32768 -7 1150 8192 2000 8192 2140 8192 800 8192 700  ; FREQ
f 63 0 32768 -7 2900 8192 2800 8192 2950 8192 2830 8192 2700  ; FREQ
f 64 0 32768 -7 3900 8192 3600 8192 3900 8192 3800 8192 3800  ; FREQ
f 65 0 32768 -7 4950 8192 4950 8192 4950 8192 4950 8192 4950  ; FREQ
f 66 0 32768 -7 0 8192 0 8192 0 8192 0 8192 0  ; dB
f 67 0 32768 -7 -6 8192 -20 8192 -12 8192 -11 8192 -16  ; dB
f 68 0 32768 -7 -32 8192 -15 8192 -26 8192 -22 8192 -35  ; dB
f 69 0 32768 -7 -20 8192 -40 8192 -26 8192 -22 8192 -40  ; dB
f 70 0 32768 -7 -50 8192 -56 8192 -44 8192 -50 8192 -60  ; dB
f 71 0 32768 -7 80 8192 60 8192 60 8192 70 8192 50  ; BAND WIDTH
f 72 0 32768 -7 90 8192 90 8192 90 8192 80 8192 60  ; BAND WIDTH
f 73 0 32768 -7 120 8192 100 8192 100 8192 100 8192 170  ; BAND WIDTH
f 74 0 32768 -7 130 8192 150 8192 120 8192 130 8192 180  ; BAND WIDTH
f 75 0 32768 -7 140 8192 200 8192 120 8192 135 8192 200  ; BAND WIDTH

; INSTR | START | DURATION
i 10 0 36  ; GUI

i 2   0.1 0  ; INIT
i 4   0   36  ; DRY OUTPUT
i 300 0   36  ; RESETTING OF GLOBAL AUDIO VARIABLES
i 1   0   12
i 3   0   12
i 5   0   12
i 100 0   12
i 102 0   12
</CsScore>
</CsoundSynthesizer>
