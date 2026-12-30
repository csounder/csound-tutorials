<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-alves-hiway-3.csd: Highway 70, Part 3
; Bill Alves. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ORCHESTRA FILE FOR PART 3 OF HIGHWAY 70 BY BILL ALVES (C)1997

gaverbl   init      0                       ; INITIALIZE THE REVERB GLOBALS
gaverbr   init      0
gipref    init      16.88751                ; INITIALIZE THE PITCH REFERENCE (C# OCTAVE 1)
gitempo   init      212.001                 ; FOR BEAT TO SECOND CONVERSION
gklevell  init      1.14                    ; GLOBAL LEVEL CONTROLS
gklevelr  init      1.14

; PITCH REFERENCE CHANGE
          instr     1                       ; SETS NEW GLOBAL PITCH REF TO P4
; MUST BE NUMBERED 1 TO BE CALLED FIRST
gipref    =         p4
          endin

; GLOBAL LEVEL CHANGE
          instr     2                       ; THIS INSTRUMENT EFFECTS OVERALL CHANGES IN VOLUME
ilevellstart =         p4                   ; CRESCENDO OR DECRESCENDO FROM P4 (LEFT)
ilevelrstart =         p5                   ; AND P5 (RIGHT) TO
ilevellend =         p6                     ; LEVEL P6 (LEFT)
ilevelrend =         p7                     ; AND P7 (RIGHT)
itime     =         p3                      ; OVER THE DURATION P3
gklevell  line      ilevellstart, itime, ilevellend
gklevelr  line      ilevelrstart, itime, ilevelrend
          endin

; HIGH GTR
          instr     3                       ; GUITAR SAMPLE WITH RESONANT UPPER OCTAVE
; P4  =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-10         NOT USED
; P11 =    PAN
; P12      NOT USED
; P13 =    BRIGHTNESS
ioct      pow       2, (p7-2)
iorigpch  =         223                     ; ORIGINAL FREQ OF THE GUITAR SAMPLE
ipan      =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
imaxamp   =         0.001                   ; OVERALL AMP FACTOR
ifreq     =         gipref*ioct*p5/p6       ; CALCULATE FREQUENCY OF NOTE
irelease  =         0.08                    ; TO EXTEND THE RELEASE PAST P3
p3        =         p3+irelease             ;

kenv      linseg    0, 0.03, p4, p3-irelease, p4, irelease, 0
aorig     diskin    "gtrA4.aif", ifreq/iorigpch, 0
kfiltenv  line      ifreq*p13, p3, ifreq*2  ; FILTER ENVELOPE, P13 IS BRIGHTNESS
afilt     butterlp  aorig, kfiltenv
afilt     balance   afilt, aorig            ; NORMALIZE AMPLITUDE
acomb     comb      aorig, 9, 2/ifreq       ; RESONATE UPPER OCTAVE
acomb     balance   acomb, aorig            ; NORMALIZE AMPLITUDE
asig      =         (acomb+afilt)*imaxamp*kenv
asigl     =         asig*ipan*gklevell
asigr     =         asig*(1-ipan)*gklevelr
          outs      (asigl*.71)*0.871, (asigr*.71)*0.871
gaverbl   =         gaverbl+asigl*0.1
gaverbr   =         gaverbr+asigr*0.1
          endin

; VOICE CONVOLVED GUITAR
          instr     4                       ; INSTRUMENT TO PLAY A GUITAR CONVOLVED WITH A VOICE SAMPLE
; P4       =    LOUDNESS
; P5-7     =    START PITCH NUM/DEN, OCT
; P8-10    =    END PITCH NUM/DEN, OCT
; P11      =    START PAN
; P12      =    END PAN
; P13      =    ATTACK
; P14      =    DECAY
; P15      =    PEAK
istartoct pow       2, (p7-1)
iendoct   pow       2, (p10-1)
istartp   =         gipref*istartoct*p5/p6  ; BEGINNING PITCH OF NOTE
iendp     =         gipref*iendoct*p8/p9    ; ENDING PITCH OF NOTE
istartpan =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
iendpan   =         (p12+1)/2               ; PAN AT END OF NOTE
imaxamp   =         0.015                   ; OVERALL AMP FACTOR
iattack   =         p13*60/gitempo          ; CONVERT TO SECONDS
idecay    =         p14*60/gitempo          ; CONVERT TO SECONDS
ipeak     =         p15*60/gitempo          ; CONVERT TO SECONDS
igtrfreq  =         750                     ; ORIGINAL FREQ OF GUITAR SAMPLE
ivcfreq   =         750                     ; ORIGINAL FREQ OF CONVOLVED SAMPLE
idepth    =         0.5                     ; MAX DEPTH OF DELAY IN SECONDS
idelay1   linrand   idepth                  ; RANDOM DELAY TIME UP TO IDEPTH
idelay2   linrand   idepth
idelay3   linrand   idepth
irelease  =         0.2                     ; TO EXTEND THE RELEASE PAST P3
p3        =         p3+irelease
; TRIANGULAR LOUDNESS ENVELOPE
kenv      linseg    0, iattack, p4, p3-iattack-idecay, p4, idecay, 0
kfreqndx  linseg    0, ipeak, 0.75, p3-ipeak, 1 ; LOOKUP SPLINE PITCH ENVELOPE
kfreq     tablei    kfreqndx, 3, 1          ; PITCH ENVELOPE LOOKUP
kfreq     =         kfreq*(istartp-iendp)+iendp
kpan      linseg    istartpan, ipeak, iendpan, p3-ipeak, iendpan
agtr      diskin    "warpgtrf.aif", kfreq/igtrfreq ; TIME-STRETCHED GTR
avc       diskin    "gtrvcfs4.aif", kfreq/ivcfreq ; GTR CONVOLVED W/VOICE
agtr      tone      agtr, kfreq*1.5         ; smooth out with lp filter
ares      =         avc*2+agtr              ; MIX GTR WITH CONVOLUTION
a0        delayr    idepth                  ; TRIPLE-TAP DELAY LINE AT RANDOM TIMES
a1        deltapi   idelay1
a2        deltapi   idelay2
a3        deltapi   idelay3
          delayw    ares
asig      =         ares+a1+a2+a3
asig      balance   asig, agtr              ; NORMALIZE AMPLITUDE
asig      =         asig*kenv*imaxamp
asigl     =         asig*kpan*gklevell
asigr     =         asig*(1-kpan)*gklevelr
          outs      (asigl*.71)*0.871, (asigr*.71)*0.871
gaverbl   =         gaverbl+asigl*0.2
gaverbr   =         gaverbr+asigr*0.2
          endin

; DOPPLER
          instr     5                       ; PLAYS BACK CAR HORN SAMPLE WITH DOPPLER-LIKE PITCH SLIDE
; P4       =    LOUDNESS
; P5-7     =    START PITCH NUM/DEN, OCT
; P8-10    =    END PITCH NUM/DEN, OCT
; P11      =    START PAN
; P12      =    END PAN
; P13      =    BRIGHTNESS
; P14      =    DELAY DEPTH
; P15      =    PEAK TIME
istartoct pow       2, (p7-3)
iendoct   pow       2, (p10-3)
istartp   =         gipref*istartoct*p5/p6  ; BEGINNING PITCH OF NOTE
iendp     =         gipref*iendoct*p8/p9    ; ENDING PITCH OF NOTE
imaxamp   =         0.001                   ; OVERALL AMP FACTOR
iorigpch  =         376                     ; ORIGINAL FREQ OF THE CAR HORN FUND.
istartpan =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
iendpan   =         (p12+1)/2               ; PAN AT END OF NOTE
idepth    =         p14                     ; MAX DEPTH OF DELAY IN SECONDS
idelay1   linrand   idepth                  ; RANDOM DELAY TIMES UP TO IDEPTH
idelay2   linrand   idepth
idelay3   linrand   idepth
ipeak     =         p15*60/gitempo          ; convert to seconds
; TRIANGULAR LOUDNESS ENVELOPE
kenv      linseg    0, ipeak, p4, p3-ipeak, 0 ; P4 IS LOUDNESS, IPEAK IS PEAK TIME
kpan      linseg    istartpan, ipeak, iendpan, p3-ipeak, iendpan
kfreqndx  linseg    0, ipeak, 0.895, p3-ipeak, 1 ; LOOKUP SPLINE PITCH ENVELOPE
kfreq     tablei    kfreqndx, 2, 1          ; PITCH ENVELOPE
kspeed    =         (kfreq*(istartp-iendp)+iendp)/iorigpch
asamp     diskin    "carhorn.aif", kspeed
kfiltenv  =         kspeed*iorigpch*p13*(1+kenv)/p4 ; LP FILTER ENVELOPE
ares      butterlp  asamp, kfiltenv
aorig     balance   ares, asamp             ; NORMALIZE AMPLITUDE
a0        delayr    idepth                  ; TRIPLE-TAP DELAY LINE AT RANDOM TIMES
a1        deltapi   idelay1
a2        deltapi   idelay2
a3        deltapi   idelay3
          delayw    aorig
asig      =         (aorig+a1+a2+a3)*kenv*imaxamp
asigl     =         asig*kpan*gklevell
asigr     =         asig*(1-kpan)*gklevelr
          outs      (asigl*.71)*0.871, (asigr*.71)*0.871
gaverbl   =         gaverbl+asigl
gaverbr   =         gaverbr+asigr
          endin

; GUITAR 1
          instr     6                       ; INSTRUMENT TO PLAY A COMBED DISTORTED GUITAR
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-10         NOT USED
; P11      =    PAN
; P12      =    ATTACK
; P13      =    BRIGHTNESS
ioct      pow       2, (p7-3)
iorigpch  =         113                     ; ORIGINAL FREQ OF THE GUITAR SAMPLE
ipan      =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
imaxamp   =         0.002                   ; OVERALL AMP FACTOR
ifreq     =         gipref*ioct*p5/p6       ; CALCULATE FREQUENCY OF NOTE
irelease  =         0.2                     ; TO EXTEND THE RELEASE PAST P3
p3        =         p3+irelease

kenv      linseg    0, p12, p4, p3-0.06, 0
asamp     diskin    "disgtrA4.aif", ifreq/(4*iorigpch), 0
acomb     comb      asamp, 99, 1/ifreq      ; FILTER OUT EVERYTHING BUT HARMONICS
asigf     butterlp  acomb, ifreq*p13        ; LP FILTER, P13 IS BRIGHTNESS
asigh     butterhp  asigf, ifreq/2          ; ALSO HP
asig      balance   asigh, asamp            ; NORMALIZE AMPLITUDE
asig      =         asig*imaxamp*kenv
asigl     =         asig*ipan*gklevell
asigr     =         asig*(1-ipan)*gklevelr
          outs      (asigl*.71)*0.871, (asigr*.71)*0.871
gaverbl   =         gaverbl+asigl*0.2
gaverbr   =         gaverbr+asigr*0.2
          endin

; GUITAR 2
          instr     7                       ; INSTRUMENT TO RING MODULATE GLOCK SAMPLE
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-10         NOT USED
; P11      =    PAN
; P12      =    ATTACK
; P13      =    BRIGHTNESS
ioct      pow       2, (p7-3)
iorigpch  =         440                     ; ORIGINAL FREQ OF THE GLOCK SAMPLE
ipan      =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
imaxamp   =         0.005                   ; OVERALL AMP FACTOR
ifreq     =         gipref*ioct*p5/p6       ; CALCULATE FREQUENCY OF NOTE
irelease  =         0.08                    ; TO EXTEND THE RELEASE PAST P3
p3        =         p3+irelease

kcenv     linseg    0, p12, p4, p3-irelease-0.02, p4, irelease, 0 ; CARRIER ENV.
kmenv     linseg    0, 0.08, p13/10, 0.2, 0 ; MODULATOR ENVELOPE
amod      oscili    kmenv, 11.4142*ifreq, 4 ; SINE WAVE AT NONHARMONIC FREQ
acar      diskin    "glockA5.aif", ifreq/iorigpch, 0 ; GLOCK SAMPLE
acarf     tone      acar, ifreq*3           ; LP FILTER SAMPLE
acarf     balance   acarf, acar             ; NORMALIZE AMPLITUDE
asig      =         acarf*kmenv*amod        ; RING MODULATE SAMPLE
asig      butterhp  asig, ifreq             ; FILTER OUT LF SIDEBANDS
asig      balance   asig, acar              ; NORMALIZE AMPLITUDE
asig      =         (asig*0.2+acarf*2)*imaxamp*kcenv ; MIX MODULATED SIGNAL
asigl     =         asig*ipan*gklevell      ; with original
asigr     =         asig*(1-ipan)*gklevelr
          outs      (asigl*.71)*0.871, (asigr*.71)*0.871
gaverbl   =         gaverbl+asigl*0.2
gaverbr   =         gaverbr+asigr*0.2
          endin

; GUITAR 3
          instr     8                       ; INSTRUMENT TO PLAY GLOCK SAMPLE
; P4  =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-10    NOT USED
; P11 =    PAN
; P12 =    ATTACK
; P13 =    BRIGHTNESS
ioct      pow       2, (p7-4)
iorigpch  =         440                     ; ORIGINAL FREQ OF THE GLOCK SAMPLE
ipan      =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
imaxamp   =         0.05                    ; OVERALL AMP FACTOR
ifreq     =         gipref*ioct*p5/p6       ; CALCULATE FREQUENCY OF NOTE
irelease  =         0.08                    ; TO EXTEND THE RELEASE PAST P3
p3        =         p3+irelease
; print          ifreq

kenv      linseg    0, p12, p4, p3-p12, 0
aorig     diskin    "glockA5.aif", ifreq/iorigpch, 0.05
acarf     tone      aorig, ifreq*p13        ; LP FILTER SAMPLE, P13 IS BRIGHTNESS
asig      butterhp  acarf, ifreq/2          ; HP TOO
asig      =         asig*imaxamp*kenv
asigl     =         asig*ipan*gklevell
asigr     =         asig*(1-ipan)*gklevelr
          outs      (asigl*.71)*0.871, (asigr*.71)*0.871
gaverbl   =         gaverbl+asigl*0.1
gaverbr   =         gaverbr+asigr*0.1
          endin

; BASS
          instr     9                       ; INSTRUMENT TO PLAY AND DISTORT BASS SAMPLE
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-10         NOT USED
; P11      =    START PAN
; P12      =    END PAN
; P13      =    BRIGHTNESS
ioct      pow       2, (p7-2)
iorigpch  =         113                     ; ORIGINAL FREQ OF THE BASS SAMPLE
imaxamp   =         0.002                   ; OVERALL AMP FACTOR
istartpan =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
iendpan   =         (p12+1)/2               ; PAN AT END OF NOTE
ifreq     =         gipref*ioct*p5/p6       ; CALCULATE FREQUENCY OF NOTE
irelease  =         0.05                    ; TO EXTEND THE RELEASE PAST P3
p3        =         p3+irelease             ;

kpan      linseg    istartpan, p3, iendpan
kenv      linseg    0, 0.05, p4, p3-irelease-0.05, p4, irelease, 0
asig      diskin    "BassA3.aif", ifreq/iorigpch, 0
asamp     tablei    ((asig/32768)+1)/2, 1, 1 ; NON-LINEAR DISTORTION LOOKUP
kfiltenv  linseg    ifreq*p13, 0.5, ifreq*p13/8, 0.5, ifreq*p13, p3-1, ifreq*p13
ares      butterlp  asamp, kfiltenv         ; LP FILTER SWEEP (ON LONG NOTES)
ares      butterhp  ares, ifreq/2           ; HP TOO
aorig     balance   ares, asamp             ; NORMALIZE AMPLITUDE
asig      =         asig*imaxamp*kenv
asigl     =         asig*kpan*gklevell
asigr     =         asig*(1-kpan)*gklevelr
          outs      (asigl*.71)*0.871, (asigr*.71)*0.871
gaverbl   =         gaverbl+asigl*0.5
gaverbr   =         gaverbr+asigr*0.5
          endin

; GLOCK
          instr     10                      ; INSTRUMENT TO PLAY GLOCK SAMPLE WITH RANDOM PAN
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-12         NOT USED
; P13      =    BRIGHTNESS
ioct      pow       2, (p7+1)
iorigpch  =         3520                    ; ORIGINAL FREQ OF THE GLOCK SAMPLE
imaxamp   =         0.004                   ; OVERALL AMP FACTOR
ifreq     =         gipref*ioct*p5/p6       ; CALCULATE FREQUENCY OF NOTE
irelease  =         1                       ; TO EXTEND THE RELEASE PAST P3
p3        =         p3+irelease             ;
ipan      linrand   1                       ; RANDOM PAN FOR EACH NOTE

kenv      linseg    p4, p3-0.1, p4, 0.1, 0
aorig     diskin    "glockA5.aif", ifreq/iorigpch, 0
kfiltenv  line      ifreq*p13, p3, ifreq/5  ; LP FILTER ENVELOPE
afilt     tone      aorig, kfiltenv
asig      balance   afilt, aorig            ; NORMALIZE AMPLITUDE
asig      =         asig*imaxamp*kenv
asigl     =         asig*ipan*gklevell
asigr     =         asig*(1-ipan)*gklevelr
          outs      (asigl*.71)*0.871, (asigr*.71)*0.871
gaverbl   =         gaverbl+asigl*1.7
gaverbr   =         gaverbr+asigr*1.5
          endin

; CAR DOOR
          instr     11                      ; DRUM-LIKE SOUND
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-10         NOT USED
; P11      =    PAN
ioct      pow       2, (p7-2)
iorigpch  =         175                     ; REFERENCE FREQ OF THE CAR DOOR SAMPLE
imaxamp   =         0.002                   ; OVERALL AMP FACTOR
ifreq     =         gipref*ioct*p5/p6       ; CALCULATE FREQUENCY OF NOTE
ipan      =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
irelease  =         0                       ; TO EXTEND THE RELEASE PAST P3
p3        =         p3+irelease             ;

kenv      linseg    p4, p3-0.1, p4, 0.1, 0
aorig     diskin    "LoCarDr.aif", ifreq/iorigpch, 0
asig      =         aorig*imaxamp*kenv
asigl     =         asig*ipan*gklevell
asigr     =         asig*(1-ipan)*gklevelr
          outs      (asigl*.71)*0.871, (asigr*.71)*0.871
gaverbl   =         gaverbl+asigl*0.01      ; MINIMUM REVERB SEND FOR DRUM
gaverbr   =         gaverbr+asigr*0.01
          endin

; GONG
          instr     12                      ; INSTRUMENT TO PLAY GONG SAMPLE
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-10         NOT USED
; P11      =    PAN
ioct      pow       2, (p7-2)
iorigpch  =         55                      ; ORIGINAL FREQ OF THE GONG SAMPLE
imaxamp   =         0.003                   ; OVERALL AMP FACTOR
ifreq     =         gipref*ioct*p5/p6       ; CALCULATE FREQUENCY OF NOTE
irelease  =         0                       ; TO EXTEND THE RELEASE PAST P3
p3        =         p3+irelease
ipan      =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE

kenv      linseg    p4, p3-0.1, p4, 0.1, 0
aorig     diskin    "Gong.aif", ifreq/iorigpch, 0
asig      =         aorig*imaxamp*kenv
asigl     =         asig*ipan*gklevell
asigr     =         asig*(1-ipan)*gklevelr
          outs      (asigl*.71)*0.871, (asigr*.71)*0.871
gaverbl   =         gaverbl+asigl
gaverbr   =         gaverbr+asigr
          endin

; REVERB
          instr     99                      ; REVERB INSTRUMENT, RUNS ALWAYS, MUST BE NUMBERED LAST
averbl    reverb    gaverbl, 2              ; USE DIFFERENT REVERB ALGORITHMS
averbr    reverb2   gaverbr, 1.5, 0.3       ; FOR LEFT AND RIGHT CHANNELS
          outs ((averbl*0.2+averbr*0.05)*.71)*0.871, ((averbl*0.05+averbr*0.2)*.71)*0.871
gaverbl   =         0                       ; REINITIALIZE GLOBAL REVERB VARIABLES
gaverbr   =         0
          endin
</CsInstruments>
<CsScore>
; Score file for part 3 of highway 70 by bill alves (c)1997

; DISTORTION LOOKUP FOR BASS INSTR
f 1 0 256 7 -1 100 -1 56 1 100 1
; SPLINE PITCH ENVELOPE FOR DOPPLER
f 2 0 4096 8 1 2301 0.86 897 0.55 468 0 182 0.01 248 0
; SPLINE PITCH ENVELOPE FOR SUSTAIN
f 3 0 4096 8 1 2048 0.1 1024 0 1024 0
; SINE WAVE FOR MODULATION
f 4 0 8192 10 1

t 0.000 212.001

; SECTION 3 -- MEASURE 120
i 1  0 0.01 16.88751  ; PITCH REF = C# 1ST OCTAVE (A=440)
i 99 0 230  ; TURN ON REVERB

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start dur  loud pitch ratio oct end pitch oct pan endpan bright
i 3     12.00 5.50 40   3     2     3   0   0     0   0   0.01   5
i 3     12.00 5.50 40   1     1     4   0   0     0   0   0.01   5
i 3     12.00 5.50 40   7     6     4   0   0     0   0   0.01   5
i 3     12.00 5.50 40   3     2     4   0   0     0   0   0.01   5

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start   dur   loud pitch ratio oct end pitch oct pan endpan bright
i 10    36.000  12.00 75   7     4     4   0   0     0   0.5 0      2
i 10    36.000  12.00 75   7     6     5   0   0     0   0.5 0      2
i 10    36.000  12.00 75   7     4     5   0   0     0   0.5 0      2
i 10    48.000  1.500 75   1     1     6   0   0     0   0.5 0      2
i 10    49.500  1.500 75   7     6     6   0   0     0   0.5 0      2
i 10    51.000  1.500 75   3     2     6   0   0     0   0.5 0      2
i 10    52.500  3.000 75   49    36    6   0   0     0   0.5 0      2
i 10    55.500  3.000 75   21    16    6   0   0     0   0.5 0      2
i 10    58.500  1.500 75   9     7     6   0   0     0   0.5 0      2
i 10    60.000  1.500 75   7     4     5   0   0     0   0.5 0      2
i 10    61.500  1.500 75   7     6     6   0   0     0   0.5 0      2
i 10    63.000  1.500 75   3     2     6   0   0     0   0.5 0      2
i 10    64.500  3.000 75   49    36    6   0   0     0   0.5 0      2
i 10    67.500  4.500 75   21    16    6   0   0     0   0.5 0      2
i 10    72.000  1.500 75   1     1     6   0   0     0   0.5 0      2
i 10    73.500  1.500 75   7     6     6   0   0     0   0.5 0      2
i 10    75.000  1.500 75   3     2     6   0   0     0   0.5 0      2
i 10    76.500  3.000 75   49    36    6   0   0     0   0.5 0      2
i 10    79.500  3.000 75   21    16    6   0   0     0   0.5 0      2
i 10    82.500  1.500 75   9     7     6   0   0     0   0.5 0      2
i 10    84.000  1.500 75   7     4     5   0   0     0   0.5 0      2
i 10    85.500  1.500 75   7     6     6   0   0     0   0.5 0      2
i 10    87.000  1.500 75   3     2     6   0   0     0   0.5 0      2
i 10    88.500  3.000 75   49    36    6   0   0     0   0.5 0      2
i 10    91.500  4.500 75   21    16    6   0   0     0   0.5 0      2
i 10    96.000  1.500 75   1     1     6   0   0     0   0.5 0      2
i 10    97.500  1.500 75   7     6     6   0   0     0   0.5 0      2
i 10    99.000  1.500 75   3     2     6   0   0     0   0.5 0      2
i 10    100.500 3.000 75   49    36    6   0   0     0   0.5 0      2
i 10    103.500 3.000 75   21    16    6   0   0     0   0.5 0      2
i 10    106.500 1.500 75   9     7     6   0   0     0   0.5 0      2
i 10    108.000 1.500 75   49    48    6   0   0     0   0.5 0      2
i 10    109.500 1.500 76   7     6     6   0   0     0   0.5 0      2
i 10    111.000 1.500 77   3     2     6   0   0     0   0.5 0      2
i 10    112.500 3.000 78   49    36    6   0   0     0   0.5 0      2
i 10    115.500 3.000 79   21    16    6   0   0     0   0.5 0      2
i 10    118.500 1.500 80   9     7     6   0   0     0   0.5 0      2
i 10    120.000 1.500 81   49    48    6   0   0     0   0.5 0      2
i 10    121.500 1.500 82   9     8     6   0   0     0   0.5 0      2
i 10    123.000 1.500 83   3     2     6   0   0     0   0.5 0      2
i 10    124.500 3.000 84   49    36    6   0   0     0   0.5 0      2
i 10    127.500 3.000 85   21    16    6   0   0     0   0.5 0      2
i 10    130.500 1.500 86   9     7     6   0   0     0   0.5 0      2
i 10    132.000 1.500 87   49    48    6   0   0     0   0.5 0      2
i 10    133.500 1.500 88   9     8     6   0   0     0   0.5 0      2
i 10    135.000 1.500 89   3     2     6   0   0     0   0.5 0      2
i 10    136.500 1.500 90   49    36    6   0   0     0   0.5 0      2
i 10    138.000 1.500 91   9     7     6   0   0     0   0.5 0      2
i 10    139.500 1.500 92   9     8     6   0   0     0   0.5 0      2
i 10    141.000 1.500 93   49    48    6   0   0     0   0.5 0      2
i 10    142.500 1.500 94   1     1     6   0   0     0   0.5 0      2

; 1   2         3    4    5    6    7    8    9    10   11   12   13   14   15
; instr start  dur   loud pitch ratio oct end pitch oct pan endpan attack decay peak
i 9     0.000  12.00 100  1     1     4   1   1     4   0   0      1      3     6
i 9     12.000 12.00 100  1     1     3   1   1     3   0   0      1      3     6
i 9     24.000 12.00 100  1     1     5   1   1     5   0   0      1      3     6
i 9     36.000 12.00 100  7     6     4   7   6     4   0   0      1      3     6
i 9     48.000 12.00 100  1     1     5   1   1     5   0   0      1      3     6

i 4 0.000   12.00 62 21 16 6 21 16       6 -0.5 -0.5 1   10  0
i 4 0.000   12.00 62 1  1  7 1  1        7 1    1    1   10  0
i 4 0.000   12.00 62 3  2  7 3  2        7 -1   -1   1   10  0
i 4 0.000   12.00 62 7  6  8 7  6        8 0.5  0.5  1   10  0
i 4 12.000  9.00  40 1  1  7 1  1        7 1    1    4   4   0
i 4 12.000  12.00 40 1  1  4 1  1        4 0    0    6   6   0
i 4 14.000  7.000 40 3  2  7 3  2        7 -1   -1   3   3   0
i 4 16.000  8.000 40 21 16 6 21 16       6 -0.5 -0.5 4   4   0
i 4 18.000  7.000 40 7  6  8 7  6        8 0.5  0.5  3   3   0
i 4 21.000  9.000 40 1  1  7 1  1        7 1    1    4   4   0
i 4 23.000  7.000 40 3  2  7 3  2        7 -1   -1   3   3   0
i 4 25.000  8.000 40 21 16 6 21 16       6 -0.5 -0.5 4   4   0
i 4 27.000  12.00 25 7  6  8 7  6        8 0.5  0.5  6   6   0
i 4 30.000  6.000 40 1  1  7 1  1        7 1    1    3   3   0
i 4 32.000  4.000 40 3  2  7 3  2        7 -1   -1   2   2   0
i 4 34.000  2.000 40 21 16 6 21 16       6 -0.5 -0.5 0.5 1   0
i 4 36.000  3.000 25 7  4  6 7  4        6 1    1    0.5 1   0
i 4 36.000  12.00 40 7  6  4 7  6        4 0    0    5   5   0
i 4 38.000  2.500 25 3  2  7 3  2        7 -1   -1   0.5 1   1.25
i 4 39.000  9.000 25 7  4  6 7  4        6 1    1    4   4   0
i 4 40.000  8.000 25 49 48 6 49 48       6 1    1    4   4   0
i 4 40.500  3.000 25 49 36 7 49 36       7 1    1    1   1   0
i 4 42.000  6.000 25 7  6  8 7  6        8 0.5  0.5  3   3   0
i 4 43.500  1.500 25 21 16 7 21 16       7 -1   -1   0.5 0.5 0.75
i 4 48.000  9.000 40 1  1  7 1  1        7 1    1    4   4   0
i 4 48.000  3.000 40 7  6  8 7  6        8 0.5  0.5  1   1   0
i 4 50.000  7.000 40 3  2  7 3  2        7 -1   -1   3   3   0
i 4 52.000  5.000 40 21 16 6 21 16       6 -0.5 -0.5 2   2   0
i 4 54.000  9.000 25 7  6  8 7  6        8 0.5  0.5  4   4   0
i 4 57.000  3.000 10 1  1  7 1  1        7 1    1    0.5 1   0
i 4 59.000  3.000 25 3  2  7 3  2        7 -1   -1   0.5 1   0
i 4 60.000  3.000 25 7  4  6 7  4        6 1    1    0.5 1   0
i 4 60.000  12.00 40 7  6  4 7  6        4 0    0    6   6   0
i 4 62.000  2.500 25 3  2  7 3  2        7 -1   -1   1   1   0
i 4 63.000  9.000 25 7  4  6 7  4        6 -0.5 -0.5 4   4   0
i 4 64.000  8.000 25 49 48 6 49 48       6 -0.5 -0.5 4   4   0
i 4 64.500  3.000 25 49 36 7 49 36       7 -1   -1   0.5 1   0
i 4 66.000  6.000 25 7  6  8 7  6        8 0.5  0.5  3   3   0
i 4 67.500  1.500 25 21 16 7 21 16       7 -1   -1   0.5 1   0
i 4 69.000  3.000 25 9  7  7 9  7        7 -1   -1   0.5 1   0
i 4 72.000  9.000 40 1  1  7 1  1        7 1    1    4   4   0
i 4 72.000  3.000 40 7  6  8 7  6        8 0.5  0.5  0.5 1   0
i 4 74.000  7.000 40 3  2  7 3  2        7 -1   -1   3   3   0
i 4 76.000  5.000 40 21 16 6 21 16       6 -0.5 -0.5 2   2   0
i 4 78.000  9.000 25 7  6  8 7  6        8 0.5  0.5  4   4   0
i 4 81.000  3.000 40 1  1  7 1  1        7 1    1    0.5 1   0
i 4 83.000  3.000 3  3  2  7 3  2        7 -1   -1   0.5 1   0
i 4 84.000  3.000 25 7  4  6 7  4        6 1    0    0.5 1   0
i 4 86.000  2.500 3  3  2  7 3  2        7 -1   -1   0.5 1   0
i 4 87.000  9.000 25 7  4  6 7  4        6 -0.5 -0.5 4   4   0
i 4 88.000  8.000 25 49 48 6 49 48       6 -0.5 -0.5 4   4   0
i 4 88.500  3.000 3  49 36 7 49 36       7 -1   -1   0.5 1   0
i 4 90.000  6.000 25 7  6  8 7  6        8 0.5  0.5  3   3   0
i 4 91.500  1.500 3  21 16 7 21 16       7 -1   -1   0.5 1   0
i 4 93.000  3.000 25 9  7  7 9  7        7 1    1    0.5 1   0
i 4 108.000 42.00 90 49 48 7 1  1.662348 7 0.5  -0.5 18  6   36
i 4 114.000 36.00 90 12 7  7 1  1.42487  7 1    -1   15  6   30
i 4 120.000 30.00 90 9  8  8 1  0.949913 9 -1   1    12  6   24
i 4 126.000 24.00 90 14 9  7 1  1.108232 7 0    0    9   6   18
i 4 132.000 18.00 90 1  1  9 1  0.949913 8 -0.5 0.5  6   6   12

; 1   2         3    4    5    6    7    8    9    10   11   12   13   14   15
; instr    start          dur  loud pitch ratio    oct  end pitch oct  pan  attack bright  decay     peak
i 6 24.000  1.500 50 1  1  8 0 0 0 -0.5 0.07 2
i 6 25.500  1.500 50 7  6  8 0 0 0 -0.5 0.07 2
i 6 27.000  1.500 50 3  2  8 0 0 0 -0.5 0.07 2
i 6 28.500  3.000 50 49 36 8 0 0 0 -0.5 0.07 2
i 6 31.500  3.000 50 21 16 8 0 0 0 -0.5 0.07 2
i 6 34.500  1.500 50 9  7  8 0 0 0 -0.5 0.07 2
i 6 36.000  1.500 50 7  4  7 0 0 0 -0.5 0.07 2
i 6 37.500  1.500 50 7  6  8 0 0 0 -0.5 0.07 2
i 6 39.000  1.500 50 3  2  8 0 0 0 -0.5 0.07 2
i 6 40.500  3.000 50 49 36 8 0 0 0 -0.5 0.07 2
i 6 43.500  4.500 50 21 16 8 0 0 0 -0.5 0.07 2
i 6 48.000  1.500 50 1  1  8 0 0 0 -0.5 0.07 2
i 6 49.500  1.500 50 7  6  8 0 0 0 -0.5 0.07 2
i 6 51.000  1.500 50 3  2  8 0 0 0 -0.5 0.07 2
i 6 52.500  3.000 50 49 36 8 0 0 0 -0.5 0.07 2
i 6 55.500  3.000 50 21 16 8 0 0 0 -0.5 0.07 2
i 6 58.500  1.500 50 9  7  8 0 0 0 -0.5 0.07 2
i 6 60.000  1.500 50 7  4  7 0 0 0 -0.5 0.07 2
i 6 61.500  1.500 50 7  6  8 0 0 0 -0.5 0.07 2
i 6 63.000  1.500 50 3  2  8 0 0 0 -0.5 0.07 2
i 6 64.500  3.000 50 49 36 8 0 0 0 -0.5 0.07 2
i 6 67.500  4.500 50 21 16 8 0 0 0 -0.5 0.07 2
i 6 72.000  1.500 50 1  1  8 0 0 0 -0.5 0.07 2
i 6 73.500  1.500 50 7  6  8 0 0 0 -0.5 0.07 2
i 6 75.000  1.500 50 3  2  8 0 0 0 -0.5 0.07 2
i 6 76.500  3.000 50 49 36 8 0 0 0 -0.5 0.07 2
i 6 79.500  3.000 50 21 16 8 0 0 0 -0.5 0.07 2
i 6 82.500  1.500 50 9  7  8 0 0 0 -0.5 0.07 2
i 6 84.000  1.500 50 7  4  7 0 0 0 -0.5 0.07 2
i 6 85.500  1.500 50 7  6  8 0 0 0 -0.5 0.07 2
i 6 87.000  1.500 50 3  2  8 0 0 0 -0.5 0.07 2
i 6 88.500  3.000 50 49 36 8 0 0 0 -0.5 0.07 2
i 6 91.500  4.500 50 21 16 8 0 0 0 -0.5 0.07 2
i 6 96.000  1.500 50 1  1  8 0 0 0 -0.5 0.07 2
i 6 97.500  1.500 50 7  6  8 0 0 0 -0.5 0.07 2
i 6 99.000  1.500 50 3  2  8 0 0 0 -0.5 0.07 2
i 6 100.500 3.000 50 49 36 8 0 0 0 -0.5 0.07 2
i 6 103.500 3.000 50 21 16 8 0 0 0 -0.5 0.07 2
i 6 106.500 1.500 50 9  7  8 0 0 0 -0.5 0.07 2
i 6 108.000 1.500 50 49 48 8 0 0 0 -0.5 0.07 2
i 6 109.500 1.500 50 7  6  8 0 0 0 -0.5 0.07 2
i 6 111.000 1.500 50 3  2  8 0 0 0 -0.5 0.07 2
i 6 112.500 3.000 50 49 36 8 0 0 0 -0.5 0.07 2
i 6 115.500 3.000 50 21 16 8 0 0 0 -0.5 0.07 2
i 6 118.500 1.500 50 9  7  8 0 0 0 -0.5 0.07 2
i 6 120.000 1.500 50 49 48 8 0 0 0 -0.5 0.07 2
i 6 121.500 1.500 50 9  8  8 0 0 0 -0.5 0.07 2
i 6 123.000 1.500 50 3  2  8 0 0 0 -0.5 0.07 2
i 6 124.500 3.000 50 49 36 8 0 0 0 -0.5 0.07 2
i 6 127.500 3.000 50 21 16 8 0 0 0 -0.5 0.07 2
i 6 130.500 1.500 50 9  7  8 0 0 0 -0.5 0.07 2
i 6 132.000 1.500 50 49 48 8 0 0 0 -0.5 0.07 2
i 6 133.500 1.500 50 9  8  8 0 0 0 -0.5 0.07 2
i 6 135.000 1.500 50 3  2  8 0 0 0 -0.5 0.07 2
i 6 136.500 1.500 50 49 36 8 0 0 0 -0.5 0.07 2
i 6 138.000 1.500 50 9  7  8 0 0 0 -0.5 0.07 2
i 6 139.500 1.500 50 9  8  8 0 0 0 -0.5 0.07 2
i 6 141.000 1.500 50 49 48 8 0 0 0 -0.5 0.07 2
i 6 142.500 1.500 50 1  1  8 0 0 0 -0.5 0.07 2

i 4 24.000  1.500 28 1  1  8 1  1  8 0.5 0.5 0.1 0.9 1.0
i 4 25.500  1.500 28 7  6  8 7  6  8 0.5 0.5 0.1 0.9 1.0
i 4 27.000  1.500 28 3  2  8 3  2  8 0.5 0.5 0.1 0.9 1.0
i 4 28.500  3.000 28 49 36 8 49 36 8 0.5 0.5 0.1 0.9 1.0
i 4 31.500  3.000 28 21 16 8 21 16 8 0.5 0.5 0.1 0.9 1.0
i 4 34.500  1.500 28 9  7  8 9  7  8 0.5 0.5 0.1 0.9 1.0
i 4 36.000  1.500 28 7  4  7 7  4  7 0.5 0.5 0.1 0.9 1.0
i 4 37.500  1.500 28 7  6  8 7  6  8 0.5 0.5 0.1 0.9 1.0
i 4 39.000  1.500 28 3  2  8 3  2  8 0.5 0.5 0.1 0.9 1.0
i 4 40.500  3.000 28 49 36 8 49 36 8 0.5 0.5 0.1 0.9 1.0
i 4 43.500  4.500 28 21 16 8 21 16 8 0.5 0.5 0.1 0.9 1.0
i 4 48.000  1.500 28 1  1  8 1  1  8 0.5 0.5 0.1 0.9 1.0
i 4 49.500  1.500 28 7  6  8 7  6  8 0.5 0.5 0.1 0.9 1.0
i 4 51.000  1.500 28 3  2  8 3  2  8 0.5 0.5 0.1 0.9 1.0
i 4 52.500  3.000 28 49 36 8 49 36 8 0.5 0.5 0.1 0.9 1.0
i 4 55.500  3.000 28 21 16 8 21 16 8 0.5 0.5 0.1 0.9 1.0
i 4 58.500  1.500 28 9  7  8 9  7  8 0.5 0.5 0.1 0.9 1.0
i 4 60.000  1.500 28 7  4  7 7  4  7 0.5 0.5 0.1 0.9 1.0
i 4 61.500  1.500 28 7  6  8 7  6  8 0.5 0.5 0.1 0.9 1.0
i 4 63.000  1.500 28 3  2  8 3  2  8 0.5 0.5 0.1 0.9 1.0
i 4 64.500  3.000 28 49 36 8 49 36 8 0.5 0.5 0.1 0.9 1.0
i 4 67.500  4.500 28 21 16 8 21 16 8 0.5 0.5 0.1 0.9 1.0
i 4 72.000  1.500 28 1  1  8 1  1  8 0.5 0.5 0.1 0.9 1.0
i 4 73.500  1.500 28 7  6  8 7  6  8 0.5 0.5 0.1 0.9 1.0
i 4 75.000  1.500 28 3  2  8 3  2  8 0.5 0.5 0.1 0.9 1.0
i 4 76.500  3.000 28 49 36 8 49 36 8 0.5 0.5 0.1 0.9 1.0
i 4 79.500  3.000 28 21 16 8 21 16 8 0.5 0.5 0.1 0.9 1.0
i 4 82.500  1.500 28 9  7  8 9  7  8 0.5 0.5 0.1 0.9 1.0
i 4 84.000  1.500 28 7  4  7 7  4  7 0.5 0.5 0.1 0.9 1.0
i 4 85.500  1.500 28 7  6  8 7  6  8 0.5 0.5 0.1 0.9 1.0
i 4 87.000  1.500 28 3  2  8 3  2  8 0.5 0.5 0.1 0.9 1.0
i 4 88.500  3.000 28 49 36 8 49 36 8 0.5 0.5 0.1 0.9 1.0
i 4 91.500  4.500 28 21 16 8 21 16 8 0.5 0.5 0.1 0.9 1.0
i 4 96.000  1.500 28 1  1  8 1  1  8 0.5 0.5 0.1 0.9 1.0
i 4 97.500  1.500 28 7  6  8 7  6  8 0.5 0.5 0.1 0.9 1.0
i 4 99.000  1.500 28 3  2  8 3  2  8 0.5 0.5 0.1 0.9 1.0
i 4 100.500 3.000 28 49 36 8 49 36 8 0.5 0.5 0.1 0.9 1.0
i 4 103.500 3.000 28 21 16 8 21 16 8 0.5 0.5 0.1 0.9 1.0
i 4 106.500 1.500 28 9  7  8 9  7  8 0.5 0.5 0.1 0.9 1.0
i 4 108.000 1.500 28 49 48 8 49 48 8 0.5 0.5 0.1 0.9 1.0
i 4 109.500 1.500 28 7  6  8 7  6  8 0.5 0.5 0.1 0.9 1.0
i 4 111.000 1.500 28 3  2  8 3  2  8 0.5 0.5 0.1 0.9 1.0
i 4 112.500 3.000 28 49 36 8 49 36 8 0.5 0.5 0.1 0.9 1.0
i 4 115.500 3.000 28 21 16 8 21 16 8 0.5 0.5 0.1 0.9 1.0
i 4 118.500 1.500 28 9  7  8 9  7  8 0.5 0.5 0.1 0.9 1.0
i 4 120.000 1.500 28 49 48 8 49 48 8 0.5 0.5 0.1 0.9 1.0
i 4 121.500 1.500 28 9  8  8 9  8  8 0.5 0.5 0.1 0.9 1.0
i 4 123.000 1.500 28 3  2  8 3  2  8 0.5 0.5 0.1 0.9 1.0
i 4 124.500 3.000 28 49 36 8 49 36 8 0.5 0.5 0.1 0.9 1.0
i 4 127.500 3.000 28 21 16 8 21 16 8 0.5 0.5 0.1 0.9 1.0
i 4 130.500 1.500 28 9  7  8 9  7  8 0.5 0.5 0.1 0.9 1.0
i 4 132.000 1.500 28 49 48 8 49 48 8 0.5 0.5 0.1 0.9 1.0
i 4 133.500 1.500 28 9  8  8 9  8  8 0.5 0.5 0.1 0.9 1.0
i 4 135.000 1.500 28 3  2  8 3  2  8 0.5 0.5 0.1 0.9 1.0
i 4 136.500 1.500 28 49 36 8 49 36 8 0.5 0.5 0.1 0.9 1.0
i 4 138.000 1.500 28 9  7  8 9  7  8 0.5 0.5 0.1 0.9 1.0
i 4 139.500 1.500 28 9  8  8 9  8  8 0.5 0.5 0.1 0.9 1.0
i 4 141.000 1.500 28 49 48 8 49 48 8 0.5 0.5 0.1 0.9 1.0
i 4 142.500 1.500 28 1  1  8 1  1  8 0.5 0.5 0.1 0.9 1.0

i 7 0.000   0.500 62 21 16 7 0 0 0 1 0.03 5
i 7 0.500   0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 1.000   0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 1.500   0.500 62 21 16 7 0 0 0 1 0.03 5
i 7 2.000   0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 2.500   0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 3.000   0.500 62 21 16 7 0 0 0 1 0.03 5
i 7 3.500   0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 4.000   0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 4.500   0.500 62 21 16 7 0 0 0 1 0.03 5
i 7 5.000   0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 5.500   0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 6.000   0.500 62 21 16 7 0 0 0 1 0.03 5
i 7 6.500   0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 7.000   0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 7.500   0.500 62 21 16 7 0 0 0 1 0.03 5
i 7 8.000   0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 8.500   0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 9.000   0.500 62 21 16 7 0 0 0 1 0.03 5
i 7 9.500   0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 10.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 10.500  0.500 62 21 16 7 0 0 0 1 0.03 5
i 7 11.000  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 11.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 12.000  0.500 62 21 16 7 0 0 0 1 0.03 5
i 7 12.500  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 13.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 13.500  0.500 62 21 16 7 0 0 0 1 0.03 5
i 7 14.000  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 14.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 15.000  0.500 62 21 16 7 0 0 0 1 0.03 5
i 7 15.500  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 16.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 16.500  0.500 62 21 16 7 0 0 0 1 0.03 5
i 7 17.000  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 17.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 18.000  0.500 62 21 16 7 0 0 0 1 0.03 5
i 7 18.500  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 19.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 19.500  0.500 62 21 16 7 0 0 0 1 0.03 5
i 7 20.000  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 20.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 21.000  0.500 62 21 16 7 0 0 0 1 0.03 5
i 7 21.500  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 22.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 22.500  0.500 62 21 16 7 0 0 0 1 0.03 5
i 7 23.000  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 23.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 24.000  0.500 62 21 16 7 0 0 0 1 0.03 5
i 7 24.500  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 25.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 25.500  0.500 62 21 16 7 0 0 0 1 0.03 5
i 7 26.000  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 26.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 27.000  0.500 62 21 16 7 0 0 0 1 0.03 5
i 7 27.500  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 28.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 28.500  0.500 62 21 16 7 0 0 0 1 0.03 5
i 7 29.000  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 29.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 30.000  0.500 62 21 16 7 0 0 0 1 0.03 5
i 7 30.500  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 31.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 31.500  0.500 62 21 16 7 0 0 0 1 0.03 5
i 7 32.000  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 32.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 33.000  0.500 62 21 16 7 0 0 0 1 0.03 5
i 7 33.500  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 34.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 34.500  0.500 62 21 16 7 0 0 0 1 0.03 5
i 7 35.000  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 35.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 36.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 36.500  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 37.000  0.500 62 49 48 7 0 0 0 1 0.03 5
i 7 37.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 38.000  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 38.500  0.500 62 49 48 7 0 0 0 1 0.03 5
i 7 39.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 39.500  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 40.000  0.500 62 49 48 7 0 0 0 1 0.03 5
i 7 40.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 41.000  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 41.500  0.500 62 49 48 7 0 0 0 1 0.03 5
i 7 42.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 42.500  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 43.000  0.500 62 49 48 7 0 0 0 1 0.03 5
i 7 43.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 44.000  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 44.500  0.500 62 49 48 7 0 0 0 1 0.03 5
i 7 45.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 45.500  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 46.000  0.500 62 49 48 7 0 0 0 1 0.03 5
i 7 46.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 47.000  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 47.500  0.500 62 49 48 7 0 0 0 1 0.03 5
i 7 48.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 48.500  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 49.000  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 49.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 50.000  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 50.500  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 51.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 51.500  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 52.000  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 52.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 53.000  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 53.500  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 54.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 54.500  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 55.000  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 55.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 56.000  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 56.500  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 57.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 57.500  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 58.000  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 58.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 59.000  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 59.500  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 60.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 60.500  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 61.000  0.500 62 49 48 7 0 0 0 1 0.03 5
i 7 61.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 62.000  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 62.500  0.500 62 49 48 7 0 0 0 1 0.03 5
i 7 63.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 63.500  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 64.000  0.500 62 49 48 7 0 0 0 1 0.03 5
i 7 64.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 65.000  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 65.500  0.500 62 49 48 7 0 0 0 1 0.03 5
i 7 66.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 66.500  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 67.000  0.500 62 49 48 7 0 0 0 1 0.03 5
i 7 67.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 68.000  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 68.500  0.500 62 49 48 7 0 0 0 1 0.03 5
i 7 69.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 69.500  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 70.000  0.500 62 49 48 7 0 0 0 1 0.03 5
i 7 70.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 71.000  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 71.500  0.500 62 49 48 7 0 0 0 1 0.03 5
i 7 72.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 72.500  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 73.000  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 73.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 74.000  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 74.500  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 75.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 75.500  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 76.000  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 76.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 77.000  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 77.500  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 78.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 78.500  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 79.000  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 79.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 80.000  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 80.500  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 81.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 81.500  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 82.000  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 82.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 83.000  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 83.500  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 84.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 84.500  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 85.000  0.500 62 49 48 7 0 0 0 1 0.03 5
i 7 85.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 86.000  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 86.500  0.500 62 49 48 7 0 0 0 1 0.03 5
i 7 87.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 87.500  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 88.000  0.500 62 49 48 7 0 0 0 1 0.03 5
i 7 88.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 89.000  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 89.500  0.500 62 49 48 7 0 0 0 1 0.03 5
i 7 90.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 90.500  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 91.000  0.500 62 49 48 7 0 0 0 1 0.03 5
i 7 91.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 92.000  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 92.500  0.500 62 49 48 7 0 0 0 1 0.03 5
i 7 93.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 93.500  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 94.000  0.500 62 49 48 7 0 0 0 1 0.03 5
i 7 94.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 95.000  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 95.500  0.500 62 49 48 7 0 0 0 1 0.03 5
i 7 96.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 96.500  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 97.000  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 97.500  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 98.000  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 98.500  0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 99.000  0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 99.500  0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 100.000 0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 100.500 0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 101.000 0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 101.500 0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 102.000 0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 102.500 0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 103.000 0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 103.500 0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 104.000 0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 104.500 0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 105.000 0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 105.500 0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 106.000 0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 106.500 0.500 62 7  6  7 0 0 0 1 0.03 5
i 7 107.000 0.500 62 7  4  6 0 0 0 1 0.03 5
i 7 107.500 0.500 62 1  1  7 0 0 0 1 0.03 5
i 7 108.000 0.500 64 7  6  7 0 0 0 1 0.03 5
i 7 108.500 0.500 64 7  4  6 0 0 0 1 0.03 5
i 7 109.000 0.500 64 49 48 7 0 0 0 1 0.03 5
i 7 109.500 0.500 64 7  6  7 0 0 0 1 0.03 5
i 7 110.000 0.500 66 7  4  6 0 0 0 1 0.03 5
i 7 110.500 0.500 66 49 48 7 0 0 0 1 0.03 5
i 7 111.000 0.500 66 7  6  7 0 0 0 1 0.03 5
i 7 111.500 0.500 66 7  4  6 0 0 0 1 0.03 5
i 7 112.000 0.500 68 49 48 7 0 0 0 1 0.03 5
i 7 112.500 0.500 68 7  6  7 0 0 0 1 0.03 5
i 7 113.000 0.500 68 7  4  6 0 0 0 1 0.03 5
i 7 113.500 0.500 68 49 48 7 0 0 0 1 0.03 5
i 7 114.000 0.500 70 7  6  7 0 0 0 1 0.03 5
i 7 114.500 0.500 70 12 7  7 0 0 0 1 0.03 5
i 7 115.000 0.500 70 49 48 7 0 0 0 1 0.03 5
i 7 115.500 0.500 70 7  6  7 0 0 0 1 0.03 5
i 7 116.000 0.500 72 12 7  7 0 0 0 1 0.03 5
i 7 116.500 0.500 72 49 48 7 0 0 0 1 0.03 5
i 7 117.000 0.500 72 7  6  7 0 0 0 1 0.03 5
i 7 117.500 0.500 72 12 7  7 0 0 0 1 0.03 5
i 7 118.000 0.500 74 49 48 7 0 0 0 1 0.03 5
i 7 118.500 0.500 74 7  6  7 0 0 0 1 0.03 5
i 7 119.000 0.500 74 12 7  7 0 0 0 1 0.03 5
i 7 119.500 0.500 74 49 48 7 0 0 0 1 0.03 5
i 7 120.000 0.500 76 9  8  8 0 0 0 1 0.03 5
i 7 120.000 0.750 76 3  2  7 0 0 0 1 0.03 5
i 7 120.500 0.500 76 12 7  7 0 0 0 1 0.03 5
i 7 120.750 0.750 76 9  8  7 0 0 0 1 0.03 5
i 7 121.000 0.500 76 49 48 7 0 0 0 1 0.03 5
i 7 121.500 0.500 76 9  8  8 0 0 0 1 0.03 5
i 7 121.500 0.750 76 3  2  7 0 0 0 1 0.03 5
i 7 122.000 0.500 78 12 7  7 0 0 0 1 0.03 5
i 7 122.250 0.750 78 9  8  7 0 0 0 1 0.03 5
i 7 122.500 0.500 78 49 48 7 0 0 0 1 0.03 5
i 7 123.000 0.500 78 9  8  8 0 0 0 1 0.03 5
i 7 123.000 0.750 78 3  2  7 0 0 0 1 0.03 5
i 7 123.500 0.500 78 12 7  7 0 0 0 1 0.03 5
i 7 123.750 0.750 78 9  8  7 0 0 0 1 0.03 5
i 7 124.000 0.500 80 49 48 7 0 0 0 1 0.03 5
i 7 124.500 0.500 80 9  8  8 0 0 0 1 0.03 5
i 7 124.500 0.750 80 3  2  7 0 0 0 1 0.03 5
i 7 125.000 0.500 80 12 7  7 0 0 0 1 0.03 5
i 7 125.250 0.750 80 9  8  7 0 0 0 1 0.03 5
i 7 125.500 0.500 80 49 48 7 0 0 0 1 0.03 5
i 7 126.000 0.500 82 9  8  8 0 0 0 1 0.03 5
i 7 126.000 0.750 82 14 9  7 0 0 0 1 0.03 5
i 7 126.500 0.500 82 12 7  7 0 0 0 1 0.03 5
i 7 126.750 0.750 82 9  8  7 0 0 0 1 0.03 5
i 7 127.000 0.500 82 49 48 7 0 0 0 1 0.03 5
i 7 127.500 0.500 82 9  8  8 0 0 0 1 0.03 5
i 7 128.000 0.500 84 12 7  7 0 0 0 1 0.03 5
i 7 128.500 0.500 84 49 48 7 0 0 0 1 0.03 5
i 7 129.000 0.500 84 9  8  8 0 0 0 1 0.03 5
i 7 129.000 0.750 84 14 9  7 0 0 0 1 0.03 5
i 7 129.500 0.500 84 12 7  7 0 0 0 1 0.03 5
i 7 129.750 0.750 84 9  8  7 0 0 0 1 0.03 5
i 7 130.000 0.500 86 49 48 7 0 0 0 1 0.03 5
i 7 130.500 0.500 86 9  8  8 0 0 0 1 0.03 5
i 7 130.500 0.750 86 14 9  7 0 0 0 1 0.03 5
i 7 131.000 0.500 86 12 7  7 0 0 0 1 0.03 5
i 7 131.250 0.750 86 9  8  7 0 0 0 1 0.03 5
i 7 131.500 0.500 86 49 48 7 0 0 0 1 0.03 5
i 7 132.000 0.500 88 9  8  8 0 0 0 1 0.03 5
i 7 132.000 0.750 88 14 9  7 0 0 0 1 0.03 5
i 7 132.500 0.500 88 12 7  7 0 0 0 1 0.03 5
i 7 132.750 0.750 88 9  8  7 0 0 0 1 0.03 5
i 7 133.000 0.500 88 1  1  9 0 0 0 1 0.03 5
i 7 133.500 0.500 88 9  8  8 0 0 0 1 0.03 5
i 7 133.500 0.750 88 14 9  7 0 0 0 1 0.03 5
i 7 134.000 0.500 90 12 7  7 0 0 0 1 0.03 5
i 7 134.250 0.750 90 9  8  7 0 0 0 1 0.03 5
i 7 134.500 0.500 90 1  1  9 0 0 0 1 0.03 5
i 7 135.000 0.500 90 9  8  8 0 0 0 1 0.03 5
i 7 135.000 0.750 90 14 9  7 0 0 0 1 0.03 5
i 7 135.500 0.500 90 12 7  7 0 0 0 1 0.03 5
i 7 135.750 0.750 90 9  8  7 0 0 0 1 0.03 5
i 7 136.000 0.500 92 1  1  9 0 0 0 1 0.03 5
i 7 136.500 0.500 92 9  8  8 0 0 0 1 0.03 5
i 7 136.500 0.750 92 14 9  7 0 0 0 1 0.03 5
i 7 137.000 0.500 92 12 7  7 0 0 0 1 0.03 5
i 7 137.250 0.750 92 9  8  7 0 0 0 1 0.03 5
i 7 137.500 0.500 92 1  1  9 0 0 0 1 0.03 5
i 7 138.000 0.500 94 9  8  8 0 0 0 1 0.03 5
i 7 138.000 0.750 94 14 9  8 0 0 0 1 0.03 5
i 7 138.500 0.500 94 12 7  7 0 0 0 1 0.03 5
i 7 138.750 0.750 94 9  8  7 0 0 0 1 0.03 5
i 7 139.000 0.500 94 1  1  9 0 0 0 1 0.03 5
i 7 139.500 0.500 94 9  8  8 0 0 0 1 0.03 5
i 7 139.500 0.750 94 14 9  8 0 0 0 1 0.03 5
i 7 140.000 0.500 96 12 7  7 0 0 0 1 0.03 5
i 7 140.250 0.750 96 9  8  7 0 0 0 1 0.03 5
i 7 140.500 0.500 96 1  1  9 0 0 0 1 0.03 5
i 7 141.000 0.500 96 9  8  8 0 0 0 1 0.03 5
i 7 141.000 0.750 96 14 9  8 0 0 0 1 0.03 5
i 7 141.500 0.500 96 12 7  7 0 0 0 1 0.03 5
i 7 141.750 0.750 96 9  8  7 0 0 0 1 0.03 5
i 7 142.000 0.500 98 1  1  9 0 0 0 1 0.03 5
i 7 142.500 0.500 98 9  8  8 0 0 0 1 0.03 5
i 7 142.500 0.750 98 14 9  8 0 0 0 1 0.03 5
i 7 143.000 0.500 98 12 7  7 0 0 0 1 0.03 5
i 7 143.250 0.750 98 9  8  7 0 0 0 1 0.03 5
i 7 143.500 0.500 98 1  1  9 0 0 0 1 0.03 5

i 8 0.000   0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 0.500   0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 1.000   0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 1.500   0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 2.000   0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 2.500   0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 3.000   0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 3.500   0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 4.000   0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 4.500   0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 5.000   0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 5.500   0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 6.000   0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 6.500   0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 7.000   0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 7.500   0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 8.000   0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 8.500   0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 9.000   0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 9.500   0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 10.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 10.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 11.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 11.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 12.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 12.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 13.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 13.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 14.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 14.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 15.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 15.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 16.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 16.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 17.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 17.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 18.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 18.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 19.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 19.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 20.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 20.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 21.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 21.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 22.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 22.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 23.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 23.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 24.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 24.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 25.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 25.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 26.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 26.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 27.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 27.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 28.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 28.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 29.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 29.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 30.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 30.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 31.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 31.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 32.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 32.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 33.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 33.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 34.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 34.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 35.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 35.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 36.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 36.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 37.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 37.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 38.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 38.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 39.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 39.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 40.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 40.500  0.500 62 49 36 6 0 0 0 -0.8 0.02 2
i 8 41.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 41.500  0.500 62 49 36 6 0 0 0 -0.8 0.02 2
i 8 42.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 42.500  0.500 62 49 36 6 0 0 0 -0.8 0.02 2
i 8 43.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 43.500  0.500 62 21 16 6 0 0 0 -0.8 0.02 2
i 8 44.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 44.500  0.500 62 21 16 6 0 0 0 -0.8 0.02 2
i 8 45.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 45.500  0.500 62 21 16 6 0 0 0 -0.8 0.02 2
i 8 46.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 46.500  0.500 62 21 16 6 0 0 0 -0.8 0.02 2
i 8 47.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 47.500  0.500 62 21 16 6 0 0 0 -0.8 0.02 2
i 8 48.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 48.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 49.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 49.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 50.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 50.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 51.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 51.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 52.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 52.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 53.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 53.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 54.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 54.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 55.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 55.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 56.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 56.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 57.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 57.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 58.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 58.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 59.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 59.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 60.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 60.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 61.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 61.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 62.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 62.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 63.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 63.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 64.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 64.500  0.500 62 49 36 6 0 0 0 -0.8 0.02 2
i 8 65.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 65.500  0.500 62 49 36 6 0 0 0 -0.8 0.02 2
i 8 66.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 66.500  0.500 62 49 36 6 0 0 0 -0.8 0.02 2
i 8 67.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 67.500  0.500 62 21 16 6 0 0 0 -0.8 0.02 2
i 8 68.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 68.500  0.500 62 21 16 6 0 0 0 -0.8 0.02 2
i 8 69.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 69.500  0.500 62 21 16 6 0 0 0 -0.8 0.02 2
i 8 70.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 70.500  0.500 62 21 16 6 0 0 0 -0.8 0.02 2
i 8 71.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 71.500  0.500 62 21 16 6 0 0 0 -0.8 0.02 2
i 8 72.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 72.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 73.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 73.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 74.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 74.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 75.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 75.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 76.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 76.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 77.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 77.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 78.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 78.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 79.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 79.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 80.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 80.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 81.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 81.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 82.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 82.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 83.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 83.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 84.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 84.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 85.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 85.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 86.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 86.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 87.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 87.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 88.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 88.500  0.500 62 49 36 6 0 0 0 -0.8 0.02 2
i 8 89.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 89.500  0.500 62 49 36 6 0 0 0 -0.8 0.02 2
i 8 90.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 90.500  0.500 62 49 36 6 0 0 0 -0.8 0.02 2
i 8 91.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 91.500  0.500 62 21 16 6 0 0 0 -0.8 0.02 2
i 8 92.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 92.500  0.500 62 21 16 6 0 0 0 -0.8 0.02 2
i 8 93.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 93.500  0.500 62 21 16 6 0 0 0 -0.8 0.02 2
i 8 94.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 94.500  0.500 62 21 16 6 0 0 0 -0.8 0.02 2
i 8 95.000  0.500 62 7  6  6 0 0 0 -0.8 0.02 2
i 8 95.500  0.500 62 21 16 6 0 0 0 -0.8 0.02 2
i 8 96.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 96.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 97.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 97.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 98.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 98.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 99.000  0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 99.500  0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 100.000 0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 100.500 0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 101.000 0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 101.500 0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 102.000 0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 102.500 0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 103.000 0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 103.500 0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 104.000 0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 104.500 0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 105.000 0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 105.500 0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 106.000 0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 106.500 0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 107.000 0.500 62 1  1  6 0 0 0 -0.8 0.02 2
i 8 107.500 0.500 62 3  2  6 0 0 0 -0.8 0.02 2
i 8 108.000 0.500 64 49 48 6 0 0 0 -0.8 0.02 2
i 8 108.500 0.500 64 3  2  6 0 0 0 -0.8 0.02 2
i 8 109.000 0.500 64 49 48 6 0 0 0 -0.8 0.02 2
i 8 109.500 0.500 64 3  2  6 0 0 0 -0.8 0.02 2
i 8 110.000 0.500 66 49 48 6 0 0 0 -0.8 0.02 2
i 8 110.500 0.500 66 3  2  6 0 0 0 -0.8 0.02 2
i 8 111.000 0.500 66 49 48 6 0 0 0 -0.8 0.02 2
i 8 111.500 0.500 66 3  2  6 0 0 0 -0.8 0.02 2
i 8 112.000 0.500 68 49 48 6 0 0 0 -0.8 0.02 2
i 8 112.500 0.500 68 3  2  6 0 0 0 -0.8 0.02 2
i 8 113.000 0.500 68 49 48 6 0 0 0 -0.8 0.02 2
i 8 113.500 0.500 68 3  2  6 0 0 0 -0.8 0.02 2
i 8 114.000 0.500 70 49 48 6 0 0 0 -0.8 0.02 2
i 8 114.500 0.500 70 3  2  6 0 0 0 -0.8 0.02 2
i 8 115.000 0.500 70 49 48 6 0 0 0 -0.8 0.02 2
i 8 115.500 0.500 70 3  2  6 0 0 0 -0.8 0.02 2
i 8 116.000 0.500 72 49 48 6 0 0 0 -0.8 0.02 2
i 8 116.500 0.500 72 3  2  6 0 0 0 -0.8 0.02 2
i 8 117.000 0.500 72 49 48 6 0 0 0 -0.8 0.02 2
i 8 117.500 0.500 72 3  2  6 0 0 0 -0.8 0.02 2
i 8 118.000 0.500 74 49 48 6 0 0 0 -0.8 0.02 2
i 8 118.500 0.500 74 3  2  6 0 0 0 -0.8 0.02 2
i 8 119.000 0.500 74 49 48 6 0 0 0 -0.8 0.02 2
i 8 119.500 0.500 74 3  2  6 0 0 0 -0.8 0.02 2
i 8 120.000 0.500 76 49 48 6 0 0 0 -0.8 0.02 2
i 8 120.500 0.500 76 3  2  6 0 0 0 -0.8 0.02 2
i 8 121.000 0.500 76 49 48 6 0 0 0 -0.8 0.02 2
i 8 121.500 0.500 76 3  2  6 0 0 0 -0.8 0.02 2
i 8 122.000 0.500 78 49 48 6 0 0 0 -0.8 0.02 2
i 8 122.500 0.500 78 3  2  6 0 0 0 -0.8 0.02 2
i 8 123.000 0.500 78 49 48 6 0 0 0 -0.8 0.02 2
i 8 123.500 0.500 78 3  2  6 0 0 0 -0.8 0.02 2
i 8 124.000 0.500 80 49 48 6 0 0 0 -0.8 0.02 2
i 8 124.500 0.500 80 3  2  6 0 0 0 -0.8 0.02 2
i 8 125.000 0.500 80 49 48 6 0 0 0 -0.8 0.02 2
i 8 125.500 0.500 80 3  2  6 0 0 0 -0.8 0.02 2
i 8 126.000 0.500 82 49 48 6 0 0 0 -0.8 0.02 2
i 8 126.500 0.500 82 14 9  6 0 0 0 -0.8 0.02 2
i 8 127.000 0.500 82 49 48 6 0 0 0 -0.8 0.02 2
i 8 127.500 0.500 82 14 9  6 0 0 0 -0.8 0.02 2
i 8 128.000 0.500 84 49 48 6 0 0 0 -0.8 0.02 2
i 8 128.500 0.500 84 14 9  6 0 0 0 -0.8 0.02 2
i 8 129.000 0.500 84 49 48 6 0 0 0 -0.8 0.02 2
i 8 129.500 0.500 84 14 9  6 0 0 0 -0.8 0.02 2
i 8 130.000 0.500 86 49 48 6 0 0 0 -0.8 0.02 2
i 8 130.500 0.500 86 14 9  6 0 0 0 -0.8 0.02 2
i 8 131.000 0.500 86 49 48 6 0 0 0 -0.8 0.02 2
i 8 131.500 0.500 86 14 9  6 0 0 0 -0.8 0.02 2
i 8 132.000 0.500 88 49 48 6 0 0 0 -0.8 0.02 2
i 8 132.500 0.500 88 14 9  6 0 0 0 -0.8 0.02 2
i 8 133.000 0.500 88 49 48 6 0 0 0 -0.8 0.02 2
i 8 133.500 0.500 88 14 9  6 0 0 0 -0.8 0.02 2
i 8 134.000 0.500 90 49 48 6 0 0 0 -0.8 0.02 2
i 8 134.500 0.500 90 14 9  6 0 0 0 -0.8 0.02 2
i 8 135.000 0.500 90 49 48 6 0 0 0 -0.8 0.02 2
i 8 135.500 0.500 90 14 9  6 0 0 0 -0.8 0.02 2
i 8 136.000 0.500 92 49 48 6 0 0 0 -0.8 0.02 2
i 8 136.500 0.500 92 14 9  6 0 0 0 -0.8 0.02 2
i 8 137.000 0.500 92 49 48 6 0 0 0 -0.8 0.02 2
i 8 137.500 0.500 92 14 9  6 0 0 0 -0.8 0.02 2
i 8 138.000 0.500 94 49 48 6 0 0 0 -0.8 0.02 2
i 8 138.500 0.500 94 14 9  6 0 0 0 -0.8 0.02 2
i 8 139.000 0.500 94 49 48 6 0 0 0 -0.8 0.02 2
i 8 139.500 0.500 94 14 9  6 0 0 0 -0.8 0.02 2
i 8 140.000 0.500 96 49 48 6 0 0 0 -0.8 0.02 2
i 8 140.500 0.500 96 14 9  6 0 0 0 -0.8 0.02 2
i 8 141.000 0.500 96 49 48 6 0 0 0 -0.8 0.02 2
i 8 141.500 0.500 96 14 9  6 0 0 0 -0.8 0.02 2
i 8 142.000 0.500 98 49 48 6 0 0 0 -0.8 0.02 2
i 8 142.500 0.500 98 14 9  6 0 0 0 -0.8 0.02 2
i 8 143.000 0.500 98 49 48 6 0 0 0 -0.8 0.02 2
i 8 143.500 0.500 98 14 9  6 0 0 0 -0.8 0.02 2

i 9 0.000   12.00 78 1  1  4 0 0 0 0 0 5
i 9 12.000  12.00 78 1  1  3 0 0 0 0 0 5
i 9 24.000  12.00 78 1  1  5 0 0 0 0 0 5
i 9 36.000  12.00 78 7  6  4 0 0 0 0 0 5
i 9 48.000  12.00 78 1  1  5 0 0 0 0 0 5
i 9 60.000  12.00 62 7  6  4 0 0 0 0 0 5
i 9 72.000  3.000 78 1  1  5 0 0 0 0 0 5
i 9 75.000  1.500 78 3  2  4 0 0 0 0 0 5
i 9 76.500  3.000 78 7  4  4 0 0 0 0 0 5
i 9 79.500  1.500 78 3  2  4 0 0 0 0 0 5
i 9 81.000  3.000 78 21 16 4 0 0 0 0 0 5
i 9 84.000  12.00 78 7  6  4 0 0 0 0 0 5
i 9 96.000  3.000 78 1  1  5 0 0 0 0 0 5
i 9 99.000  1.500 78 3  2  4 0 0 0 0 0 5
i 9 100.500 3.000 78 7  4  4 0 0 0 0 0 5
i 9 103.500 1.500 78 3  2  4 0 0 0 0 0 5
i 9 105.000 3.000 78 21 16 4 0 0 0 0 0 5
i 9 108.000 3.000 79 49 48 5 0 0 0 0 0 5
i 9 111.000 1.500 80 3  2  4 0 0 0 0 0 5
i 9 112.500 3.000 81 7  4  4 0 0 0 0 0 5
i 9 115.500 1.500 82 3  2  4 0 0 0 0 0 5
i 9 117.000 3.000 83 21 16 4 0 0 0 0 0 5
i 9 120.000 3.000 84 49 48 5 0 0 0 0 0 5
i 9 123.000 1.500 85 3  2  4 0 0 0 0 0 5
i 9 124.500 3.000 86 12 7  4 0 0 0 0 0 5
i 9 127.500 1.500 87 3  2  4 0 0 0 0 0 5
i 9 129.000 3.000 88 21 16 4 0 0 0 0 0 5
i 9 132.000 3.000 89 49 48 5 0 0 0 0 0 5
i 9 135.000 1.500 90 3  2  4 0 0 0 0 0 5
i 9 136.500 3.000 91 12 7  4 0 0 0 0 0 5
i 9 139.500 1.500 92 7  4  3 0 0 0 0 0 5
i 9 141.000 3.000 93 1  1  4 0 0 0 0 0 5

; SECTION 4 -- MEASURE 168
i 1 144 0 16.041667  ; PITCH REF = C 1ST OCTAVE (A=440)

; 1   146       3    4    5    6    7    8    9    10   11   12   13   14   15
; instr    start          dur  loud pitch ratio    oct  end pitch oct  pan  endpan bright  end q     peak

i 3 144   12.00 62 3  2  6 0 0 0 1    0 2
i 3 144   6.000 68 1  1  6 0 0 0 1    0 2
i 3 156   0.500 68 7  6  5 0 0 0 -1   0 2
i 3 157.5 0.500 68 21 16 5 0 0 0 1    0 2
i 3 158.5 0.500 68 7  6  5 0 0 0 -1   0 2
i 3 160   0.500 68 21 16 5 0 0 0 1    0 2
i 3 161   0.500 68 7  6  5 0 0 0 -1   0 2
i 3 168   0.500 68 7  6  5 0 0 0 -1   0 2
i 3 169.5 0.500 68 21 16 5 0 0 0 1    0 2
i 3 170.5 0.500 68 7  6  5 0 0 0 -1   0 2
i 3 172   0.500 68 21 16 5 0 0 0 1    0 2
i 3 173   0.500 68 7  6  5 0 0 0 -1   0 2
i 3 174   0.500 68 7  6  5 0 0 0 -1   0 2
i 3 175.5 0.500 68 21 16 5 0 0 0 1    0 2
i 3 176.5 0.500 68 7  6  5 0 0 0 0.3  0 2
i 3 177.5 0.500 68 1  1  5 0 0 0 -0.3 0 2
i 3 178.5 0.500 68 7  6  5 0 0 0 -1   0 2
i 3 180   0.500 68 21 16 5 0 0 0 1    0 2
i 3 181   0.500 68 7  6  5 0 0 0 -1   0 2
i 3 182.5 0.500 68 21 16 5 0 0 0 1    0 2
i 3 183.5 0.500 68 7  6  5 0 0 0 -1   0 2
i 3 184.5 1.500 68 3  2  5 0 0 0 1    0 2
i 3 186   1.000 68 11 8  5 0 0 0 0.3  0 2
i 3 187   1.000 68 21 16 5 0 0 0 -0.3 0 2
i 3 188   0.500 68 7  6  5 0 0 0 -1   0 2
i 3 189.5 0.500 68 21 16 5 0 0 0 1    0 2
i 3 190.5 0.500 68 7  6  5 0 0 0 -1   0 2
i 3 192   0.500 68 21 16 5 0 0 0 1    0 2
i 3 193   0.500 68 7  6  5 0 0 0 -1   0 2
i 3 194   0.500 68 7  6  5 0 0 0 -1   0 2
i 3 195.5 0.500 68 21 16 5 0 0 0 1    0 2
i 3 196.5 0.500 68 7  6  5 0 0 0 0.3  0 2
i 3 197.5 0.500 68 1  1  5 0 0 0 -0.3 0 2
i 3 198.5 0.500 68 7  6  5 0 0 0 -1   0 2
i 3 200   0.500 68 21 16 5 0 0 0 1    0 2
i 3 201   0.500 68 7  6  5 0 0 0 -1   0 2
i 3 202.5 0.500 68 21 16 5 0 0 0 1    0 2
i 3 203.5 0.500 68 7  6  5 0 0 0 -1   0 2
i 3 204.5 0.500 68 7  6  5 0 0 0 -1   0 2
i 3 206   0.500 68 21 16 5 0 0 0 1    0 2
i 3 207   0.500 68 7  6  5 0 0 0 -1   0 2
i 3 208.5 0.500 68 21 16 5 0 0 0 1    0 2
i 3 209.5 0.500 68 7  6  5 0 0 0 -1   0 2
i 3 211   0.500 68 21 16 5 0 0 0 1    0 2
i 3 212   0.500 68 7  6  5 0 0 0 -1   0 2
i 3 213   1.500 68 3  2  5 0 0 0 1    0 2
i 3 214.5 1.000 68 11 8  5 0 0 0 0.3  0 2
i 3 215.5 1.000 68 21 16 5 0 0 0 -0.3 0 2
i 3 216.5 1.500 68 3  2  5 0 0 0 1    0 2
i 3 218   1.000 68 11 8  5 0 0 0 0.3  0 2
i 3 219   1.000 68 21 16 5 0 0 0 -0.3 0 2
i 3 220   1.500 68 3  2  5 0 0 0 1    0 2
i 3 221.5 1.500 68 11 8  5 0 0 0 0.3  0 2
i 3 223   1.000 68 21 16 5 0 0 0 -0.3 0 2

i 4 144 12.00 64 7 6 6 7 6 6 1 0 1  11 0
i 4 144 12.00 64 3 2 6 3 2 6 1 0 1  11 0
i 4 144 12.00 64 7 4 6 7 4 6 1 0 1  11 0
i 4 144 12.00 64 1 1 8 1 1 8 1 0 1  11 0
i 4 144 22.00 84 1 1 4 1 1 4 0 0 10 11 10

i 8 144   0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 144.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 145   0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 145.5 0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 146   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 146.5 0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 147   0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 147.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 148   0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 148.5 0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 149   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 149.5 0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 150   0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 150.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 151   0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 151.5 0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 152   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 152.5 0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 153   0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 153.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 154   0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 154.5 0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 155   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 155.5 0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 156   0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 156.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 157   0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 157.5 0.300 60 21 16 5 0 0 -1 0 0.02 3
i 8 158   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 158.5 0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 159   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 159.5 0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 160   0.300 60 21 16 5 0 0 -1 0 0.02 3
i 8 160.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 161   0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 161.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 162   0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 162.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 163   0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 163.5 0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 164   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 164.5 0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 165   0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 165.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 166   0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 166.5 0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 167   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 167.5 0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 168   0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 168.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 169   0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 169.5 0.300 60 21 16 5 0 0 -1 0 0.02 3
i 8 170   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 170.5 0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 171   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 171.5 0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 172   0.300 60 21 16 5 0 0 -1 0 0.02 3
i 8 172.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 173   0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 173.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 174   0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 174.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 175   0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 175.5 0.300 60 21 16 5 0 0 -1 0 0.02 3
i 8 176   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 176.5 0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 177   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 177.5 0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 178   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 178.5 0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 179   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 179.5 0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 180   0.300 60 21 16 5 0 0 -1 0 0.02 3
i 8 180.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 181   0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 181.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 182   0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 182.5 0.300 60 21 16 5 0 0 -1 0 0.02 3
i 8 183   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 183.5 0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 184   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 184.5 0.300 60 3  2  5 0 0 -1 0 0.02 3
i 8 185   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 185.5 0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 186   0.300 60 11 8  5 0 0 -1 0 0.02 3
i 8 186.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 187   0.300 60 21 16 5 0 0 -1 0 0.02 3
i 8 187.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 188   0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 188.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 189   0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 189.5 0.300 60 21 16 5 0 0 -1 0 0.02 3
i 8 190   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 190.5 0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 191   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 191.5 0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 192   0.300 60 21 16 5 0 0 -1 0 0.02 3
i 8 192.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 193   0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 193.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 194   0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 194.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 195   0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 195.5 0.300 60 21 16 5 0 0 -1 0 0.02 3
i 8 196   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 196.5 0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 197   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 197.5 0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 198   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 198.5 0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 199   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 199.5 0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 200   0.300 60 21 16 5 0 0 -1 0 0.02 3
i 8 200.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 201   0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 201.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 202   0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 202.5 0.300 60 21 16 5 0 0 -1 0 0.02 3
i 8 203   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 203.5 0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 204   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 204.5 0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 205   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 205.5 0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 206   0.300 60 21 16 5 0 0 -1 0 0.02 3
i 8 206.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 207   0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 207.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 208   0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 208.5 0.300 60 21 16 5 0 0 -1 0 0.02 3
i 8 209   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 209.5 0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 210   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 210.5 0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 211   0.300 60 21 16 5 0 0 -1 0 0.02 3
i 8 211.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 212   0.300 60 7  6  5 0 0 -1 0 0.02 3
i 8 212.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 213   0.300 60 3  2  5 0 0 -1 0 0.02 3
i 8 213.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 214   0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 214.5 0.300 60 11 8  5 0 0 -1 0 0.02 3
i 8 215   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 215.5 0.300 60 21 16 5 0 0 -1 0 0.02 3
i 8 216   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 216.5 0.300 60 3  2  5 0 0 -1 0 0.02 3
i 8 217   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 217.5 0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 218   0.300 60 11 8  5 0 0 -1 0 0.02 3
i 8 218.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 219   0.300 60 21 16 5 0 0 -1 0 0.02 3
i 8 219.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 220   0.300 60 3  2  5 0 0 -1 0 0.02 3
i 8 220.5 0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 221   0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 221.5 0.300 60 11 8  5 0 0 -1 0 0.02 3
i 8 222   0.300 60 7  4  4 0 0 -1 0 0.02 3
i 8 222.5 0.300 60 1  1  5 0 0 -1 0 0.02 3
i 8 223   0.300 60 21 16 5 0 0 -1 0 0.02 3
i 8 223.5 0.300 60 7  4  4 0 0 -1 0 0.02 3

i 9 144   0.500 90 7 4 2 0 0 0 1 0.02 1
i 9 144.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 145   0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 145.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 146   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 146.5 0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 147   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 147.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 148   0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 148.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 149   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 149.5 0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 150   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 150.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 151   0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 151.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 152   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 152.5 0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 153   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 153.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 154   0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 154.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 155   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 155.5 0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 156   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 156.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 157   0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 157.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 158   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 158.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 159   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 159.5 0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 160   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 160.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 161   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 161.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 162   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 162.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 163   0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 163.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 164   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 164.5 0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 165   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 165.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 166   0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 166.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 167   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 167.5 0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 168   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 168.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 169   0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 169.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 170   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 170.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 171   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 171.5 0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 172   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 172.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 173   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 173.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 174   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 174.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 175   0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 175.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 176   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 176.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 177   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 177.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 178   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 178.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 179   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 179.5 0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 180   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 180.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 181   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 181.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 182   0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 182.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 183   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 183.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 184   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 184.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 185   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 185.5 0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 186   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 186.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 187   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 187.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 188   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 188.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 189   0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 189.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 190   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 190.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 191   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 191.5 0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 192   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 192.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 193   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 193.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 194   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 194.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 195   0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 195.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 196   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 196.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 197   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 197.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 198   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 198.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 199   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 199.5 0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 200   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 200.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 201   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 201.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 202   0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 202.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 203   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 203.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 204   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 204.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 205   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 205.5 0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 206   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 206.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 207   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 207.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 208   0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 208.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 209   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 209.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 210   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 210.5 0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 211   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 211.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 212   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 212.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 213   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 213.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 214   0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 214.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 215   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 215.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 216   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 216.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 217   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 217.5 0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 218   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 218.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 219   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 219.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 220   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 220.5 0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 221   0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 221.5 0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 222   0.500 90 1 1 4 0 0 0 1 0.02 1
i 9 222.5 0.500 90 7 6 4 0 0 0 1 0.02 1
i 9 223   0.500 90 7 4 3 0 0 0 1 0.02 1
i 9 223.5 0.500 90 1 1 4 0 0 0 1 0.02 1

i 5 184.5 7.000 100 3 2 7 7 6 7 1  -1 2 0.5 3.500
i 5 220   7.500 100 3 2 7 7 6 7 -1 1  2 0.5 3.500

i 8 144    0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 144.75 0.500 50 7 6 5 0 0 0 0 0.01 3
i 8 145.5  0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 146.25 0.500 50 7 6 5 0 0 0 0 0.01 3
i 8 147    0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 147.75 0.500 50 7 6 5 0 0 0 0 0.01 3
i 8 148.5  0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 149.25 0.500 50 7 6 5 0 0 0 0 0.01 3
i 8 150    0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 150.75 0.500 45 7 6 5 0 0 0 0 0.01 3
i 8 151.5  0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 152.25 0.500 50 7 6 5 0 0 0 0 0.01 3
i 8 153    0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 153.75 0.500 50 7 6 5 0 0 0 0 0.01 3
i 8 154.5  0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 155.25 0.500 50 7 6 5 0 0 0 0 0.01 3
i 8 156    0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 156.75 0.500 50 7 6 5 0 0 0 0 0.01 3
i 8 157.5  0.750 50 1 1 5 0 0 0 0 0.01 3
i 8 158.5  0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 159.25 0.500 50 7 6 5 0 0 0 0 0.01 3
i 8 160    0.750 50 1 1 5 0 0 0 0 0.01 3
i 8 161    0.750 50 7 4 4 0 0 0 0 0.01 3
i 8 162    0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 162.75 0.500 50 7 6 5 0 0 0 0 0.01 3
i 8 163.5  0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 164.25 0.500 50 7 6 5 0 0 0 0 0.01 3
i 8 165    0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 165.75 0.500 50 7 6 5 0 0 0 0 0.01 3
i 8 166.5  0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 167.25 0.500 50 7 6 5 0 0 0 0 0.01 3
i 8 168    0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 168.75 0.500 50 7 6 5 0 0 0 0 0.01 3
i 8 169.5  0.750 50 1 1 5 0 0 0 0 0.01 3
i 8 170.5  0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 171.25 0.500 50 7 6 5 0 0 0 0 0.01 3
i 8 172    0.750 50 1 1 5 0 0 0 0 0.01 3
i 8 173    0.750 50 7 4 4 0 0 0 0 0.01 3
i 8 174    0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 174.75 0.500 50 7 6 5 0 0 0 0 0.01 3
i 8 175.5  0.750 50 1 1 5 0 0 0 0 0.01 3
i 8 178.5  0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 179.25 0.500 50 7 6 5 0 0 0 0 0.01 3
i 8 180    0.750 50 1 1 5 0 0 0 0 0.01 3
i 8 181    0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 181.75 0.500 50 7 6 5 0 0 0 0 0.01 3
i 8 182.5  0.750 50 1 1 5 0 0 0 0 0.01 3
i 8 183.5  0.750 50 7 4 4 0 0 0 0 0.01 3
i 8 188    0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 188.75 0.500 50 7 6 5 0 0 0 0 0.01 3
i 8 189.5  0.750 50 1 1 5 0 0 0 0 0.01 3
i 8 190.5  0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 191.25 0.500 50 7 6 5 0 0 0 0 0.01 3
i 8 192    0.750 50 1 1 5 0 0 0 0 0.01 3
i 8 193    0.750 50 7 4 4 0 0 0 0 0.01 3
i 8 194    0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 194.75 0.500 50 7 6 5 0 0 0 0 0.01 3
i 8 195.5  0.750 50 1 1 5 0 0 0 0 0.01 3
i 8 198.5  0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 199.25 0.500 50 7 6 5 0 0 0 0 0.01 3
i 8 200    0.750 50 1 1 5 0 0 0 0 0.01 3
i 8 201    0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 201.75 0.500 50 7 6 5 0 0 0 0 0.01 3
i 8 202.5  0.750 50 1 1 5 0 0 0 0 0.01 3
i 8 203.5  0.750 50 7 4 4 0 0 0 0 0.01 3
i 8 204.5  0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 205.25 0.500 50 7 6 5 0 0 0 0 0.01 3
i 8 206    0.750 50 1 1 5 0 0 0 0 0.01 3
i 8 207    0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 207.75 0.500 50 7 6 5 0 0 0 0 0.01 3
i 8 208.5  0.750 50 1 1 5 0 0 0 0 0.01 3
i 8 209.5  0.500 50 7 4 4 0 0 0 0 0.01 3
i 8 210.25 0.500 50 7 6 5 0 0 0 0 0.01 3
i 8 211    0.750 50 1 1 5 0 0 0 0 0.01 3
i 8 212    0.750 50 7 4 4 0 0 0 0 0.01 3

i 9 144   7.500 120 1  1  3 0 0 0 0 0 7
i 9 151.5 4.500 120 1  1  2 0 0 0 0 0 7
i 9 156   1.500 120 1  1  3 0 0 0 0 0 7
i 9 157.5 0.500 120 7  4  2 0 0 0 0 0 7
i 9 158.5 1.500 120 1  1  3 0 0 0 0 0 7
i 9 160   0.500 120 7  4  2 0 0 0 0 0 7
i 9 161   1.000 120 1  1  3 0 0 0 0 0 7
i 9 162   6.000 120 1  1  2 0 0 0 0 0 7
i 9 168   1.500 120 1  1  3 0 0 0 0 0 7
i 9 169.5 0.500 120 7  4  2 0 0 0 0 0 7
i 9 170.5 1.500 120 1  1  3 0 0 0 0 0 7
i 9 172   0.500 120 7  4  2 0 0 0 0 0 7
i 9 173   1.000 120 1  1  3 0 0 0 0 0 7
i 9 174   1.500 120 1  1  3 0 0 0 0 0 7
i 9 175.5 0.500 120 7  4  2 0 0 0 0 0 7
i 9 176.5 0.500 120 1  1  3 0 0 0 0 0 7
i 9 177.5 0.500 120 7  6  3 0 0 0 0 0 7
i 9 178.5 1.500 120 1  1  3 0 0 0 0 0 7
i 9 180   0.500 120 7  4  2 0 0 0 0 0 7
i 9 181   1.500 120 1  1  3 0 0 0 0 0 7
i 9 182.5 0.500 120 7  4  2 0 0 0 0 0 7
i 9 183.5 1.000 120 1  1  3 0 0 0 0 0 7
i 9 184.5 3.500 120 21 16 3 0 0 0 0 0 7
i 9 188   1.500 120 1  1  3 0 0 0 0 0 7
i 9 189.5 0.500 120 7  4  2 0 0 0 0 0 7
i 9 190.5 1.500 120 1  1  3 0 0 0 0 0 7
i 9 192   0.500 120 7  4  2 0 0 0 0 0 7
i 9 193   1.000 120 1  1  3 0 0 0 0 0 7
i 9 194   1.500 120 1  1  3 0 0 0 0 0 7
i 9 195.5 0.500 120 7  4  2 0 0 0 0 0 7
i 9 196.5 0.500 120 1  1  3 0 0 0 0 0 7
i 9 197.5 0.500 120 7  6  3 0 0 0 0 0 7
i 9 198.5 1.500 120 1  1  3 0 0 0 0 0 7
i 9 200   0.500 120 7  4  2 0 0 0 0 0 7
i 9 201   1.500 120 1  1  3 0 0 0 0 0 7
i 9 202.5 0.500 120 7  4  2 0 0 0 0 0 7
i 9 203.5 1.000 120 1  1  3 0 0 0 0 0 7
i 9 204.5 1.500 120 1  1  3 0 0 0 0 0 7
i 9 206   0.500 120 7  4  2 0 0 0 0 0 7
i 9 207   1.500 120 1  1  3 0 0 0 0 0 7
i 9 208.5 0.500 120 7  4  2 0 0 0 0 0 7
i 9 209.5 1.500 120 1  1  3 0 0 0 0 0 7
i 9 211   0.500 120 7  4  2 0 0 0 0 0 7
i 9 212   1.000 120 1  1  3 0 0 0 0 0 7
i 9 213   3.500 120 21 16 3 0 0 0 0 0 7
i 9 216.5 3.500 120 21 16 3 0 0 0 0 0 7
i 9 220   3.000 120 21 16 2 0 0 0 0 0 7
i 9 223   1.000 120 9  7  2 0 0 0 0 0 7

i 10 144     0.125 64 7  4 7 0 0 0 0 0 5
i 10 144.125 0.125 64 11 8 7 0 0 0 0 0 5
i 10 144.25  0.125 64 1  1 7 0 0 0 0 0 5
i 10 144.375 0.125 64 7  4 7 0 0 0 0 0 5
i 10 144.5   0.125 64 3  2 7 0 0 0 0 0 5
i 10 144.625 0.125 64 7  4 7 0 0 0 0 0 5
i 10 144.75  0.125 64 1  1 7 0 0 0 0 0 5
i 10 144.875 0.125 64 9  8 7 0 0 0 0 0 5
i 10 145     0.125 62 11 8 7 0 0 0 0 0 5
i 10 145.125 0.125 62 3  2 7 0 0 0 0 0 5
i 10 145.25  0.125 62 11 8 7 0 0 0 0 0 5
i 10 145.375 0.125 62 1  1 7 0 0 0 0 0 5
i 10 145.625 0.125 62 7  4 7 0 0 0 0 0 5
i 10 145.75  0.125 62 3  2 7 0 0 0 0 0 5
i 10 145.875 0.125 62 9  8 7 0 0 0 0 0 5
i 10 146     0.125 60 11 8 7 0 0 0 0 0 5
i 10 146.125 0.125 60 1  1 7 0 0 0 0 0 5
i 10 146.375 0.125 60 3  2 7 0 0 0 0 0 5
i 10 146.5   0.166 60 9  8 7 0 0 0 0 0 5
i 10 146.666 0.167 60 1  1 7 0 0 0 0 0 5
i 10 146.833 0.167 60 11 8 7 0 0 0 0 0 5
i 10 147     0.143 58 1  1 7 0 0 0 0 0 5
i 10 147.143 0.143 58 9  8 7 0 0 0 0 0 5
i 10 147.285 0.143 58 1  1 7 0 0 0 0 0 5
i 10 147.428 0.144 58 9  8 7 0 0 0 0 0 5
i 10 147.571 0.143 58 7  4 7 0 0 0 0 0 5
i 10 147.714 0.143 58 3  2 7 0 0 0 0 0 5
i 10 147.856 0.144 58 7  4 7 0 0 0 0 0 5
i 10 148.166 0.167 56 7  4 7 0 0 0 0 0 5
i 10 148.333 0.167 56 9  8 7 0 0 0 0 0 5
i 10 148.666 0.167 56 11 8 7 0 0 0 0 0 5
i 10 148.833 0.166 56 1  1 7 0 0 0 0 0 5
i 10 149.166 0.167 54 7  4 7 0 0 0 0 0 5
i 10 149.499 0.167 54 11 8 7 0 0 0 0 0 5
i 10 149.666 0.167 54 1  1 7 0 0 0 0 0 5
i 10 149.833 0.167 54 3  2 7 0 0 0 0 0 5
i 10 150     0.214 52 9  8 7 0 0 0 0 0 5
i 10 150.214 0.214 52 11 8 7 0 0 0 0 0 5
i 10 150.428 0.215 52 1  1 7 0 0 0 0 0 5
i 10 150.643 0.214 52 3  2 7 0 0 0 0 0 5
i 10 150.856 0.215 52 9  8 7 0 0 0 0 0 5
i 10 151.071 0.214 50 11 8 7 0 0 0 0 0 5
i 10 151.5   0.214 50 1  1 7 0 0 0 0 0 5
i 10 151.714 0.214 50 3  2 7 0 0 0 0 0 5
i 10 151.928 0.215 50 11 8 7 0 0 0 0 0 5
i 10 152.143 0.214 48 9  8 7 0 0 0 0 0 5
i 10 152.356 0.215 48 7  4 7 0 0 0 0 0 5
i 10 152.571 0.214 48 11 8 7 0 0 0 0 0 5
i 10 153     0.250 46 7  4 7 0 0 0 0 0 5
i 10 153.5   0.250 46 3  2 7 0 0 0 0 0 5
i 10 153.75  0.250 46 7  4 7 0 0 0 0 0 5
i 10 154.25  0.250 44 3  2 7 0 0 0 0 0 5
i 10 154.688 0.188 44 7  4 7 0 0 0 0 0 5
i 10 155.062 0.188 42 9  8 7 0 0 0 0 0 5
i 10 155.438 0.188 42 11 8 7 0 0 0 0 0 5
i 10 155.812 0.188 42 9  8 7 0 0 0 0 0 5

i 11 144   0.500 100 21 16 4 0 0 0 0.5
i 11 144.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 145   0.500 80  7  6  4 0 0 0 -0.5
i 11 145.5 0.500 100 21 16 4 0 0 0 0.5
i 11 146   0.500 80  7  6  4 0 0 0 -0.5
i 11 146.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 147   0.500 100 21 16 4 0 0 0 0.5
i 11 147.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 148   0.500 80  7  6  4 0 0 0 -0.5
i 11 148.5 0.500 100 21 16 4 0 0 0 0.5
i 11 149   0.500 80  7  6  4 0 0 0 -0.5
i 11 149.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 150   0.500 100 21 16 4 0 0 0 0.5
i 11 150.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 151   0.500 80  7  6  4 0 0 0 -0.5
i 11 151.5 0.500 100 21 16 4 0 0 0 0.5
i 11 152   0.500 80  7  6  4 0 0 0 -0.5
i 11 152.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 153   0.500 100 21 16 4 0 0 0 0.5
i 11 153.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 154   0.500 80  7  6  4 0 0 0 -0.5
i 11 154.5 0.500 100 21 16 4 0 0 0 0.5
i 11 155   0.500 80  7  6  4 0 0 0 -0.5
i 11 155.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 156   0.500 100 21 16 4 0 0 0 0.5
i 11 156.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 157   0.500 80  7  6  4 0 0 0 -0.5
i 11 157.5 0.500 100 21 16 4 0 0 0 0.5
i 11 158   0.500 80  7  6  4 0 0 0 -0.5
i 11 158.5 0.500 100 21 16 4 0 0 0 0.5
i 11 159   0.500 80  7  6  4 0 0 0 -0.5
i 11 159.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 160   0.500 100 21 16 4 0 0 0 0.5
i 11 160.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 161   0.500 100 21 16 4 0 0 0 0.5
i 11 161.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 162   0.500 100 21 16 4 0 0 0 0.5
i 11 162.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 163   0.500 80  7  6  4 0 0 0 -0.5
i 11 163.5 0.500 100 21 16 4 0 0 0 0.5
i 11 164   0.500 80  7  6  4 0 0 0 -0.5
i 11 164.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 165   0.500 100 21 16 4 0 0 0 0.5
i 11 165.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 166   0.500 80  7  6  4 0 0 0 -0.5
i 11 166.5 0.500 100 21 16 4 0 0 0 0.5
i 11 167   0.500 80  7  6  4 0 0 0 -0.5
i 11 167.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 168   0.500 100 21 16 4 0 0 0 0.5
i 11 168.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 169   0.500 80  7  6  4 0 0 0 -0.5
i 11 169.5 0.500 100 21 16 4 0 0 0 0.5
i 11 170   0.500 80  7  6  4 0 0 0 -0.5
i 11 170.5 0.500 100 21 16 4 0 0 0 0.5
i 11 171   0.500 80  7  6  4 0 0 0 -0.5
i 11 171.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 172   0.500 100 21 16 4 0 0 0 0.5
i 11 172.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 173   0.500 100 21 16 4 0 0 0 0.5
i 11 173.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 174   0.500 100 21 16 4 0 0 0 0.5
i 11 174.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 175   0.500 80  7  6  4 0 0 0 -0.5
i 11 175.5 0.500 100 21 16 4 0 0 0 0.5
i 11 176   0.500 80  7  6  4 0 0 0 -0.5
i 11 176.5 0.500 100 21 16 4 0 0 0 0.5
i 11 177   0.500 80  7  6  4 0 0 0 -0.5
i 11 177.5 0.500 100 21 16 4 0 0 0 0.5
i 11 178   0.500 80  7  6  4 0 0 0 -0.5
i 11 178.5 0.500 100 21 16 4 0 0 0 0.5
i 11 179   0.500 80  7  6  4 0 0 0 -0.5
i 11 179.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 180   0.500 100 21 16 4 0 0 0 0.5
i 11 180.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 181   0.500 100 21 16 4 0 0 0 0.5
i 11 181.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 182   0.500 80  7  6  4 0 0 0 -0.5
i 11 182.5 0.500 100 21 16 4 0 0 0 0.5
i 11 183   0.500 80  7  6  4 0 0 0 -0.5
i 11 183.5 0.500 100 21 16 4 0 0 0 0.5
i 11 184   0.500 80  7  6  4 0 0 0 -0.5
i 11 184.5 0.500 100 21 16 4 0 0 0 0.5
i 11 185   0.500 80  7  6  4 0 0 0 -0.5
i 11 185.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 186   0.500 100 21 16 4 0 0 0 0.5
i 11 186.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 187   0.500 100 21 16 4 0 0 0 0.5
i 11 187.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 188   0.500 100 21 16 4 0 0 0 0.5
i 11 188.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 189   0.500 80  7  6  4 0 0 0 -0.5
i 11 189.5 0.500 100 21 16 4 0 0 0 0.5
i 11 190   0.500 80  7  6  4 0 0 0 -0.5
i 11 190.5 0.500 100 21 16 4 0 0 0 0.5
i 11 191   0.500 80  7  6  4 0 0 0 -0.5
i 11 191.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 192   0.500 100 21 16 4 0 0 0 0.5
i 11 192.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 193   0.500 100 21 16 4 0 0 0 0.5
i 11 193.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 194   0.500 100 21 16 4 0 0 0 0.5
i 11 194.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 195   0.500 80  7  6  4 0 0 0 -0.5
i 11 195.5 0.500 100 21 16 4 0 0 0 0.5
i 11 196   0.500 80  7  6  4 0 0 0 -0.5
i 11 196.5 0.500 100 21 16 4 0 0 0 0.5
i 11 197   0.500 80  7  6  4 0 0 0 -0.5
i 11 197.5 0.500 100 21 16 4 0 0 0 0.5
i 11 198   0.500 80  7  6  4 0 0 0 -0.5
i 11 198.5 0.500 100 21 16 4 0 0 0 0.5
i 11 199   0.500 80  7  6  4 0 0 0 -0.5
i 11 199.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 200   0.500 100 21 16 4 0 0 0 0.5
i 11 200.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 201   0.500 100 21 16 4 0 0 0 0.5
i 11 201.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 202   0.500 80  7  6  4 0 0 0 -0.5
i 11 202.5 0.500 100 21 16 4 0 0 0 0.5
i 11 203   0.500 80  7  6  4 0 0 0 -0.5
i 11 203.5 0.500 100 21 16 4 0 0 0 0.5
i 11 204   0.500 80  7  6  4 0 0 0 -0.5
i 11 204.5 0.500 100 21 16 4 0 0 0 0.5
i 11 205   0.500 80  7  6  4 0 0 0 -0.5
i 11 205.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 206   0.500 100 21 16 4 0 0 0 0.5
i 11 206.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 207   0.500 100 21 16 4 0 0 0 0.5
i 11 207.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 208   0.500 80  7  6  4 0 0 0 -0.5
i 11 208.5 0.500 100 21 16 4 0 0 0 0.5
i 11 209   0.500 80  7  6  4 0 0 0 -0.5
i 11 209.5 0.500 100 21 16 4 0 0 0 0.5
i 11 210   0.500 80  7  6  4 0 0 0 -0.5
i 11 210.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 211   0.500 100 21 16 4 0 0 0 0.5
i 11 211.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 212   0.500 100 21 16 4 0 0 0 0.5
i 11 212.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 213   0.500 100 21 16 4 0 0 0 0.5
i 11 213.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 214   0.500 80  7  6  4 0 0 0 -0.5
i 11 214.5 0.500 100 21 16 4 0 0 0 0.5
i 11 215   0.500 80  7  6  4 0 0 0 -0.5
i 11 215.5 0.500 100 21 16 4 0 0 0 0.5
i 11 216   0.500 80  7  6  4 0 0 0 -0.5
i 11 216.5 0.500 100 21 16 4 0 0 0 0.5
i 11 217   0.500 80  7  6  4 0 0 0 -0.5
i 11 217.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 218   0.500 100 21 16 4 0 0 0 0.5
i 11 218.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 219   0.500 100 21 16 4 0 0 0 0.5
i 11 219.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 220   0.500 100 21 16 4 0 0 0 0.5
i 11 220.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 221   0.500 80  7  6  4 0 0 0 -0.5
i 11 221.5 0.500 100 21 16 4 0 0 0 0.5
i 11 222   0.500 80  7  6  4 0 0 0 -0.5
i 11 222.5 0.500 80  7  6  4 0 0 0 -0.5
i 11 223   0.500 100 21 16 4 0 0 0 0.5
i 11 223.5 0.500 80  7  6  4 0 0 0 -0.5

i 12 151.5 6.000 100 1 1 3 1 1 3 0
i 12 151.5 6.000 80  1 1 4 1 1 4 0
e
</CsScore>
</CsoundSynthesizer>
