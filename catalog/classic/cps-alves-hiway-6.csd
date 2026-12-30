<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-alves-hiway-6.csd: Highway 70, Part 6
; Bill Alves. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ORCHESTRA FILE FOR PART 6 OF HIGHWAY 70 BY BILL ALVES (C)1997

gaverbl   init      0                       ; INITIALIZE THE REVERB GLOBALS
gaverbr   init      0
gipref    init      14.475016               ; PITCH REF = BB 1ST OCTAVE (A=440)
gitempo   init      212.001                 ; FOR BEAT TO SECOND CONVERSION
gklevell  init      0.8                     ; GLOBAL LEVEL CONTROLS
gklevelr  init      0.6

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
          instr     3                       ; INSTRUMENT TO PLAY GUITAR SAMPLE WITH RESONANT UPPER 8VE
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-10         NOT USED
; P11      =    PAN
; P12      =    ATTACK
; P13      =    BRIGHTNESS
ioct      pow       2, (p7-2)
iorigpch  =         223                     ; ORIGINAL FREQ OF THE GUITAR SAMPLE
ipan      =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
imaxamp   =         0.0003                  ; OVERALL AMP FACTOR
ifreq     =         gipref*ioct*p5/p6       ; CALCULATE FREQUENCY OF NOTE
irelease  =         0.05                    ; TO EXTEND THE RELEASE PAST P3
p3        =         p3+irelease             ;
idepth    =         0.08                    ; MAX DEPTH OF DELAYS IN SECONDS
idelay1   linrand   idepth                  ; RANDOM DELAY TIMES UP TO IDEPTH
idelay2   linrand   idepth
idelay3   linrand   idepth

kenv1     linseg    0, p12, p4, p3-irelease-p12, p4, irelease, 0 ; DIFFERENT EN-
kenv2     linseg    0, 0.08, p4, p3-irelease-0.08, p4, irelease, 0 ; ELOPES
aorig     diskin    "gtrA4.aif", ifreq/iorigpch, 0
kfiltenv  line      ifreq*p13, p3, ifreq*2
afilt     butterlp  aorig, kfiltenv         ; LP FILTER GTR
afilt     balance   afilt, aorig            ; NORMALIZE AMPLITUDE
acomb     comb      aorig, 9, 2/ifreq       ; RESONATE UPPER OCTAVE
acomb     balance   acomb, aorig            ; NORMALIZE AMPLITUDE
asig      =         acomb+afilt             ; MIX THE COMBED AND FILTERED SAMPLES
a0        delayr    idepth                  ; TRIPLE-TAP DELAY LINE AT RANDOM TIMES
a1        deltapi   idelay1
a2        deltapi   idelay2
a3        deltapi   idelay3
          delayw    asig
asig      =         (asig*kenv1+(a1+a2+a3)*kenv2)*imaxamp
asigl     =         asig*ipan*gklevell
asigr     =         asig*(1-ipan)*gklevelr
          outs      asigl*0.891, asigr*0.891
gaverbl   =         gaverbl+asigl*0.1
gaverbr   =         gaverbr+asigr*0.1
          endin

; VOICE-CONVOLVED GUITAR
          instr     4                       ; INSTRUMENT TO PLAY A GUITAR CONVOLVED WITH A VOICE SAMPLE
; P4       =    LOUDNESS
; P5-7     =    START PITCH NUM/DEN, OCT
; P8-10    =    END PITCH NUM/DEN, OCT
; P11      =    START PAN
; P12      =    END PAN
; P13      =    ATTACK
; P14      =    DECAY
istartoct pow       2, (p7-1)
iendoct   pow       2, (p10-1)
istartp   =         gipref*istartoct*p5/p6  ; BEGINNING PITCH OF NOTE
iendp     =         gipref*iendoct*p8/p9    ; ENDING PITCH OF NOTE
istartpan =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
iendpan   =         (p12+1)/2               ; PAN AT END OF NOTE
imaxamp   =         0.007                   ; OVERALL AMP FACTOR
iattack   =         0.001+p13*60/gitempo    ; CONVERT TO SECONDS
idecay    =         0.001+p14*60/gitempo    ; CONVERT TO SECONDS
ipeak     =         0.001+p15*60/gitempo    ; CONVERT TO SECONDS
igtrfreq  =         750                     ; FREQ OF ORIGINAL GUITAR SAMPLE
ivcfreq   =         750                     ; FREQ OF ORIGINAL CONVOLVED SAMPLE
idepth    =         0.5                     ; MAX DEPTH OF DELAYS IN SECONDS
idelay1   linrand   idepth                  ; RANDOM DELAY TIMES UP TO IDEPTH
idelay2   linrand   idepth
idelay3   linrand   idepth
irelease  =         0.2
p3        =         p3+irelease
; TRIANGULAR LOUDNESS ENVELOPE
kenv      linseg    0, iattack, p4, p3-iattack-idecay, p4, idecay, 0
kfreqndx  linseg    0, ipeak, 0.75, p3-ipeak, 1 ; LOOKUP SPLINE PITCH ENVELOPE
kfreq     tablei    kfreqndx, 3, 1          ; PITCH ENVELOPE
kfreq     =         kfreq*(istartp-iendp)+iendp
kpan      linseg    istartpan, ipeak, iendpan, p3-ipeak, iendpan
agtr      diskin    "warpgtrf.aif", kfreq/igtrfreq ; TIME-SHIFTED GTR SAMPLE
avc       diskin    "gtrvcfs4.aif", kfreq/ivcfreq ; VOICE-CONVOLVED GTR SAMPLE
agtr      tone      agtr, kfreq*1.5         ; SMOOTH IT OUT SOMEWHAT
ares      =         avc*2+agtr              ; MIX THE TWO SAMPLES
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
          outs      asigl*0.891, asigr*0.891
gaverbl   =         gaverbl+asigl*0.2
gaverbr   =         gaverbr+asigr*0.2
          endin

; DOPPLER
          instr     5                       ; PLAYS BACK CAR HORN SAMPLE WITH DOPPLER-LIKE PITCH SLIDE
; P4  =    LOUDNESS
; P5-7     =    START PITCH NUM/DEN, OCT
; P8-10 =  END PITCH NUM/DEN, OCT
; P11 =    START PAN
; P12 =    END PAN
; P13 =    BRIGHTNESS
; P14 =    DELAY DEPTH
; P15 =    PEAK TIME
istartoct pow       2, (p7-2)
iendoct   pow       2, (p10-3)
istartp   =         gipref*istartoct*p5/p6  ; BEGINNING PITCH OF NOTE
iendp     =         gipref*iendoct*p8/p9    ; ENDING PITCH OF NOTE
iorigpch  =         376                     ; ORIGINAL FREQ OF THE CAR HORN FUND.
imaxamp   =         0.0015                  ; OVERALL AMP FACTOR
istartpan =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
iendpan   =         (p12+1)/2               ; PAN AT END OF NOTE
idepth    =         p14                     ; MAX DEPTH OF DELAYS IN SECONDS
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
ares      butterlp  asamp, kspeed*iorigpch*p13*(1+kenv)/p4
aorig     balance   ares, asamp             ; NORMALIZE AMPLITUDE
a0        delayr    idepth                  ; TRIPLE-TAP DELAY LINE AT RANDOM TIMES
a1        deltapi   idelay1
a2        deltapi   idelay2
a3        deltapi   idelay3
          delayw    aorig
asig      =         (aorig+a1+a2+a3)*kenv*imaxamp
asigl     =         asig*kpan*gklevell
asigr     =         asig*(1-kpan)*gklevelr
          outs      asigl*0.891, asigr*0.891
gaverbl   =         gaverbl+asigl
gaverbr   =         gaverbr+asigr
          endin

; GUITAR 1
          instr     6                       ; INSTRUMENT TO COMBINE GUITAR AND VOICE-CONVOLVED GUITAR SAMPLES
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-10         NOT USED
; P11      =    PAN
; P12           NOT USED
; P13      =    BRIGHTNESS
ioct      pow       2, (p7-2)
igtrpch   =         113                     ; FREQ OF ORIGINAL GUITAR SAMPLE
ivcpch    =         375                     ; FREQ OF CONVOLVED SAMPLE
ipan      =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
imaxamp   =         0.012                   ; OVERALL AMP FACTOR
ifreq     =         gipref*ioct*p5/p6       ; CALCULATE FREQUENCY OF NOTE
irelease  =         0.08                    ; TO EXTEND THE RELEASE PAST P3
p3        =         p3+irelease             ;

kenv      linseg    0, p12, p4, p3-irelease, p4, irelease, 0
kfiltenv  line      ifreq*p13, p3, ifreq/5  ; LP FILTER ENVELOPE
agtr      diskin    "gtrA4.aif", ifreq/igtrpch, 0 ; GUITAR SAMPLE
avc       diskin    "gtrvcfs4.aif", ifreq/ivcpch, 0 ; CONVOLVED GUITAR SAMPLE
asig      =         agtr+avc                ; MIX THEM
asig      tone      asig, kfiltenv          ; SMOOTH THEM OUT A LITTLE
asig      =         asig*kenv*imaxamp
asigl     =         asig*ipan*gklevell
asigr     =         asig*(1-ipan)*gklevelr
          outs      asigl*0.891, asigr*0.891
gaverbl   =         gaverbl+asigl*0.2
gaverbr   =         gaverbr+asigr*0.2
          endin

; GUITAR 2
          instr     7                       ; INSTRUMENT TO PLAY ELECTRIC BASS SAMPLE
; p4       =    loudness
; p5-7     =    pitch num/den, oct
; p8-10         not used
; p11      =    pan
; p12      =    attack
; p13      =    brightness
ioct      pow       2, (p7-2)
iorigpch  =         113                     ; ORIGINAL FREQ OF THE BASS SAMPLE
imaxamp   =         0.0035                  ; OVERALL AMP FACTOR
ifreq     =         gipref*ioct*p5/p6       ; CALCULATE FREQUENCY OF NOTE
ipan      =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
irelease  =         0.1                     ; TO EXTEND THE RELEASE PAST P3
p3        =         p3+irelease             ;

kenv      linseg    0, p12, p4, p3-p12, 0
asig      diskin    "BassA3.aif", ifreq/iorigpch, 0
ares      butterlp  asig, ifreq*p13         ; BUTTERWORTH LP, P13 IS BRIGHTNESS
ares      tone      ares, ifreq*p13         ; NOW LP AGAIN WITH TONE
aorig     balance   ares, asig              ; NORMALIZE AMPLITUDE
asig      =         asig*imaxamp*kenv
asigl     =         asig*ipan*gklevell
asigr     =         asig*(1-ipan)*gklevelr
          outs      asigl*0.891, asigr*0.891
gaverbl   =         gaverbl+asigl*0.25
gaverbr   =         gaverbr+asigr*0.25
          endin

; GUITAR 3
          instr     8                       ; INSTRUMENT TO PLAY GUITAR SAMPLE WITH RESONANT 3RD HARMONIC
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-10         NOT USED
; P11      =    PAN
; P12      =    ATTACK
; P13      =    BRIGHTNESS
ioct      pow       2, (p7-2)
igtrpch   =         113                     ; ORIGINAL FREQ OF THE GUITAR SAMPLE
ipan      =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
imaxamp   =         0.008                   ; OVERALL AMP FACTOR
ifreq     =         gipref*ioct*p5/p6       ; CALCULATE FREQUENCY OF NOTE
irelease  =         0.1                     ; TO EXTEND THE RELEASE PAST P3
p3        =         p3+irelease             ;

kenv      linseg    0, p12, p4, p3-p12, 0
kfiltenv  line      ifreq*p13, p3, ifreq/5  ; LP FILTER ENVELOPE, P13 IS BRIGHTNESS
asig      diskin    "gtrA4.aif", ifreq/igtrpch, 0
abp       butterbp  asig, ifreq*3, 20       ; RESONATE 3RD HARMONIC (12TH)
abp       butterbp  abp, ifreq*3, 20        ; bp again in series
alp       tone      asig, kfiltenv          ; MEANWHILE LP FILTER ORIGINAL SAMPLE
alp       tone      alp, kfiltenv           ; AGAIN IN SERIES
asig      =         (alp+abp*50)*kenv*imaxamp ; MIX THEM
asigl     =         asig*ipan*gklevell
asigr     =         asig*(1-ipan)*gklevelr
          outs      asigl*0.891, asigr*0.891
gaverbl   =         gaverbl+asigl*0.2
gaverbr   =         gaverbr+asigr*0.2
          endin

; BASS
          instr     9                       ; INSTRUMENT TO PLAY AND DISTORT BASS SAMPLE
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-10         NOT USED
; P11      =    START PAN
; P12      =    END PAN
; P13      =    BRIGHTNESS
ioct      pow       2, (p7-1)
iorigpch  =         113                     ; ORIGINAL FREQ OF THE GUITAR SAMPLE
imaxamp   =         0.01                    ; OVERALL AMP FACTOR
istartpan =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
iendpan   =         (p12+1)/2               ; PAN AT END OF NOTE
ifreq     =         gipref*ioct*p5/p6       ; CALCULATE FREQUENCY OF NOTE
irelease  =         0.05                    ; TO EXTEND THE RELEASE PAST P3
p3        =         p3+irelease             ;

kpan      linseg    istartpan, p3, iendpan
kenv      linseg    0, 0.03, p4, p3-irelease, p4, irelease, 0
asig      diskin    "BassA3.aif", ifreq/iorigpch, 0
asamp     tablei    ((asig/32768)+1)/2, 1, 1 ; NON-LINEAR DISTORTION LOOKUP
kfiltenv  linseg    ifreq*p13, 0.5, ifreq*p13/8, 0.5, ifreq*p13, p3-1, ifreq*p13
ares      butterlp  asamp, kfiltenv         ; LP FILTER SWEEP (ON LONG NOTES)
aorig     balance   ares, asamp             ; NORMALIZE AMPLITUDE
asig      =         asig*imaxamp*kenv
asigl     =         asig*kpan*gklevell
asigr     =         asig*(1-kpan)*gklevelr
          outs      asigl*0.891, asigr*0.891
gaverbl   =         gaverbl+asigl*0.5
gaverbr   =         gaverbr+asigr*0.5
          endin

; GLOCK
          instr     10                      ; INSTRUMENT TO PLAY A GLOCK SAMPLE
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-12         NOT USED
; P13      =    BRIGHTNESS
ioct      pow       2, p7
iorigpch  =         3520                    ; ORIGINAL FREQ OF THE GLOCK SAMPLE
imaxamp   =         0.0035                  ; OVERALL AMP FACTOR
ifreq     =         gipref*ioct*p5/p6       ; CALCULATE FREQUENCY OF NOTE
ipan      =         (1+p11)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
irelease  =         0.25                    ; TO EXTEND THE RELEASE PAST P3
p3        =         p3+irelease             ;

kenv      linseg    p4, p3-0.1, p4, 0.1, 0
aorig     diskin    "glockA5.aif", ifreq/iorigpch, 0
kfiltenv  line      ifreq*p13, p3, ifreq/5  ; LP FILTER ENVELOPE
afilt     tone      aorig, kfiltenv
asig      balance   afilt, aorig            ; NORMALIZE AMPLITUDE
asig      =         asig*imaxamp*kenv
asigl     =         asig*ipan*gklevell
asigr     =         asig*(1-ipan)*gklevelr
          outs      asigl*0.891, asigr*0.891
gaverbl   =         gaverbl+asigl
gaverbr   =         gaverbr+asigr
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
ipan      =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
ifreq     =         gipref*ioct*p5/p6       ; CALCULATE FREQUENCY OF NOTE
irelease  =         0                       ; TO EXTEND THE RELEASE PAST P3
p3        =         p3+irelease             ;

kenv      linseg    p4, p3-0.1, p4, 0.1, 0
aorig     diskin    "Gong.aif", ifreq/iorigpch, 0
asig      =         aorig*imaxamp*kenv
asigl     =         asig*ipan*gklevell
asigr     =         asig*(1-ipan)*gklevelr
          outs      asigl*0.891, asigr*0.891
gaverbl   =         gaverbl+asigl
gaverbr   =         gaverbr+asigr
          endin

; REVERB
          instr     99                      ; REVERB INSTRUMENT, RUNS ALWAYS, MUST BE NUMBERED LAST
averbl    reverb    gaverbl, 2              ; USE DIFFERENT REVERB ALGORITHMS
averbr    reverb2   gaverbr, 1.5, 0.3       ; FOR LEFT AND RIGHT CHANNELS
          outs      (averbl*0.2+averbr*0.05)*0.891, (averbl*0.05+averbr*0.2)*0.891
gaverbl   =         0                       ; REINITIALIZE GLOBAL REVERB VARIABLES
gaverbr   =         0
          endin
</CsInstruments>
<CsScore>
; Score file for part 6 of highway 70 by bill alves (c)1997

; DISTORTION LOOKUP FOR BASS INSTR
f 1 0 256 7 -1 100 -1 56 1 100 1
; SPLINE PITCH ENVELOPE FOR DOPPLER
f 2 0 4096 8 1 2301 0.86 897 0.55 468 0 182 0.01 248 0
; SPLINE PITCH ENVELOPE FOR SUSTAIN
f 3 0 4096 8 1 2048 0.1 1024 0 1024 0
; SINE WAVE FOR MODULATION
f 4 0 8192 10 1

t 0.000 212.001

; SECTION 6A -- MEASURE 264
i 1  0  0    14.475016  ; PITCH REF = BB 1ST OCTAVE (A=440)
i 2  0  0.01 0.8       0.6 0.8  0.6  ; SET LEVELS
i 2  96 70   0.8       0.6 1.06 0.8  ; CRESC. PART B
i 99 0  184  ; TURN ON REVERB

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start  dur   loud pitch ratio oct end pitch oct pan  attack bright
i 3     0.000  12.00 40   3     2     5   0   0     0   -0.2 0.03   5
i 3     0.000  12.00 40   1     1     6   0   0     0   -0.2 0.03   5
i 3     0.000  12.00 40   7     6     6   0   0     0   -0.2 0.03   5
i 3     0.000  12.00 40   3     2     6   0   0     0   -0.2 0.03   5
i 3     12.000 12.00 40   3     2     4   0   0     0   -0.2 0.03   5
i 3     12.000 12.00 40   1     1     5   0   0     0   -0.2 0.03   5
i 3     12.000 12.00 40   7     6     5   0   0     0   -0.2 0.03   5
i 3     12.000 12.00 40   3     2     5   0   0     0   -0.2 0.03   5
i 3     48.000 1.500 32   7     6     6   0   0     0   -0.2 0.1    5
i 3     49.500 1.500 62   3     2     6   0   0     0   -0.2 0.03   5
i 3     51.000 1.500 62   1     1     7   0   0     0   -0.2 0.03   5
i 3     52.500 3.000 62   15    8     6   0   0     0   -0.2 0.03   5
i 3     55.500 3.000 62   7     4     6   0   0     0   -0.2 0.03   5
i 3     58.500 1.500 62   12    7     6   0   0     0   -0.2 0.03   5
i 3     60.000 1.500 32   7     6     6   0   0     0   -0.2 0.1    5
i 3     61.500 1.500 62   3     2     6   0   0     0   -0.2 0.03   5
i 3     63.000 1.500 62   1     1     7   0   0     0   -0.2 0.03   5
i 3     64.500 3.000 62   15    8     6   0   0     0   -0.2 0.03   5
i 3     67.500 1.500 62   7     4     6   0   0     0   -0.2 0.03   5
i 3     69.000 1.500 62   12    7     6   0   0     0   -0.2 0.03   5
i 3     70.500 1.500 62   14    9     6   0   0     0   -0.2 0.03   5
i 3     72.000 1.500 32   7     6     6   0   0     0   -0.2 0.1    5
i 3     73.500 1.500 62   3     2     6   0   0     0   -0.2 0.03   5
i 3     75.000 1.500 62   1     1     7   0   0     0   -0.2 0.03   5
i 3     76.500 3.000 62   15    8     6   0   0     0   -0.2 0.03   5
i 3     79.500 3.000 62   7     4     6   0   0     0   -0.2 0.03   5
i 3     82.500 1.500 62   12    7     6   0   0     0   -0.2 0.03   5
i 3     84.000 1.500 32   7     6     6   0   0     0   -0.2 0.1    5
i 3     85.500 1.500 62   3     2     6   0   0     0   -0.2 0.03   5
i 3     87.000 1.500 62   1     1     7   0   0     0   -0.2 0.03   5
i 3     88.500 3.000 62   15    8     6   0   0     0   -0.2 0.03   5
i 3     91.500 1.500 62   7     4     6   0   0     0   -0.2 0.03   5
i 3     93.000 1.500 62   12    7     6   0   0     0   -0.2 0.03   5
i 3     94.500 1.500 62   14    9     6   0   0     0   -0.2 0.03   5

; 1   2         3    4    5    6    7    8    9    10   11   12   13   14
;   instr  start dur loud pitch ratio oct end pitch oct  pan  endpan depth peak
i 4 0.000  12.00 62  1    1     5     1   1   5     -0.5 -0.5 0.5    10    1
i 4 0.000  12.00 62  3    2     5     3   2   5     1    1    0.5    10    1
i 4 0.000  12.00 62  7    6     6     7   6   6     -1   -1   0.5    10    1
i 4 0.000  12.00 62  9    8     7     9   8   7     0.5  0.5  0.5    10    1
i 4 12.000 9.000 62  3    2     5     3   2   5     1    1    4      4     1
i 4 14.000 7.000 62  7    6     6     7   6   6     -1   -1   3      3     1
i 4 16.000 8.000 62  1    1     5     1   1   5     -0.5 -0.5 0.5    1     1
i 4 18.000 7.000 62  9    8     7     9   8   7     0.5  0.5  3      3     1
i 4 21.000 9.000 62  3    2     5     3   2   5     1    1    4      4     1
i 4 23.000 7.000 62  7    6     6     7   6   6     -1   -1   3      3     1
i 4 25.000 8.000 62  1    1     5     1   1   5     -0.5 -0.5 4      4     1
i 4 27.000 12.00 62  9    8     7     9   8   7     0.5  0.5  6      6     1
i 4 30.000 6.000 62  3    2     5     3   2   5     1    1    3      3     1
i 4 32.000 4.000 62  7    6     6     7   6   6     -1   -1   2      2     1
i 4 34.000 2.000 62  1    1     5     1   1   5     -0.5 -0.5 0.1    1     1
i 4 36.000 12.00 62  14   9     5     14  9   5     -0.5 -0.5 6      6     1
i 4 38.000 1.000 62  1    1     5     1   1   5     -0.5 -0.5 0.1    0.5   1
i 4 39.000 1.500 62  49   48    5     49  48  5     -0.5 -0.5 0.1    0.5   1
i 4 40.000 8.000 62  7    6     6     7   6   6     -1   -1   4      4     1
i 4 40.500 3.000 62  15   8     4     15  8   4     -0.5 -0.5 0.5    1     1
i 4 42.000 9.000 62  9    8     7     9   8   7     0.5  0.5  4      4     1
i 4 43.500 1.500 62  7    4     4     7   4   4     -0.5 -0.5 0.1    1     1
i 4 45.000 1.500 62  12   7     4     12  7   4     -0.5 -0.5 0.1    1     1
i 4 46.500 1.500 62  14   9     4     14  9   4     -0.5 -0.5 0.1    1     1
i 4 48.000 9.000 62  3    2     4     3   2   4     -0.5 -0.5 4      4     1
i 4 50.000 7.000 62  7    6     6     7   6   6     -1   -1   3      3     1
i 4 52.000 5.000 62  1    1     5     1   1   5     -0.5 -0.5 2      2     1
i 4 54.000 9.000 62  9    8     7     9   8   7     0.5  0.5  4      4     1
i 4 57.000 3.000 62  3    2     5     3   2   5     1    1    0.5    1     1
i 4 59.000 3.000 62  7    6     6     7   6   6     -1   -1   0.5    1     1
i 4 60.000 12.00 62  14   9     5     14  9   5     -0.5 -0.5 6      6     1
i 4 62.000 1.000 62  1    1     5     1   1   5     -0.5 -0.5 0.1    0.5   1
i 4 63.000 1.500 62  1    1     5     1   1   5     -0.5 -0.5 0.1    0.5   1
i 4 64.000 8.000 62  7    6     6     7   6   6     -1   -1   4      4     1
i 4 64.500 1.500 62  15   8     4     15  8   4     -0.5 -0.5 0.1    0.5   1
i 4 66.000 6.000 62  9    8     7     9   8   7     0.5  0.5  3      3     1
i 4 66.000 1.500 62  15   8     4     15  8   4     -0.5 -0.5 0.1    0.5   1
i 4 67.500 1.500 62  7    4     4     7   4   4     -0.5 -0.5 0.1    0.5   1
i 4 69.000 1.500 62  12   7     4     12  7   4     -0.5 -0.5 0.1    0.5   1
i 4 70.500 1.500 62  14   9     4     14  9   4     -0.5 -0.5 0.1    0.5   1
i 4 72.000 9.000 62  3    2     4     3   2   4     -0.5 -0.5 4      4     1
i 4 72.000 3.000 62  9    8     7     9   8   7     0.5  0.5  0.5    1     1
i 4 74.000 7.000 62  7    6     6     7   6   6     -1   -1   3      3     1
i 4 76.000 5.000 62  1    1     5     1   1   5     -0.5 -0.5 2      2     1
i 4 78.000 9.000 62  9    8     7     9   8   7     0.5  0.5  4      4     1
i 4 81.000 3.000 40  3    2     5     3   2   5     1    1    0.5    1     1
i 4 83.000 3.000 62  7    6     6     7   6   6     -1   -1   0.5    1     1
i 4 84.000 12.00 62  14   9     5     14  9   5     -0.5 -0.5 6      6     1
i 4 86.000 2.500 62  1    1     5     1   1   5     -0.5 -0.5 0.1    0.5   1
i 4 88.000 8.000 62  7    6     6     7   6   6     -1   -1   4      4     1
i 4 88.500 3.000 62  15   8     4     15  8   4     -0.5 -0.5 0.1    0.5   1
i 4 90.000 6.000 62  9    8     7     9   8   7     0.5  0.5  3      3     1
i 4 91.500 1.500 62  7    4     4     7   4   4     -0.5 -0.5 0.1    0.5   1
i 4 93.000 1.500 62  12   7     4     12  7   4     -0.5 -0.5 0.1    0.5   1
i 4 94.500 1.500 62  14   9     4     12  7   4     -0.5 -0.5 0.1    0.5   1

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start dur   loud pitch ratio oct end pitch oct pan attack bright
i 10    0.000 18.00 20   1     1     5   0   0     0   0   0.05   2
i 10    0.000 18.00 20   9     8     5   0   0     0   0   0.05   2
i 10    0.000 18.00 20   7     6     5   0   0     0   0   0.05   2
i 10    0.000 18.00 20   3     2     5   0   0     0   0   0.05   2
i 10    0.000 18.00 20   1     1     6   0   0     0   0   0.05   2

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start  dur   loud pitch ratio oct end pitch oct pan attack bright
i 6     24.000 1.500 100  7     6     5   0   0     0   0   0.1    3
i 6     25.500 1.500 100  3     2     5   0   0     0   0   0.1    3
i 6     27.000 1.500 100  1     1     6   0   0     0   0   0.1    3
i 6     28.500 3.000 100  15    8     5   0   0     0   0   0.1    3
i 6     31.500 3.000 100  7     4     5   0   0     0   0   0.1    3
i 6     34.500 1.500 100  12    7     5   0   0     0   0   0.1    3
i 6     36.000 1.500 100  7     6     5   0   0     0   0   0.1    3
i 6     37.500 1.500 100  14    9     5   0   0     0   0   0.1    3
i 6     39.000 1.500 100  1     1     6   0   0     0   0   0.1    3
i 6     40.500 3.000 100  15    8     5   0   0     0   0   0.1    3
i 6     43.500 1.500 100  7     4     5   0   0     0   0   0.1    3
i 6     45.000 1.500 100  12    7     5   0   0     0   0   0.1    3
i 6     46.500 1.500 100  14    9     5   0   0     0   0   0.1    3
i 6     48.000 1.500 100  7     6     5   0   0     0   0   0.1    3
i 6     49.500 1.500 100  3     2     5   0   0     0   0   0.1    3
i 6     51.000 1.500 100  1     1     6   0   0     0   0   0.1    3
i 6     52.500 3.000 100  15    8     5   0   0     0   0   0.1    3
i 6     55.500 3.000 100  7     4     5   0   0     0   0   0.1    3
i 6     58.500 1.500 100  12    7     5   0   0     0   0   0.1    3
i 6     60.000 1.500 100  7     6     5   0   0     0   0   0.1    3
i 6     61.500 1.500 100  14    9     5   0   0     0   0   0.1    3
i 6     63.000 1.500 100  1     1     6   0   0     0   0   0.1    3
i 6     64.500 3.000 100  15    8     5   0   0     0   0   0.1    3
i 6     67.500 1.500 100  7     4     5   0   0     0   0   0.1    3
i 6     69.000 1.500 100  12    7     5   0   0     0   0   0.1    3
i 6     70.500 1.500 100  14    9     5   0   0     0   0   0.1    3
i 6     72.000 1.500 80   7     6     5   0   0     0   0   0.1    3
i 6     73.500 1.500 80   3     2     5   0   0     0   0   0.1    3
i 6     75.000 1.500 80   1     1     6   0   0     0   0   0.1    3
i 6     76.500 3.000 80   15    8     5   0   0     0   0   0.1    3
i 6     79.500 3.000 80   7     4     5   0   0     0   0   0.1    3
i 6     82.500 1.500 80   12    7     5   0   0     0   0   0.1    3
i 6     84.000 1.500 80   7     6     5   0   0     0   0   0.1    3
i 6     85.500 1.500 80   14    9     5   0   0     0   0   0.1    3
i 6     87.000 1.500 80   1     1     6   0   0     0   0   0.1    3
i 6     88.500 3.000 80   15    8     5   0   0     0   0   0.1    3
i 6     91.500 1.500 80   7     4     5   0   0     0   0   0.1    3
i 6     93.000 1.500 80   12    7     5   0   0     0   0   0.1    3
i 6     94.500 1.500 80   14    9     5   0   0     0   0   0.1    3

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start  dur   loud pitch ratio oct end pitch oct pan attack bright
i 10    24.000 1.500 70   7     6     6   0   0     0   0.2 0.02   2
i 10    25.500 1.500 70   3     2     6   0   0     0   0.2 0.02   2
i 10    27.000 1.500 70   1     1     7   0   0     0   0.2 0.02   2
i 10    28.500 3.000 70   15    8     6   0   0     0   0.2 0.02   2
i 10    31.500 3.000 70   7     4     6   0   0     0   0.2 0.02   2
i 10    34.500 1.500 70   12    7     6   0   0     0   0.2 0.02   2
i 10    36.000 1.500 70   7     6     6   0   0     0   0.2 0.02   2
i 10    37.500 1.500 70   14    9     6   0   0     0   0.2 0.02   2
i 10    39.000 1.500 70   1     1     7   0   0     0   0.2 0.02   2
i 10    40.500 3.000 70   15    8     6   0   0     0   0.2 0.02   2
i 10    43.500 1.500 70   7     4     6   0   0     0   0.2 0.02   2
i 10    45.000 1.500 70   12    7     6   0   0     0   0.2 0.02   2
i 10    46.500 1.500 70   14    9     6   0   0     0   0.2 0.02   2
i 10    48.000 1.500 70   7     6     6   0   0     0   0.2 0.02   2
i 10    49.500 1.500 70   3     2     6   0   0     0   0.2 0.02   2
i 10    51.000 1.500 70   1     1     7   0   0     0   0.2 0.02   2
i 10    52.500 3.000 70   15    8     6   0   0     0   0.2 0.02   2
i 10    55.500 3.000 70   7     4     6   0   0     0   0.2 0.02   2
i 10    58.500 1.500 70   12    7     6   0   0     0   0.2 0.02   2
i 10    60.000 1.500 70   7     6     6   0   0     0   0.2 0.02   2
i 10    61.500 1.500 70   14    9     6   0   0     0   0.2 0.02   2
i 10    63.000 1.500 70   1     1     7   0   0     0   0.2 0.02   2
i 10    64.500 3.000 70   15    8     6   0   0     0   0.2 0.02   2
i 10    67.500 1.500 70   7     4     6   0   0     0   0.2 0.02   2
i 10    69.000 1.500 70   12    7     6   0   0     0   0.2 0.02   2
i 10    70.500 1.500 70   14    9     6   0   0     0   0.2 0.02   2
i 10    72.000 1.500 100  7     6     6   0   0     0   0.2 0.02   2
i 10    73.500 1.500 100  3     2     6   0   0     0   0.2 0.02   2
i 10    75.000 1.500 100  1     1     7   0   0     0   0.2 0.02   2
i 10    76.500 3.000 100  15    8     6   0   0     0   0.2 0.02   2
i 10    79.500 3.000 100  7     4     6   0   0     0   0.2 0.02   2
i 10    82.500 1.500 100  12    7     6   0   0     0   0.2 0.02   2
i 10    84.000 1.500 100  7     6     6   0   0     0   0.2 0.02   2
i 10    85.500 1.500 100  14    9     6   0   0     0   0.2 0.02   2
i 10    87.000 1.500 100  1     1     7   0   0     0   0.2 0.02   2
i 10    88.500 3.000 100  15    8     6   0   0     0   0.2 0.02   2
i 10    91.500 1.500 100  7     4     6   0   0     0   0.2 0.02   2
i 10    93.000 1.500 100  12    7     6   0   0     0   0.2 0.02   2
i 10    94.500 1.500 100  14    9     6   0   0     0   0.2 0.02   2

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start  dur   loud pitch ratio oct end pitch oct pan attack bright
i 7     0.000  0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     0.500  0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     1.000  0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     1.500  0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     2.000  0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     2.500  0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     3.000  0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     3.500  0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     4.000  0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     4.500  0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     5.000  0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     5.500  0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     6.000  0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     6.500  0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     7.000  0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     7.500  0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     8.000  0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     8.500  0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     9.000  0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     9.500  0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     10.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     10.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     11.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     11.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     12.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     12.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     13.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     13.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     14.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     14.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     15.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     15.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     16.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     16.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     17.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     17.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     18.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     18.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     19.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     19.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     20.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     20.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     21.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     21.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     22.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     22.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     23.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     23.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     24.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     24.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     25.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     25.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     26.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     26.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     27.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     27.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     28.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     28.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     29.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     29.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     30.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     30.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     31.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     31.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     32.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     32.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     33.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     33.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     34.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     34.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     35.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     35.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     36.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     36.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     37.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     37.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     38.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     38.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     39.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     39.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     40.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     40.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     41.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     41.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     42.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     42.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     43.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     43.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     44.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     44.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     45.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     45.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     46.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     46.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     47.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     47.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     48.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     48.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     49.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     49.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     50.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     50.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     51.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     51.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     52.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     52.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     53.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     53.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     54.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     54.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     55.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     55.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     56.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     56.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     57.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     57.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     58.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     58.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     59.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     59.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     60.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     60.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     61.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     61.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     62.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     62.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     63.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     63.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     64.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     64.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     65.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     65.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     66.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     66.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     67.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     67.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     68.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     68.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     69.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     69.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     70.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     70.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     71.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     71.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     72.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     72.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     73.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     73.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     74.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     74.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     75.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     75.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     76.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     76.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     77.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     77.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     78.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     78.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     79.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     79.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     80.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     80.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     81.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     81.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     82.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     82.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     83.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     83.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     84.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     84.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     85.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     85.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     86.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     86.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     87.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     87.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     88.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     88.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     89.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     89.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     90.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     90.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     91.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     91.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     92.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     92.500 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     93.000 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     93.500 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     94.000 0.500 50   9     8     7   0   0     0   1   0.1    1
i 7     94.500 0.500 50   7     6     7   0   0     0   1   0.1    1
i 7     95.000 0.500 50   1     1     7   0   0     0   1   0.1    1
i 7     95.500 0.500 50   9     8     7   0   0     0   1   0.1    1

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start  dur   loud pitch ratio oct end pitch oct pan  attack bright
i 8     0.000  0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     0.500  0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     1.000  0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     1.500  0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     2.000  0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     2.500  0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     3.000  0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     3.500  0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     4.000  0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     4.500  0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     5.000  0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     5.500  0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     6.000  0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     6.500  0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     7.000  0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     7.500  0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     8.000  0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     8.500  0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     9.000  0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     9.500  0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     10.000 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     10.500 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     11.000 0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     11.500 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     12.000 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     12.500 0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     13.000 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     13.500 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     14.000 0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     14.500 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     15.000 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     15.500 0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     16.000 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     16.500 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     17.000 0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     17.500 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     18.000 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     18.500 0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     19.000 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     19.500 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     20.000 0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     20.500 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     21.000 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     21.500 0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     22.000 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     22.500 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     23.000 0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     23.500 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     24.000 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     24.500 0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     25.000 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     25.500 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     26.000 0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     26.500 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     27.000 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     27.500 0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     28.000 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     28.500 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     29.000 0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     29.500 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     30.000 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     30.500 0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     31.000 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     31.500 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     32.000 0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     32.500 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     33.000 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     33.500 0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     34.000 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     34.500 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     35.000 0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     35.500 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     36.000 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     36.500 0.500 75   14    9     6   0   0     0   -0.7 0.02   4
i 8     37.000 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     37.500 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     38.000 0.500 75   14    9     6   0   0     0   -0.7 0.02   4
i 8     38.500 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     39.000 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     39.500 0.500 75   14    9     6   0   0     0   -0.7 0.02   4
i 8     40.000 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     40.500 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     41.000 0.500 75   14    9     6   0   0     0   -0.7 0.02   4
i 8     41.500 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     42.000 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     42.500 0.500 75   14    9     6   0   0     0   -0.7 0.02   4
i 8     43.000 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     43.500 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     44.000 0.500 75   14    9     6   0   0     0   -0.7 0.02   4
i 8     44.500 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     45.000 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     45.500 0.500 75   14    9     6   0   0     0   -0.7 0.02   4
i 8     46.000 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     46.500 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     47.000 0.500 75   14    9     6   0   0     0   -0.7 0.02   4
i 8     47.500 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     48.000 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     48.500 0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     49.000 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     49.500 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     50.000 0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     50.500 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     51.000 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     51.500 0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     52.000 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     52.500 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     53.000 0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     53.500 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     54.000 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     54.500 0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     55.000 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     55.500 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     56.000 0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     56.500 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     57.000 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     57.500 0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     58.000 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     58.500 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     59.000 0.500 75   3     2     6   0   0     0   -0.7 0.02   4
i 8     59.500 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     60.000 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     60.500 0.500 75   14    9     6   0   0     0   -0.7 0.02   4
i 8     61.000 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     61.500 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     62.000 0.500 75   14    9     6   0   0     0   -0.7 0.02   4
i 8     62.500 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     63.000 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     63.500 0.500 75   14    9     6   0   0     0   -0.7 0.02   4
i 8     64.000 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     64.500 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     65.000 0.500 75   14    9     6   0   0     0   -0.7 0.02   4
i 8     65.500 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     66.000 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     66.500 0.500 75   14    9     6   0   0     0   -0.7 0.02   4
i 8     67.000 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     67.500 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     68.000 0.500 75   14    9     6   0   0     0   -0.7 0.02   4
i 8     68.500 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     69.000 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     69.500 0.500 75   14    9     6   0   0     0   -0.7 0.02   4
i 8     70.000 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     70.500 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     71.000 0.500 75   14    9     6   0   0     0   -0.7 0.02   4
i 8     71.500 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     72.000 0.500 62   1     1     6   0   0     0   -0.7 0.02   4
i 8     72.500 0.500 62   3     2     6   0   0     0   -0.7 0.02   4
i 8     73.000 0.500 62   7     6     6   0   0     0   -0.7 0.02   4
i 8     73.500 0.500 62   1     1     6   0   0     0   -0.7 0.02   4
i 8     74.000 0.500 62   3     2     6   0   0     0   -0.7 0.02   4
i 8     74.500 0.500 62   7     6     6   0   0     0   -0.7 0.02   4
i 8     75.000 0.500 62   1     1     6   0   0     0   -0.7 0.02   4
i 8     75.500 0.500 62   3     2     6   0   0     0   -0.7 0.02   4
i 8     76.000 0.500 62   7     6     6   0   0     0   -0.7 0.02   4
i 8     76.500 0.500 62   1     1     6   0   0     0   -0.7 0.02   4
i 8     77.000 0.500 62   3     2     6   0   0     0   -0.7 0.02   4
i 8     77.500 0.500 62   7     6     6   0   0     0   -0.7 0.02   4
i 8     78.000 0.500 62   1     1     6   0   0     0   -0.7 0.02   4
i 8     78.500 0.500 62   3     2     6   0   0     0   -0.7 0.02   4
i 8     79.000 0.500 62   7     6     6   0   0     0   -0.7 0.02   4
i 8     79.500 0.500 62   1     1     6   0   0     0   -0.7 0.02   4
i 8     80.000 0.500 62   3     2     6   0   0     0   -0.7 0.02   4
i 8     80.500 0.500 62   7     6     6   0   0     0   -0.7 0.02   4
i 8     81.000 0.500 62   1     1     6   0   0     0   -0.7 0.02   4
i 8     81.500 0.500 62   3     2     6   0   0     0   -0.7 0.02   4
i 8     82.000 0.500 62   7     6     6   0   0     0   -0.7 0.02   4
i 8     82.500 0.500 62   1     1     6   0   0     0   -0.7 0.02   4
i 8     83.000 0.500 62   3     2     6   0   0     0   -0.7 0.02   4
i 8     83.500 0.500 62   7     6     6   0   0     0   -0.7 0.02   4
i 8     84.000 0.500 62   1     1     6   0   0     0   -0.7 0.02   4
i 8     84.500 0.500 62   14    9     6   0   0     0   -0.7 0.02   4
i 8     85.000 0.500 62   7     6     6   0   0     0   -0.7 0.02   4
i 8     85.500 0.500 62   1     1     6   0   0     0   -0.7 0.02   4
i 8     86.000 0.500 62   14    9     6   0   0     0   -0.7 0.02   4
i 8     86.500 0.500 62   7     6     6   0   0     0   -0.7 0.02   4
i 8     87.000 0.500 62   1     1     6   0   0     0   -0.7 0.02   4
i 8     87.500 0.500 62   14    9     6   0   0     0   -0.7 0.02   4
i 8     88.000 0.500 62   7     6     6   0   0     0   -0.7 0.02   4
i 8     88.500 0.500 62   1     1     6   0   0     0   -0.7 0.02   4
i 8     89.000 0.500 62   14    9     6   0   0     0   -0.7 0.02   4
i 8     89.500 0.500 62   7     6     6   0   0     0   -0.7 0.02   4
i 8     90.000 0.500 62   1     1     6   0   0     0   -0.7 0.02   4
i 8     90.500 0.500 62   14    9     6   0   0     0   -0.7 0.02   4
i 8     91.000 0.500 62   7     6     6   0   0     0   -0.7 0.02   4
i 8     91.500 0.500 62   1     1     6   0   0     0   -0.7 0.02   4
i 8     92.000 0.500 62   14    9     6   0   0     0   -0.7 0.02   4
i 8     92.500 0.500 62   7     6     6   0   0     0   -0.7 0.02   4
i 8     93.000 0.500 62   1     1     6   0   0     0   -0.7 0.02   4
i 8     93.500 0.500 62   14    9     6   0   0     0   -0.7 0.02   4
i 8     94.000 0.500 62   7     6     6   0   0     0   -0.7 0.02   4
i 8     94.500 0.500 62   1     1     6   0   0     0   -0.7 0.02   4
i 8     95.000 0.500 62   14    9     6   0   0     0   -0.7 0.02   4
i 8     95.500 0.500 62   7     6     6   0   0     0   -0.7 0.02   4

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start  dur   loud pitch ratio oct end pitch oct pan attack bright
i 9     0.000  12.00 50   1     1     3   0   0     0   0   0      5
i 9     12.000 12.00 62   1     1     2   0   0     0   0   0      5
i 9     24.000 12.00 30   1     1     4   0   0     0   0   0      5
i 9     36.000 12.00 30   14    9     3   0   0     0   0   0      5
i 9     48.000 12.00 30   1     1     4   0   0     0   0   0      5
i 9     60.000 12.00 30   14    9     3   0   0     0   0   0      5
i 9     72.000 3.000 50   1     1     4   0   0     0   0   0      5
i 9     75.000 1.500 50   3     2     3   0   0     0   0   0      5
i 9     76.500 3.000 50   7     4     3   0   0     0   0   0      5
i 9     79.500 1.500 50   3     2     3   0   0     0   0   0      5
i 9     81.000 3.000 30   21    16    3   0   0     0   0   0      5
i 9     84.000 12.00 50   14    9     3   0   0     0   0   0      5

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start  dur   loud pitch ratio oct end pitch oct pan attack bright
i 10    0.000  0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    0.500  0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    1.000  0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    1.500  0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    2.000  0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    2.500  0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    3.000  0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    3.500  0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    4.000  0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    4.500  0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    5.000  0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    5.500  0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    6.000  0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    6.500  0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    7.000  0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    7.500  0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    8.000  0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    8.500  0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    9.000  0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    9.500  0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    10.000 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    10.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    11.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    11.500 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    12.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    12.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    13.000 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    13.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    14.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    14.500 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    15.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    15.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    16.000 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    16.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    17.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    17.500 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    18.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    18.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    19.000 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    19.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    20.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    20.500 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    21.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    21.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    22.000 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    22.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    23.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    23.500 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    24.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    24.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    25.000 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    25.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    26.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    26.500 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    27.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    27.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    28.000 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    28.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    29.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    29.500 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    30.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    30.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    31.000 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    31.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    32.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    32.500 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    33.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    33.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    34.000 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    34.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    35.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    35.500 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    36.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    36.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    37.000 0.500 62   14    9     6   0   0     0   0.2 0      2
i 10    37.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    38.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    38.500 0.500 62   14    9     6   0   0     0   0.2 0      2
i 10    39.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    39.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    40.000 0.500 62   14    9     6   0   0     0   0.2 0      2
i 10    40.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    41.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    41.500 0.500 62   14    9     6   0   0     0   0.2 0      2
i 10    42.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    42.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    43.000 0.500 62   14    9     6   0   0     0   0.2 0      2
i 10    43.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    44.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    44.500 0.500 62   14    9     6   0   0     0   0.2 0      2
i 10    45.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    45.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    46.000 0.500 62   14    9     6   0   0     0   0.2 0      2
i 10    46.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    47.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    47.500 0.500 62   14    9     6   0   0     0   0.2 0      2
i 10    48.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    48.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    49.000 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    49.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    50.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    50.500 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    51.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    51.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    52.000 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    52.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    53.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    53.500 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    54.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    54.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    55.000 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    55.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    56.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    56.500 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    57.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    57.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    58.000 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    58.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    59.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    59.500 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    60.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    60.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    61.000 0.500 62   14    9     6   0   0     0   0.2 0      2
i 10    61.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    62.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    62.500 0.500 62   14    9     6   0   0     0   0.2 0      2
i 10    63.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    63.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    64.000 0.500 62   14    9     6   0   0     0   0.2 0      2
i 10    64.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    65.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    65.500 0.500 62   14    9     6   0   0     0   0.2 0      2
i 10    66.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    66.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    67.000 0.500 62   14    9     6   0   0     0   0.2 0      2
i 10    67.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    68.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    68.500 0.500 62   14    9     6   0   0     0   0.2 0      2
i 10    69.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    69.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    70.000 0.500 62   14    9     6   0   0     0   0.2 0      2
i 10    70.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    71.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    71.500 0.500 62   14    9     6   0   0     0   0.2 0      2
i 10    72.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    72.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    73.000 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    73.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    74.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    74.500 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    75.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    75.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    76.000 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    76.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    77.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    77.500 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    78.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    78.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    79.000 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    79.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    80.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    80.500 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    81.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    81.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    82.000 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    82.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    83.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    83.500 0.500 62   3     2     6   0   0     0   0.2 0      2
i 10    84.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    84.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    85.000 0.500 62   14    9     6   0   0     0   0.2 0      2
i 10    85.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    86.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    86.500 0.500 62   14    9     6   0   0     0   0.2 0      2
i 10    87.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    87.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    88.000 0.500 62   14    9     6   0   0     0   0.2 0      2
i 10    88.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    89.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    89.500 0.500 62   14    9     6   0   0     0   0.2 0      2
i 10    90.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    90.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    91.000 0.500 62   14    9     6   0   0     0   0.2 0      2
i 10    91.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    92.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    92.500 0.500 62   14    9     6   0   0     0   0.2 0      2
i 10    93.000 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    93.500 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    94.000 0.500 62   14    9     6   0   0     0   0.2 0      2
i 10    94.500 0.500 62   1     1     6   0   0     0   0.2 0      2
i 10    95.000 0.500 62   9     8     6   0   0     0   0.2 0      2
i 10    95.500 0.500 62   14    9     6   0   0     0   0.2 0      2

; 1   2         3    4    5    6    7    8    9    10   11
; instr start  dur   loud pitch ratio oct end pitch oct pan
i 12    12.000 12.00 150  1     1     3   0   0     0   0
i 12    12.000 12.00 100  1     1     4   0   0     0   0

; SECTION 6B -- MEASURE 296

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start   dur   loud pitch ratio oct end pitch oct pan  attack bright
i 3     96.000  1.000 62   7     6     6   0   0     0   -0.2 0.03   5
i 3     97.000  1.500 62   49    36    6   0   0     0   -0.2 0.03   5
i 3     99.000  1.500 62   1     1     7   0   0     0   -0.2 0.03   5
i 3     100.500 3.000 62   15    8     6   0   0     0   -0.2 0.03   5
i 3     103.500 3.000 62   7     4     6   0   0     0   -0.2 0.03   5
i 3     106.500 1.500 62   12    7     6   0   0     0   -0.2 0.03   5
i 3     108.000 1.500 62   7     6     6   0   0     0   -0.2 0.03   5
i 3     109.500 1.500 62   49    36    6   0   0     0   -0.2 0.03   5
i 3     111.000 1.500 62   49    48    7   0   0     0   -0.2 0.03   5
i 3     112.500 3.000 62   1     1     7   0   0     0   -0.2 0.03   5
i 3     115.500 1.500 62   15    8     6   0   0     0   -0.2 0.03   5
i 3     117.000 1.500 62   9     8     7   0   0     0   1    0.03   5
i 3     118.500 1.000 62   49    48    7   0   0     0   0.3  0.03   5
i 3     119.500 1.000 62   1     1     7   0   0     0   -0.3 0.03   5
i 3     120.500 1.500 62   7     6     6   0   0     0   -0.2 0.03   5
i 3     122.000 1.500 62   49    36    6   0   0     0   -0.2 0.03   5
i 3     123.500 1.500 62   9     8     7   0   0     0   -0.2 0.03   5
i 3     125.000 3.000 62   49    48    7   0   0     0   -0.2 0.03   5
i 3     128.000 1.000 62   1     1     7   0   0     0   -0.2 0.03   5
i 3     129.000 1.000 62   3     2     6   0   0     0   -0.2 0.03   5
i 3     129.000 1.000 62   49    36    4   0   0     0   -0.2 0.03   5
i 3     129.000 1.000 62   49    36    5   0   0     0   -0.2 0.03   5
i 3     130.000 1.000 62   7     4     6   0   0     0   -0.2 0.03   5
i 3     131.000 1.500 62   9     7     7   0   0     0   1    0.03   5
i 3     132.500 1.500 62   9     8     7   0   0     0   0.5  0.03   5
i 3     134.000 1.500 62   49    48    7   0   0     0   0    0.03   5
i 3     135.500 1.000 62   1     1     7   0   0     0   -0.5 0.03   5
i 3     136.500 1.500 62   49    36    6   0   0     0   -0.2 0.03   5
i 3     138.000 1.500 62   7     4     6   0   0     0   -0.2 0.03   5
i 3     139.500 1.500 62   7     6     7   0   0     0   -0.2 0.03   5
i 3     141.000 3.000 62   9     8     7   0   0     0   -0.2 0.03   5
i 3     144.000 3.000 62   49    48    7   0   0     0   -0.2 0.03   5
i 3     147.000 1.500 62   1     1     7   0   0     0   -0.2 0.03   5
i 3     148.500 1.500 62   15    8     6   0   0     0   -0.2 0.03   5
i 3     150.000 1.500 62   7     4     6   0   0     0   -0.2 0.03   5
i 3     151.500 1.000 62   3     2     6   0   0     0   -0.2 0.03   5
i 3     152.500 1.000 62   7     4     6   0   0     0   -0.2 0.03   5
i 3     153.500 1.500 62   9     7     7   0   0     0   1    0.03   5
i 3     155.000 1.500 62   7     6     7   0   0     0   0.3  0.03   5
i 3     156.500 1.000 62   9     8     7   0   0     0   -0.3 0.03   5
i 3     157.500 1.500 62   9     7     7   0   0     0   1    0.03   5
i 3     159.000 1.500 62   7     6     7   0   0     0   0.5  0.03   5
i 3     160.500 1.000 62   9     8     7   0   0     0   0    0.03   5
i 3     161.500 1.000 62   49    48    7   0   0     0   -0.5 0.03   5
i 3     162.500 1.500 62   9     7     7   0   0     0   1    0.03   5
i 3     164.000 1.500 62   7     6     7   0   0     0   0.6  0.03   5
i 3     165.500 1.500 62   9     8     7   0   0     0   0.2  0.03   5
i 3     167.000 1.000 62   49    48    7   0   0     0   -0.2 0.03   5
i 3     168.000 0.900 62   1     1     7   0   0     0   -0.6 0.03   5
i 3     169.000 1.500 62   9     7     7   0   0     0   1    0.03   5
i 3     169.000 1.500 62   9     7     8   0   0     0   1    0.03   5
i 3     170.500 1.500 50   7     6     7   0   0     0   0.6  0.03   5
i 3     170.500 1.500 50   7     6     8   0   0     0   0.6  0.03   5
i 3     172.000 1.500 50   9     8     7   0   0     0   0.2  0.03   5
i 3     172.000 1.500 50   9     8     8   0   0     0   0.2  0.03   5
i 3     173.500 1.500 50   49    48    7   0   0     0   -0.2 0.03   5
i 3     173.500 1.500 50   49    48    8   0   0     0   -0.2 0.03   5
i 3     175.000 1.500 50   1     1     7   0   0     0   -0.6 0.03   5
i 3     175.000 1.500 50   1     1     8   0   0     0   -0.6 0.03   5

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start   dur   loud pitch ratio oct end pitch oct pan  attack bright
i 9     96.000  0.500 48   49    36    6   0   0     0   1    0      5
i 9     96.000  0.500 48   1     1     7   0   0     0   1    0      5
i 9     96.000  0.500 48   9     8     7   0   0     0   1    0      5
i 9     96.000  0.500 48   7     6     7   0   0     0   1    0      5
i 9     96.000  0.500 48   49    36    7   0   0     0   1    0      5
i 9     97.500  0.500 48   14    9     6   0   0     0   -1   0      5
i 9     97.500  0.500 48   1     1     7   0   0     0   -1   0      5
i 9     97.500  0.500 48   9     8     7   0   0     0   -1   0      5
i 9     97.500  0.500 48   7     6     7   0   0     0   -1   0      5
i 9     97.500  0.500 48   14    9     7   0   0     0   -1   0      5
i 9     98.500  0.500 48   49    36    6   0   0     0   1    0      5
i 9     98.500  0.500 48   1     1     7   0   0     0   1    0      5
i 9     98.500  0.500 48   9     8     7   0   0     0   1    0      5
i 9     98.500  0.500 48   7     6     7   0   0     0   1    0      5
i 9     98.500  0.500 48   49    36    7   0   0     0   1    0      5
i 9     100.000 0.500 48   14    9     6   0   0     0   -1   0      5
i 9     100.000 0.500 48   1     1     7   0   0     0   -1   0      5
i 9     100.000 0.500 48   9     8     7   0   0     0   -1   0      5
i 9     100.000 0.500 48   7     6     7   0   0     0   -1   0      5
i 9     100.000 0.500 48   14    9     7   0   0     0   -1   0      5
i 9     101.000 0.500 48   49    36    6   0   0     0   1    0      5
i 9     101.000 0.500 48   1     1     7   0   0     0   1    0      5
i 9     101.000 0.500 48   9     8     7   0   0     0   1    0      5
i 9     101.000 0.500 48   7     6     7   0   0     0   1    0      5
i 9     101.000 0.500 48   49    36    7   0   0     0   1    0      5
i 9     106.500 0.500 48   49    36    6   0   0     0   1    0      5
i 9     106.500 0.500 48   1     1     7   0   0     0   1    0      5
i 9     106.500 0.500 48   9     8     7   0   0     0   1    0      5
i 9     106.500 0.500 48   7     6     7   0   0     0   1    0      5
i 9     106.500 0.500 48   49    36    7   0   0     0   1    0      5
i 9     108.000 0.500 48   14    9     6   0   0     0   -1   0      5
i 9     108.000 0.500 48   1     1     7   0   0     0   -1   0      5
i 9     108.000 0.500 48   9     8     7   0   0     0   -1   0      5
i 9     108.000 0.500 48   7     6     7   0   0     0   -1   0      5
i 9     108.000 0.500 48   14    9     7   0   0     0   -1   0      5
i 9     109.000 0.500 48   49    36    6   0   0     0   1    0      5
i 9     109.000 0.500 48   1     1     7   0   0     0   1    0      5
i 9     109.000 0.500 48   9     8     7   0   0     0   1    0      5
i 9     109.000 0.500 48   7     6     7   0   0     0   1    0      5
i 9     109.000 0.500 48   49    36    7   0   0     0   1    0      5
i 9     110.500 0.500 48   12    7     6   0   0     0   -1   0      6
i 9     110.500 0.500 48   1     1     7   0   0     0   -1   0      6
i 9     110.500 0.500 48   9     8     7   0   0     0   -1   0      6
i 9     110.500 0.500 48   7     6     7   0   0     0   -1   0      6
i 9     110.500 0.500 48   12    7     7   0   0     0   -1   0      6
i 9     111.500 0.500 48   49    36    6   0   0     0   1    0      6
i 9     111.500 0.500 48   1     1     7   0   0     0   1    0      6
i 9     111.500 0.500 48   9     8     7   0   0     0   1    0      6
i 9     111.500 0.500 48   7     6     7   0   0     0   1    0      6
i 9     111.500 0.500 48   49    36    7   0   0     0   1    0      6
i 9     112.500 0.500 48   49    36    6   0   0     0   1    0      6
i 9     112.500 0.500 48   1     1     7   0   0     0   1    0      6
i 9     112.500 0.500 48   9     8     7   0   0     0   1    0      6
i 9     112.500 0.500 48   7     6     7   0   0     0   1    0      6
i 9     112.500 0.500 48   49    36    7   0   0     0   1    0      6
i 9     114.000 0.500 48   12    7     6   0   0     0   -1   0      6
i 9     114.000 0.500 48   1     1     7   0   0     0   -1   0      6
i 9     114.000 0.500 48   9     8     7   0   0     0   -1   0      6
i 9     114.000 0.500 48   7     6     7   0   0     0   -1   0      6
i 9     114.000 0.500 48   12    7     7   0   0     0   -1   0      6
i 9     115.000 0.500 48   49    36    6   0   0     0   0    0      6
i 9     115.000 0.500 48   1     1     7   0   0     0   0    0      6
i 9     115.000 0.500 48   9     8     7   0   0     0   0    0      6
i 9     115.000 0.500 48   7     6     7   0   0     0   0    0      6
i 9     115.000 0.500 48   49    36    7   0   0     0   0    0      6
i 9     116.000 0.500 48   21    16    6   0   0     0   1    0      6
i 9     116.000 0.500 48   1     1     7   0   0     0   1    0      6
i 9     116.000 0.500 48   9     8     7   0   0     0   1    0      6
i 9     116.000 0.500 48   7     6     7   0   0     0   1    0      6
i 9     116.000 0.500 48   21    16    7   0   0     0   1    0      6
i 9     125.000 0.500 48   49    36    6   0   0     0   1    0      7
i 9     125.000 0.500 48   1     1     7   0   0     0   1    0      7
i 9     125.000 0.500 48   9     8     7   0   0     0   1    0      7
i 9     125.000 0.500 48   9     7     7   0   0     0   1    0      7
i 9     125.000 0.500 48   49    36    7   0   0     0   1    0      7
i 9     126.500 0.500 48   12    7     6   0   0     0   -1   0      7
i 9     126.500 0.500 48   1     1     7   0   0     0   -1   0      7
i 9     126.500 0.500 48   9     8     7   0   0     0   -1   0      7
i 9     126.500 0.500 48   21    16    7   0   0     0   -1   0      7
i 9     126.500 0.500 48   12    7     7   0   0     0   -1   0      7
i 9     127.500 0.500 48   49    36    6   0   0     0   1    0      7
i 9     127.500 0.500 48   1     1     7   0   0     0   1    0      7
i 9     127.500 0.500 48   9     8     7   0   0     0   1    0      7
i 9     127.500 0.500 48   9     7     7   0   0     0   1    0      7
i 9     127.500 0.500 48   49    36    7   0   0     0   1    0      7
i 9     130.000 1.000 72   7     4     6   0   0     0   1    0      7
i 9     130.000 1.000 72   7     4     7   0   0     0   1    0      7
i 9     131.000 1.500 72   7     6     7   0   0     0   1    0      7
i 9     131.000 1.500 72   7     6     6   0   0     0   1    0      7
i 9     132.500 1.500 72   9     8     7   0   0     0   0.5  0      7
i 9     132.500 1.500 72   9     8     6   0   0     0   0.5  0      7
i 9     134.000 1.500 72   49    48    7   0   0     0   0    0      7
i 9     134.000 1.500 72   49    48    6   0   0     0   0    0      7
i 9     135.500 1.000 72   1     1     7   0   0     0   -0.5 0      7
i 9     135.500 1.000 72   1     1     6   0   0     0   -0.5 0      7
i 9     136.500 0.500 48   49    36    6   0   0     0   1    0      7
i 9     136.500 0.500 48   1     1     7   0   0     0   1    0      7
i 9     136.500 0.500 48   9     8     7   0   0     0   1    0      7
i 9     136.500 0.500 48   9     7     7   0   0     0   1    0      7
i 9     136.500 0.500 48   49    36    7   0   0     0   1    0      7
i 9     138.000 0.500 48   12    7     6   0   0     0   -1   0      8
i 9     138.000 0.500 48   1     1     7   0   0     0   -1   0      8
i 9     138.000 0.500 48   9     8     7   0   0     0   -1   0      8
i 9     138.000 0.500 48   9     7     7   0   0     0   -1   0      8
i 9     138.000 0.500 48   12    7     7   0   0     0   -1   0      8
i 9     139.000 0.500 48   49    36    6   0   0     0   1    0      8
i 9     139.000 0.500 48   1     1     7   0   0     0   1    0      8
i 9     139.000 0.500 48   9     8     7   0   0     0   1    0      8
i 9     139.000 0.500 48   9     7     7   0   0     0   1    0      8
i 9     139.000 0.500 48   49    36    7   0   0     0   1    0      8
i 9     140.500 0.500 48   7     4     6   0   0     0   -1   0      8
i 9     140.500 0.500 48   1     1     7   0   0     0   -1   0      8
i 9     140.500 0.500 48   9     8     7   0   0     0   -1   0      8
i 9     140.500 0.500 48   9     7     7   0   0     0   -1   0      8
i 9     140.500 0.500 48   7     4     7   0   0     0   -1   0      8
i 9     141.500 0.500 48   49    36    6   0   0     0   1    0      8
i 9     141.500 0.500 48   1     1     7   0   0     0   1    0      8
i 9     141.500 0.500 48   9     8     7   0   0     0   1    0      8
i 9     141.500 0.500 48   9     7     7   0   0     0   1    0      8
i 9     141.500 0.500 48   49    36    7   0   0     0   1    0      8
i 9     142.500 0.500 48   49    36    6   0   0     0   1    0      8
i 9     142.500 0.500 48   1     1     7   0   0     0   1    0      8
i 9     142.500 0.500 48   9     8     7   0   0     0   1    0      8
i 9     142.500 0.500 48   9     7     7   0   0     0   1    0      8
i 9     142.500 0.500 48   49    36    7   0   0     0   1    0      8
i 9     144.000 0.500 48   7     4     6   0   0     0   -1   0      8
i 9     144.000 0.500 48   1     1     7   0   0     0   -1   0      8
i 9     144.000 0.500 48   9     8     7   0   0     0   -1   0      8
i 9     144.000 0.500 48   9     7     7   0   0     0   -1   0      8
i 9     144.000 0.500 48   7     4     7   0   0     0   -1   0      8
i 9     145.000 0.500 48   49    36    6   0   0     0   1    0      8
i 9     145.000 0.500 48   1     1     7   0   0     0   1    0      8
i 9     145.000 0.500 48   9     8     7   0   0     0   1    0      8
i 9     145.000 0.500 48   9     7     7   0   0     0   1    0      8
i 9     145.000 0.500 48   49    36    7   0   0     0   1    0      8
i 9     146.500 0.500 48   7     4     6   0   0     0   -1   0      8
i 9     146.500 0.500 48   1     1     7   0   0     0   -1   0      8
i 9     146.500 0.500 48   9     8     7   0   0     0   -1   0      8
i 9     146.500 0.500 48   9     7     7   0   0     0   -1   0      8
i 9     146.500 0.500 48   7     4     7   0   0     0   -1   0      8
i 9     147.500 0.500 48   49    36    6   0   0     0   1    0      8
i 9     147.500 0.500 48   1     1     7   0   0     0   1    0      8
i 9     147.500 0.500 48   9     8     7   0   0     0   1    0      8
i 9     147.500 0.500 48   9     7     7   0   0     0   1    0      8
i 9     147.500 0.500 48   49    36    7   0   0     0   1    0      8
i 9     149.000 0.500 48   7     4     6   0   0     0   -1   0      8
i 9     149.000 0.500 48   1     1     7   0   0     0   -1   0      8
i 9     149.000 0.500 48   9     8     7   0   0     0   -1   0      8
i 9     149.000 0.500 48   9     7     7   0   0     0   -1   0      8
i 9     149.000 0.500 48   7     4     7   0   0     0   -1   0      8
i 9     150.000 0.500 48   49    36    6   0   0     0   1    0      8
i 9     150.000 0.500 48   1     1     7   0   0     0   1    0      8
i 9     150.000 0.500 48   9     8     7   0   0     0   1    0      8
i 9     150.000 0.500 48   9     7     7   0   0     0   1    0      8
i 9     150.000 0.500 48   49    36    7   0   0     0   1    0      8
; I9  151.500   1.000     72   49   36   7    0    0    0    1    0    8
; I9  152.500   1.000     72   7    4    7    0    0    0    1    0    8

; 1   2         3    4    5    6    7    8    9    10   11   12   13   14
;   instr  start dur loud pitch ratio oct end      pitch oct startpan endpan depth peak
i 5 167.00 13.00 120 9    8     7     1   0.902339 7     -1  1        4      1     9.0
i 5 172.00 8.00  120 9    8     7     1   0.902339 7     -1  1        4      1     4.5

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start   dur   loud pitch ratio oct end pitch oct pan  attack bright
i 7     96.000  0.500 62   49    36    7   0   0     0   1    0.1    2
i 7     96.500  0.500 62   1     1     7   0   0     0   1    0.1    2
i 7     97.000  0.500 62   9     8     7   0   0     0   1    0.1    2
i 7     97.500  0.500 62   14    9     7   0   0     0   1    0.1    2
i 7     98.000  0.500 62   1     1     7   0   0     0   1    0.1    2
i 7     98.500  0.500 62   49    36    7   0   0     0   1    0.1    2
i 7     99.000  0.500 62   1     1     7   0   0     0   1    0.1    2
i 7     99.500  0.500 62   9     8     7   0   0     0   1    0.1    2
i 7     100.000 0.500 62   49    36    7   0   0     0   1    0.1    2
i 7     100.500 0.500 62   1     1     7   0   0     0   1    0.1    2
i 7     101.000 0.500 62   14    9     7   0   0     0   1    0.1    2
i 7     101.500 0.500 62   1     1     7   0   0     0   1    0.1    2
i 7     102.000 0.500 62   49    36    7   0   0     0   1    0.1    2
i 7     102.500 0.500 62   1     1     7   0   0     0   1    0.1    2
i 7     103.000 0.500 62   9     8     7   0   0     0   1    0.1    2
i 7     103.500 0.500 62   49    36    7   0   0     0   1    0.1    2
i 7     104.000 0.500 62   1     1     7   0   0     0   1    0.1    2
i 7     104.500 0.500 62   9     8     7   0   0     0   1    0.1    2
i 7     105.000 0.500 62   49    36    7   0   0     0   1    0.1    2
i 7     105.500 0.500 62   1     1     7   0   0     0   1    0.1    2
i 7     106.000 0.500 62   9     8     7   0   0     0   1    0.1    2
i 7     106.500 0.500 62   49    36    7   0   0     0   1    0.1    2
i 7     107.000 0.500 62   1     1     7   0   0     0   1    0.1    2
i 7     107.500 0.500 62   12    7     7   0   0     0   1    0.1    2
i 7     108.000 0.500 62   1     1     8   0   0     0   1    0.1    2
i 7     108.500 0.500 62   1     1     7   0   0     0   1    0.1    2
i 7     109.000 0.500 62   49    36    7   0   0     0   1    0.1    2
i 7     109.500 0.500 62   1     1     7   0   0     0   1    0.1    2
i 7     110.000 0.500 62   12    7     7   0   0     0   1    0.1    2
i 7     110.500 0.500 62   1     1     8   0   0     0   1    0.1    2
i 7     111.000 0.500 62   1     1     7   0   0     0   1    0.1    2
i 7     111.500 0.500 62   12    7     7   0   0     0   1    0.1    2
i 7     112.000 0.500 62   1     1     7   0   0     0   1    0.1    2
i 7     112.500 0.500 62   49    36    7   0   0     0   1    0.1    2
i 7     113.000 0.500 62   1     1     7   0   0     0   1    0.1    2
i 7     113.500 0.500 62   12    7     7   0   0     0   1    0.1    2
i 7     114.000 0.500 62   1     1     8   0   0     0   1    0.1    3
i 7     114.500 0.500 62   1     1     7   0   0     0   1    0.1    3
i 7     115.000 0.500 62   12    7     7   0   0     0   1    0.1    3
i 7     115.500 0.500 62   1     1     7   0   0     0   1    0.1    3
i 7     116.000 0.500 62   49    36    7   0   0     0   1    0.1    3
i 7     116.500 0.500 62   1     1     7   0   0     0   1    0.1    3
i 7     117.000 0.500 62   49    36    7   0   0     0   1    0.1    3
i 7     117.500 0.500 62   1     1     7   0   0     0   1    0.1    3
i 7     118.000 0.500 62   12    7     7   0   0     0   1    0.1    3
i 7     118.500 0.500 62   49    36    7   0   0     0   1    0.1    3
i 7     119.000 0.500 62   1     1     7   0   0     0   1    0.1    3
i 7     119.500 0.500 62   49    36    7   0   0     0   1    0.1    3
i 7     120.000 0.500 62   1     1     7   0   0     0   1    0.1    3
i 7     120.500 0.500 62   49    36    7   0   0     0   1    0.1    3
i 7     121.000 0.500 62   1     1     7   0   0     0   1    0.1    3
i 7     121.500 0.500 62   12    7     7   0   0     0   1    0.1    3
i 7     122.000 0.500 62   49    36    7   0   0     0   1    0.1    3
i 7     122.500 0.500 62   1     1     7   0   0     0   1    0.1    3
i 7     123.000 0.500 62   12    7     7   0   0     0   1    0.1    3
i 7     123.500 0.500 62   49    36    7   0   0     0   1    0.1    3
i 7     124.000 0.500 62   1     1     7   0   0     0   1    0.1    3
i 7     124.500 0.500 62   12    7     7   0   0     0   1    0.1    3
i 7     125.000 0.500 62   49    36    7   0   0     0   1    0.1    3
i 7     125.500 0.500 62   1     1     7   0   0     0   1    0.1    3
i 7     126.000 0.500 62   12    7     7   0   0     0   1    0.1    3
i 7     126.500 0.500 62   1     1     8   0   0     0   1    0.1    3
i 7     127.000 0.500 62   1     1     7   0   0     0   1    0.1    3
i 7     127.500 0.500 62   49    36    7   0   0     0   1    0.1    3
i 7     128.000 0.500 62   1     1     7   0   0     0   1    0.1    3
i 7     128.500 0.500 62   12    7     7   0   0     0   1    0.1    3
i 7     129.000 0.500 62   1     1     8   0   0     0   1    0.1    3
i 7     129.500 0.500 62   1     1     7   0   0     0   1    0.1    3
i 7     130.000 0.500 62   12    7     7   0   0     0   1    0.1    3
i 7     130.500 0.500 62   1     1     7   0   0     0   1    0.1    3
i 7     131.000 0.500 62   49    36    7   0   0     0   1    0.1    3
i 7     131.500 0.500 62   1     1     7   0   0     0   1    0.1    3
i 7     132.000 0.500 62   12    7     7   0   0     0   1    0.1    3
i 7     132.500 0.500 62   49    36    7   0   0     0   1    0.1    3
i 7     133.000 0.500 62   1     1     7   0   0     0   1    0.1    4
i 7     133.500 0.500 62   12    7     7   0   0     0   1    0.1    4
i 7     134.000 0.500 62   49    36    7   0   0     0   1    0.1    4
i 7     134.500 0.500 62   1     1     7   0   0     0   1    0.1    4
i 7     135.000 0.500 62   12    7     7   0   0     0   1    0.1    4
i 7     135.500 0.500 62   1     1     7   0   0     0   1    0.1    4
i 7     136.000 0.500 62   49    36    7   0   0     0   1    0.1    4
i 7     136.500 0.500 62   49    36    7   0   0     0   1    0.1    4
i 7     137.000 0.500 62   1     1     7   0   0     0   1    0.1    4
i 7     137.500 0.500 62   12    7     7   0   0     0   1    0.1    4
i 7     138.000 0.500 62   1     1     8   0   0     0   1    0.1    4
i 7     138.500 0.500 62   1     1     7   0   0     0   1    0.1    4
i 7     139.000 0.500 62   49    36    7   0   0     0   1    0.1    4
i 7     139.500 0.500 62   1     1     7   0   0     0   1    0.1    4
i 7     140.000 0.500 62   12    7     7   0   0     0   1    0.1    4
i 7     140.500 0.500 62   1     1     8   0   0     0   1    0.1    4
i 7     141.000 0.500 62   1     1     7   0   0     0   1    0.1    4
i 7     141.500 0.500 62   12    7     7   0   0     0   1    0.1    4
i 7     142.000 0.500 62   1     1     7   0   0     0   1    0.1    4
i 7     142.500 0.500 62   49    36    7   0   0     0   1    0.1    4
i 7     142.500 0.750 62   9     7     5   0   0     0   1    0.1    4
i 7     143.000 0.500 62   1     1     7   0   0     0   1    0.1    4
i 7     143.250 0.750 62   21    16    5   0   0     0   1    0.1    4
i 7     143.500 0.500 62   12    7     7   0   0     0   1    0.1    4
i 7     144.000 0.500 62   1     1     8   0   0     0   1    0.1    4
i 7     144.000 1.000 62   9     7     5   0   0     0   1    0.1    4
i 7     144.500 0.500 62   1     1     7   0   0     0   1    0.1    4
i 7     145.000 0.500 62   49    36    7   0   0     0   1    0.1    4
i 7     145.000 0.750 62   9     7     5   0   0     0   1    0.1    4
i 7     145.500 0.500 62   1     1     7   0   0     0   1    0.1    4
i 7     145.750 0.750 62   21    16    5   0   0     0   1    0.1    4
i 7     146.000 0.500 62   7     4     7   0   0     0   1    0.1    4
i 7     146.500 0.500 62   1     1     8   0   0     0   1    0.1    4
i 7     146.500 1.000 62   9     7     5   0   0     0   1    0.1    4
i 7     147.000 0.500 62   1     1     7   0   0     0   1    0.1    4
i 7     147.500 0.500 62   49    36    7   0   0     0   1    0.1    4
i 7     147.500 0.750 62   9     7     5   0   0     0   1    0.1    4
i 7     148.000 0.500 62   1     1     7   0   0     0   1    0.1    4
i 7     148.250 0.750 62   21    16    5   0   0     0   1    0.1    4
i 7     148.500 0.500 62   7     4     7   0   0     0   1    0.1    4
i 7     149.000 0.500 62   1     1     8   0   0     0   1    0.1    4
i 7     149.000 1.000 62   9     7     5   0   0     0   1    0.1    4
i 7     149.500 0.500 62   1     1     7   0   0     0   1    0.1    4
i 7     150.000 0.500 62   49    36    7   0   0     0   1    0.1    5
i 7     150.000 0.750 62   9     7     5   0   0     0   1    0.1    5
i 7     150.500 0.500 62   1     1     7   0   0     0   1    0.1    5
i 7     150.750 0.750 62   21    16    5   0   0     0   1    0.1    5
i 7     151.000 0.500 62   7     4     7   0   0     0   1    0.1    5
i 7     151.500 0.500 62   1     1     8   0   0     0   1    0.1    5
i 7     151.500 1.000 63   9     7     5   0   0     0   1    0.1    5
i 7     152.000 0.500 63   1     1     7   0   0     0   1    0.1    5
i 7     152.500 0.500 64   7     4     7   0   0     0   1    0.1    5
i 7     153.000 0.500 64   1     1     7   0   0     0   1    0.1    5
i 7     153.500 0.500 65   49    36    7   0   0     0   1    0.1    5
i 7     153.500 0.750 65   9     7     5   0   0     0   1    0.1    5
i 7     154.000 0.500 66   1     1     7   0   0     0   1    0.1    5
i 7     154.250 0.750 66   49    36    5   0   0     0   1    0.1    5
i 7     154.500 0.500 67   7     4     7   0   0     0   1    0.1    5
i 7     155.000 0.500 67   49    36    7   0   0     0   1    0.1    5
i 7     155.000 0.750 68   9     7     5   0   0     0   1    0.1    5
i 7     155.500 0.500 68   1     1     7   0   0     0   1    0.1    5
i 7     155.750 0.750 69   49    36    5   0   0     0   1    0.1    5
i 7     156.000 0.500 69   7     4     7   0   0     0   1    0.1    5
i 7     156.500 0.500 70   49    36    7   0   0     0   1    0.1    5
i 7     156.500 1.000 70   9     7     5   0   0     0   1    0.1    5
i 7     157.000 0.500 71   1     1     7   0   0     0   1    0.1    5
i 7     157.500 0.500 71   49    36    7   0   0     0   1    0.1    5
i 7     157.500 0.750 72   21    16    5   0   0     0   1    0.1    5
i 7     158.000 0.500 72   1     1     7   0   0     0   1    0.1    5
i 7     158.250 0.750 73   49    36    5   0   0     0   1    0.1    5
i 7     158.500 0.500 73   7     4     7   0   0     0   1    0.1    5
i 7     159.000 0.500 74   49    36    7   0   0     0   1    0.1    5
i 7     159.000 0.750 74   21    16    5   0   0     0   1    0.1    5
i 7     159.500 0.500 75   1     1     7   0   0     0   1    0.1    5
i 7     159.750 0.750 75   49    36    5   0   0     0   1    0.1    5
i 7     160.000 0.500 76   7     4     7   0   0     0   1    0.1    5
i 7     160.500 0.500 76   49    36    7   0   0     0   1    0.1    5
i 7     160.500 1.000 77   21    16    5   0   0     0   1    0.1    5
i 7     161.000 0.500 77   7     4     7   0   0     0   1    0.1    5
i 7     161.500 0.500 78   49    36    7   0   0     0   1    0.1    5
i 7     161.500 1.000 78   49    36    5   0   0     0   1    0.1    5
i 7     162.000 0.500 79   7     4     7   0   0     0   1    0.1    5
i 7     162.500 0.500 79   49    36    7   0   0     0   1    0.1    5
i 7     162.500 0.750 80   21    16    5   0   0     0   1    0.1    5
i 7     163.000 0.500 80   1     1     7   0   0     0   1    0.1    5
i 7     163.250 0.750 81   49    36    5   0   0     0   1    0.1    5
i 7     163.500 0.500 81   7     4     7   0   0     0   1    0.1    5
i 7     164.000 0.500 82   49    36    7   0   0     0   1    0.1    5
i 7     164.000 0.750 82   21    16    5   0   0     0   1    0.1    5
i 7     164.500 0.500 83   1     1     7   0   0     0   1    0.1    5
i 7     164.750 0.750 83   49    36    5   0   0     0   1    0.1    5
i 7     165.000 0.500 84   7     4     7   0   0     0   1    0.1    5
i 7     165.500 0.500 84   49    36    7   0   0     0   1    0.1    5
i 7     165.500 0.750 85   21    16    5   0   0     0   1    0.1    5
i 7     166.000 0.500 85   1     1     7   0   0     0   1    0.1    5
i 7     166.250 0.750 86   49    36    5   0   0     0   1    0.1    5
i 7     166.500 0.500 86   7     4     7   0   0     0   1    0.1    5
i 7     167.000 0.500 87   49    36    7   0   0     0   1    0.1    5
i 7     167.000 1.000 87   21    16    5   0   0     0   1    0.1    5
i 7     167.500 0.500 88   7     4     7   0   0     0   1    0.1    5
i 7     168.000 0.500 88   49    36    7   0   0     0   1    0.1    5
i 7     168.000 1.000 89   49    36    5   0   0     0   1    0.1    5
i 7     168.500 0.400 89   7     4     7   0   0     0   1    0.1    5
i 7     169.000 1.500 90   9     7     6   0   0     0   1    0.1    5
i 7     169.000 1.500 90   9     7     7   0   0     0   1    0.1    5
i 7     170.500 1.500 70   7     6     6   0   0     0   0.6  0.02   5
i 7     170.500 1.500 70   7     6     7   0   0     0   0.6  0.02   5
i 7     172.000 1.500 70   9     8     6   0   0     0   0.2  0.02   5
i 7     172.000 1.500 70   9     8     7   0   0     0   0.2  0.02   5
i 7     173.500 1.500 70   49    48    6   0   0     0   -0.2 0.02   5
i 7     173.500 1.500 70   49    48    7   0   0     0   -0.2 0.02   5
i 7     175.000 1.500 70   1     1     6   0   0     0   -0.6 0.02   5
i 7     175.000 1.500 70   1     1     7   0   0     0   -0.6 0.02   5

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start   dur   loud pitch ratio oct end pitch oct pan  attack bright
i 8     96.000  0.500 63   1     1     6   0   0     0   -0.8 0.02   3
i 8     96.500  0.500 63   49    36    6   0   0     0   -0.8 0.02   3
i 8     97.000  0.500 63   7     6     6   0   0     0   -0.8 0.02   3
i 8     97.500  0.500 63   1     1     6   0   0     0   -0.8 0.02   3
i 8     98.000  0.500 64   7     6     6   0   0     0   -0.8 0.02   3
i 8     98.500  0.500 64   1     1     6   0   0     0   -0.8 0.02   3
i 8     99.000  0.500 64   49    36    6   0   0     0   -0.8 0.02   3
i 8     99.500  0.500 64   7     6     6   0   0     0   -0.8 0.02   3
i 8     100.000 0.500 65   1     1     6   0   0     0   -0.8 0.02   3
i 8     100.500 0.500 65   7     6     6   0   0     0   -0.8 0.02   3
i 8     101.000 0.500 65   1     1     6   0   0     0   -0.8 0.02   3
i 8     101.500 0.500 65   7     6     6   0   0     0   -0.8 0.02   3
i 8     102.000 0.500 66   1     1     5   0   0     0   -0.8 0.02   3
i 8     102.500 0.500 66   49    36    6   0   0     0   -0.8 0.02   3
i 8     103.000 0.500 66   7     6     6   0   0     0   -0.8 0.02   3
i 8     103.500 0.500 66   1     1     5   0   0     0   -0.8 0.02   3
i 8     104.000 0.500 67   49    36    6   0   0     0   -0.8 0.02   3
i 8     104.500 0.500 67   7     6     6   0   0     0   -0.8 0.02   3
i 8     105.000 0.500 67   1     1     5   0   0     0   -0.8 0.02   3
i 8     105.500 0.500 67   49    36    6   0   0     0   -0.8 0.02   3
i 8     106.000 0.500 68   7     6     6   0   0     0   -0.8 0.02   3
i 8     106.500 0.500 68   1     1     5   0   0     0   -0.8 0.02   3
i 8     107.000 0.500 68   7     6     6   0   0     0   -0.8 0.02   3
i 8     107.500 0.500 68   9     8     7   0   0     0   -0.8 0.02   3
i 8     108.000 0.500 69   1     1     5   0   0     0   -0.8 0.02   3
i 8     108.500 0.500 69   7     6     6   0   0     0   -0.8 0.02   3
i 8     109.000 0.500 69   1     1     5   0   0     0   -0.8 0.02   3
i 8     109.500 0.500 69   7     6     6   0   0     0   -0.8 0.02   3
i 8     110.000 0.500 70   9     8     7   0   0     0   -0.8 0.02   3
i 8     110.500 0.500 70   1     1     5   0   0     0   -0.8 0.02   3
i 8     111.000 0.500 70   7     6     6   0   0     0   -0.8 0.02   3
i 8     111.500 0.500 70   1     1     5   0   0     0   -0.8 0.02   3
i 8     112.000 0.500 71   7     6     6   0   0     0   -0.8 0.02   3
i 8     112.500 0.500 71   1     1     5   0   0     0   -0.8 0.02   3
i 8     113.000 0.500 71   7     6     6   0   0     0   -0.8 0.02   3
i 8     113.500 0.500 71   9     8     7   0   0     0   -0.8 0.02   3
i 8     114.000 0.500 72   1     1     5   0   0     0   -0.8 0.02   3
i 8     114.500 0.500 72   7     6     6   0   0     0   -0.8 0.02   3
i 8     115.000 0.500 72   1     1     5   0   0     0   -0.7 0.02   4
i 8     115.500 0.500 72   7     6     6   0   0     0   -0.7 0.02   4
i 8     116.000 0.500 73   1     1     5   0   0     0   -0.7 0.02   4
i 8     116.500 0.500 73   7     6     6   0   0     0   -0.7 0.02   4
i 8     117.000 0.500 73   1     1     5   0   0     0   -0.7 0.02   4
i 8     117.500 0.500 73   7     6     6   0   0     0   -0.7 0.02   4
i 8     118.000 0.500 74   9     8     6   0   0     0   -0.7 0.02   4
i 8     118.500 0.500 74   1     1     5   0   0     0   -0.7 0.02   4
i 8     119.000 0.500 74   49    48    6   0   0     0   -0.7 0.02   4
i 8     119.500 0.500 74   1     1     5   0   0     0   -0.7 0.02   4
i 8     120.000 0.500 75   1     1     6   0   0     0   -0.7 0.02   4
i 8     120.500 0.500 75   1     1     5   0   0     0   -0.7 0.02   4
i 8     121.000 0.500 75   7     6     6   0   0     0   -0.7 0.02   4
i 8     121.500 0.500 75   9     8     6   0   0     0   -0.7 0.02   4
i 8     122.000 0.500 76   1     1     5   0   0     0   -0.7 0.02   4
i 8     122.500 0.500 76   7     6     6   0   0     0   -0.7 0.02   4
i 8     123.000 0.500 76   9     8     6   0   0     0   -0.7 0.02   4
i 8     123.500 0.500 76   1     1     5   0   0     0   -0.7 0.02   4
i 8     124.000 0.500 77   7     6     6   0   0     0   -0.7 0.02   4
i 8     124.500 0.500 77   9     8     6   0   0     0   -0.7 0.02   4
i 8     125.000 0.500 77   1     1     5   0   0     0   -0.7 0.02   4
i 8     125.500 0.500 77   9     7     6   0   0     0   -0.7 0.02   4
i 8     126.000 0.500 78   9     8     5   0   0     0   -0.7 0.02   4
i 8     126.500 0.500 78   1     1     5   0   0     0   -0.7 0.02   4
i 8     127.000 0.500 78   9     7     6   0   0     0   -0.7 0.02   4
i 8     127.500 0.500 78   1     1     5   0   0     0   -0.7 0.02   4
i 8     128.000 0.500 79   9     7     6   0   0     0   -0.7 0.02   4
i 8     128.500 0.500 79   9     8     5   0   0     0   -0.7 0.02   4
i 8     129.000 0.500 79   1     1     5   0   0     0   -0.7 0.02   4
i 8     129.500 0.500 79   9     7     6   0   0     0   -0.7 0.02   4
i 8     130.000 0.500 80   1     1     5   0   0     0   -0.7 0.02   4
i 8     130.500 0.500 80   9     7     6   0   0     0   -0.7 0.02   4
i 8     131.000 0.500 80   1     1     5   0   0     0   -0.7 0.02   4
i 8     131.500 0.500 80   9     7     5   0   0     0   -0.7 0.02   4
i 8     132.000 0.500 81   7     6     5   0   0     0   -0.7 0.02   4
i 8     132.500 0.500 81   1     1     5   0   0     0   -0.7 0.02   4
i 8     133.000 0.500 81   9     7     5   0   0     0   -0.7 0.02   4
i 8     133.500 0.500 81   9     8     5   0   0     0   -0.7 0.02   4
i 8     134.000 0.500 82   1     1     5   0   0     0   -0.7 0.02   4
i 8     134.500 0.500 82   9     7     5   0   0     0   -0.7 0.02   4
i 8     135.000 0.500 82   49    48    5   0   0     0   -0.7 0.02   4
i 8     135.500 0.500 82   1     1     5   0   0     0   -0.7 0.02   4
i 8     136.000 0.500 83   9     7     5   0   0     0   -0.7 0.02   4
i 8     136.500 0.500 83   1     1     5   0   0     0   -0.7 0.02   4
i 8     137.000 0.500 83   9     7     5   0   0     0   -0.7 0.02   4
i 8     137.500 0.500 83   9     8     5   0   0     0   -0.7 0.02   4
i 8     138.000 0.500 84   1     1     5   0   0     0   -0.7 0.02   4
i 8     138.500 0.500 84   9     7     5   0   0     0   -0.7 0.02   4
i 8     139.000 0.500 84   1     1     5   0   0     0   -0.7 0.02   4
i 8     139.500 0.500 84   9     7     5   0   0     0   -0.7 0.02   4
i 8     140.000 0.500 85   9     8     5   0   0     0   -0.7 0.02   4
i 8     140.500 0.500 85   1     1     4   0   0     0   -0.7 0.02   4
i 8     141.000 0.500 85   9     7     5   0   0     0   -0.7 0.02   4
i 8     141.500 0.500 85   1     1     4   0   0     0   -0.7 0.02   4
i 8     142.000 0.500 86   9     7     5   0   0     0   -0.7 0.02   4
i 8     142.500 0.500 86   1     1     4   0   0     0   -0.7 0.02   4
i 8     143.000 0.500 86   9     7     5   0   0     0   -0.7 0.02   4
i 8     143.500 0.500 86   9     8     5   0   0     0   -0.7 0.02   4
i 8     144.000 0.500 87   1     1     4   0   0     0   -0.7 0.02   4
i 8     144.500 0.500 87   9     7     5   0   0     0   -0.7 0.02   4
i 8     145.000 0.500 87   49    48    4   0   0     0   -0.7 0.02   4
i 8     145.500 0.500 87   9     7     5   0   0     0   -0.7 0.02   4
i 8     146.000 0.500 88   9     8     5   0   0     0   -0.7 0.02   4
i 8     146.500 0.500 88   1     1     4   0   0     0   -0.7 0.02   4
i 8     147.000 0.500 88   9     7     5   0   0     0   -0.7 0.02   4
i 8     147.500 0.500 88   1     1     4   0   0     0   -0.7 0.02   4
i 8     148.000 0.500 89   9     7     5   0   0     0   -0.7 0.02   4
i 8     148.500 0.500 89   9     8     5   0   0     0   -0.7 0.02   4
i 8     149.000 0.500 89   1     1     4   0   0     0   -0.7 0.02   4
i 8     149.500 0.500 89   9     7     5   0   0     0   -0.7 0.02   4
i 8     150.000 0.500 90   1     1     4   0   0     0   -0.8 0.02   5
i 8     150.500 0.500 90   9     7     5   0   0     0   -0.8 0.02   5
i 8     151.000 0.500 90   9     8     4   0   0     0   -0.8 0.02   5
i 8     151.500 0.500 90   1     1     4   0   0     0   -0.8 0.02   5
i 8     152.000 0.500 91   9     7     5   0   0     0   -0.8 0.02   5
i 8     152.500 0.500 91   1     1     4   0   0     0   -0.8 0.02   5
i 8     153.000 0.500 91   9     7     5   0   0     0   -0.8 0.02   5
i 8     153.500 0.500 91   1     1     4   0   0     0   -0.8 0.02   5
i 8     154.000 0.500 92   9     7     5   0   0     0   -0.8 0.02   5
i 8     154.500 0.500 92   9     8     4   0   0     0   -0.8 0.02   5
i 8     155.000 0.500 92   1     1     4   0   0     0   -0.8 0.02   5
i 8     155.500 0.500 92   9     7     5   0   0     0   -0.8 0.02   5
i 8     156.000 0.500 93   9     8     4   0   0     0   -0.8 0.02   5
i 8     156.500 0.500 93   1     1     4   0   0     0   -0.8 0.02   5
i 8     157.000 0.500 93   9     7     5   0   0     0   -0.8 0.02   5
i 8     157.500 0.500 93   1     1     4   0   0     0   -0.8 0.02   5
i 8     158.000 0.500 94   21    16    5   0   0     0   -0.8 0.02   5
i 8     158.500 0.500 94   9     8     4   0   0     0   -0.8 0.02   5
i 8     159.000 0.500 94   1     1     3   0   0     0   -0.8 0.02   5
i 8     159.500 0.500 94   21    16    5   0   0     0   -0.8 0.02   5
i 8     160.000 0.500 95   9     8     4   0   0     0   -0.8 0.02   5
i 8     160.500 0.500 95   1     1     3   0   0     0   -0.8 0.02   5
i 8     161.000 0.500 95   21    16    5   0   0     0   -0.8 0.02   5
i 8     161.500 0.500 95   1     1     4   0   0     0   -0.8 0.02   5
i 8     162.000 0.500 96   21    16    6   0   0     0   -0.8 0.02   5
i 8     162.500 0.500 96   1     1     3   0   0     0   -0.8 0.02   5
i 8     163.000 0.500 96   21    16    5   0   0     0   -0.8 0.02   5
i 8     163.500 0.500 96   9     8     4   0   0     0   -0.8 0.02   5
i 8     164.000 0.500 97   1     1     3   0   0     0   -0.8 0.02   5
i 8     164.500 0.500 97   21    16    5   0   0     0   -0.8 0.02   5
i 8     165.000 0.500 97   9     8     4   0   0     0   -0.8 0.02   5
i 8     165.500 0.500 97   1     1     3   0   0     0   -0.8 0.02   5
i 8     166.000 0.500 98   21    16    5   0   0     0   -0.8 0.02   5
i 8     166.500 0.500 98   9     8     4   0   0     0   -0.8 0.02   5
i 8     167.000 0.500 98   1     1     3   0   0     0   -0.8 0.02   5
i 8     167.500 0.500 98   21    16    5   0   0     0   -0.8 0.02   5
i 8     168.000 0.400 98   1     1     3   0   0     0   -0.8 0.02   5
i 8     168.500 0.400 98   21    16    5   0   0     0   -0.8 0.02   5
i 8     169.000 1.500 98   9     7     4   0   0     0   1    0.02   5
i 8     169.000 1.500 98   9     7     5   0   0     0   1    0.02   5
i 8     170.500 1.500 75   7     6     4   0   0     0   0.6  0.02   5
i 8     170.500 1.500 75   7     6     5   0   0     0   0.6  0.02   5
i 8     172.000 1.500 75   9     8     4   0   0     0   0.2  0.02   5
i 8     172.000 1.500 75   9     8     5   0   0     0   0.2  0.02   5
i 8     173.500 1.500 75   49    48    4   0   0     0   -0.2 0.02   5
i 8     173.500 1.500 75   49    48    5   0   0     0   -0.2 0.02   5
i 8     175.000 1.500 75   1     1     4   0   0     0   -0.6 0.02   5
i 8     175.000 1.500 75   1     1     5   0   0     0   -0.6 0.02   5

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start   dur   loud pitch ratio oct end pitch oct pan  attack bright
i 9     96.000  3.000 62   1     1     5   0   0     0   0    0      5
i 9     96.000  0.500 40   49    36    3   0   0     0   0    0      5
i 9     97.500  0.500 40   14    9     3   0   0     0   0    0      5
i 9     98.500  0.500 40   49    36    3   0   0     0   0    0      5
i 9     99.000  1.500 62   49    36    4   0   0     0   0    0      5
i 9     100.000 0.500 40   14    9     3   0   0     0   0    0      5
i 9     100.500 3.000 62   7     4     4   0   0     0   0    0      5
i 9     101.000 5.500 62   49    36    3   0   0     0   0    0      5
i 9     103.500 1.500 62   49    36    4   0   0     0   0    0      5
i 9     105.000 3.000 62   21    16    4   0   0     0   0    0      5
i 9     106.500 0.500 40   49    36    3   0   0     0   0    0      5
i 9     108.000 0.500 40   12    7     3   0   0     0   0    0      5
i 9     109.000 0.500 40   49    36    3   0   0     0   0    0      5
i 9     110.500 0.500 40   12    7     3   0   0     0   0    0      5
i 9     111.500 0.500 40   49    36    3   0   0     0   0    0      5
i 9     112.500 0.500 40   3     2     3   0   0     0   0    0      5
i 9     114.000 0.500 40   12    7     3   0   0     0   0    0      5
i 9     115.000 0.500 40   3     2     3   0   0     0   0    0      5
i 9     116.000 0.500 40   21    16    3   0   0     0   0    0      5
i 9     117.000 1.500 62   9     8     4   0   0     0   0    0      5
i 9     117.000 1.500 62   9     8     5   0   0     0   0    0      5
i 9     118.500 1.000 62   49    48    4   0   0     0   0    0      5
i 9     118.500 1.000 62   49    48    5   0   0     0   0    0      5
i 9     119.500 1.000 62   1     1     4   0   0     0   0    0      5
i 9     119.500 1.000 62   1     1     5   0   0     0   0    0      5
i 9     120.500 3.000 62   1     1     5   0   0     0   0    0      5
i 9     120.500 4.500 62   49    36    3   0   0     0   0    0      5
i 9     123.500 1.500 62   49    36    4   0   0     0   0    0      5
i 9     125.000 3.000 62   7     4     4   0   0     0   0    0      5
i 9     125.000 0.500 40   49    36    3   0   0     0   0    0      5
i 9     126.500 0.500 40   12    7     3   0   0     0   0    0      5
i 9     127.500 0.500 40   49    36    3   0   0     0   0    0      5
i 9     128.000 1.500 62   49    36    4   0   0     0   0    0      5
i 9     129.000 0.500 40   12    7     3   0   0     0   0    0      5
i 9     129.500 1.500 62   21    16    4   0   0     0   0    0      5
i 9     130.000 0.500 40   49    36    3   0   0     0   0    0      5
i 9     131.000 1.500 62   7     6     4   0   0     0   0    0      5
i 9     131.000 1.500 62   7     6     5   0   0     0   0    0      5
i 9     132.500 1.500 62   9     8     4   0   0     0   0    0      5
i 9     132.500 1.500 62   9     8     5   0   0     0   0    0      5
i 9     134.000 1.500 62   49    48    4   0   0     0   0    0      5
i 9     134.000 1.500 62   49    48    5   0   0     0   0    0      5
i 9     135.500 1.000 62   1     1     4   0   0     0   0    0      5
i 9     135.500 1.000 62   1     1     5   0   0     0   0    0      5
i 9     136.500 3.000 62   1     1     5   0   0     0   0    0      5
i 9     136.500 0.500 40   49    36    3   0   0     0   0    0      5
i 9     138.000 0.500 40   12    7     3   0   0     0   0    0      5
i 9     139.000 0.500 40   49    36    3   0   0     0   0    0      5
i 9     139.500 1.500 62   49    36    4   0   0     0   0    0      5
i 9     140.500 0.500 40   12    7     3   0   0     0   0    0      5
i 9     141.000 3.000 62   7     4     4   0   0     0   0    0      5
i 9     141.500 0.500 40   49    36    3   0   0     0   0    0      5
i 9     142.500 0.500 40   49    36    3   0   0     0   0    0      5
i 9     144.000 1.500 62   12    7     4   0   0     0   0    0      5
i 9     144.000 0.500 40   7     4     3   0   0     0   0    0      5
i 9     145.000 0.500 40   3     2     3   0   0     0   0    0      5
i 9     145.500 4.500 62   14    9     4   0   0     0   0    0      5
i 9     146.500 0.500 40   7     4     3   0   0     0   0    0      5
i 9     147.500 0.500 40   49    36    3   0   0     0   0    0      5
i 9     149.000 0.500 40   7     4     3   0   0     0   0    0      5
i 9     150.000 0.500 40   49    36    3   0   0     0   0    0      5
i 9     151.500 0.500 40   7     4     3   0   0     0   0    0      5
i 9     152.500 0.500 40   49    36    3   0   0     0   0    0      5
i 9     153.500 1.500 64   9     7     4   0   0     0   0    0      5
i 9     153.500 1.500 64   9     7     5   0   0     0   0    0      5
i 9     155.000 1.500 65   7     6     4   0   0     0   0    0      5
i 9     155.000 1.500 65   7     6     5   0   0     0   0    0      5
i 9     156.500 1.000 66   9     8     4   0   0     0   0    0      5
i 9     156.500 1.000 66   9     8     5   0   0     0   0    0      5
i 9     157.500 1.500 67   9     7     4   0   0     0   0    0      5
i 9     157.500 1.500 67   9     7     5   0   0     0   0    0      5
i 9     159.000 1.500 68   7     6     4   0   0     0   0    0      5
i 9     159.000 1.500 68   7     6     5   0   0     0   0    0      5
i 9     160.500 1.000 69   9     8     4   0   0     0   0    0      5
i 9     160.500 1.000 69   9     8     5   0   0     0   0    0      5
i 9     161.500 1.000 70   49    48    4   0   0     0   0    0      5
i 9     161.500 1.000 70   49    48    5   0   0     0   0    0      5
i 9     162.500 1.500 71   9     7     4   0   0     0   0    0      5
i 9     162.500 1.500 71   9     7     5   0   0     0   0    0      5
i 9     164.000 1.500 72   7     6     4   0   0     0   0    0      5
i 9     164.000 1.500 72   7     6     5   0   0     0   0    0      5
i 9     165.500 1.500 73   9     8     4   0   0     0   0    0      5
i 9     165.500 1.500 73   9     8     5   0   0     0   0    0      5
i 9     167.000 1.000 74   49    48    4   0   0     0   0    0      5
i 9     167.000 1.000 74   49    48    5   0   0     0   0    0      5
i 9     168.000 0.900 75   1     1     4   0   0     0   0    0      5
i 9     168.000 0.900 75   1     1     5   0   0     0   0    0      5
i 9     169.000 1.500 76   9     7     3   0   0     0   1    0      5
i 9     169.000 1.500 76   9     7     4   0   0     0   1    0      5
i 9     170.500 1.500 70   7     6     3   0   0     0   0.6  0      5
i 9     170.500 1.500 70   7     6     4   0   0     0   0.6  0      5
i 9     172.000 1.500 70   9     8     3   0   0     0   0.2  0      5
i 9     172.000 1.500 70   9     8     4   0   0     0   0.2  0      5
i 9     173.500 1.500 70   49    48    3   0   0     0   -0.2 0      5
i 9     173.500 1.500 70   49    48    4   0   0     0   -0.2 0      5
i 9     175.000 1.500 70   1     1     3   0   0     0   -0.6 0      5
i 9     175.000 1.500 70   1     1     4   0   0     0   -0.6 0      5

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 10    96.000  0.500 63   9     8     6   0   0     0   0   0      2
i 10    96.500  0.500 63   7     6     6   0   0     0   0   0      2
i 10    97.000  0.500 63   1     1     6   0   0     0   0   0      2
i 10    97.500  0.500 63   9     8     6   0   0     0   0   0      2
i 10    98.000  0.500 64   1     1     6   0   0     0   0   0      2
i 10    98.500  0.500 64   9     8     6   0   0     0   0   0      2
i 10    99.000  0.500 64   7     6     6   0   0     0   0   0      2
i 10    99.500  0.500 64   1     1     6   0   0     0   0   0      2
i 10    100.000 0.500 65   9     8     6   0   0     0   0   0      2
i 10    100.500 0.500 65   1     1     6   0   0     0   0   0      2
i 10    101.000 0.500 65   9     8     6   0   0     0   0   0      2
i 10    101.500 0.500 65   1     1     6   0   0     0   0   0      2
i 10    102.000 0.500 66   9     8     6   0   0     0   0   0      2
i 10    102.500 0.500 66   7     6     6   0   0     0   0   0      2
i 10    103.000 0.500 66   1     1     6   0   0     0   0   0      2
i 10    103.500 0.500 66   9     8     6   0   0     0   0   0      2
i 10    104.000 0.500 67   7     6     6   0   0     0   0   0      2
i 10    104.500 0.500 67   1     1     6   0   0     0   0   0      2
i 10    105.000 0.500 67   9     8     6   0   0     0   0   0      2
i 10    105.500 0.500 67   7     6     6   0   0     0   0   0      2
i 10    106.000 0.500 68   1     1     6   0   0     0   0   0      2
i 10    106.500 0.500 68   9     8     6   0   0     0   0   0      2
i 10    107.000 0.500 68   12    7     6   0   0     0   0   0      2
i 10    107.500 0.500 68   1     1     7   0   0     0   0   0      2
i 10    108.000 0.500 69   9     8     6   0   0     0   0   0      2
i 10    108.500 0.500 69   1     1     7   0   0     0   0   0      2
i 10    109.000 0.500 69   9     8     6   0   0     0   0   0      2
i 10    109.500 0.500 69   12    7     6   0   0     0   0   0      2
i 10    110.000 0.500 70   1     1     7   0   0     0   0   0      2
i 10    110.500 0.500 70   9     8     6   0   0     0   0   0      2
i 10    111.000 0.500 70   1     1     7   0   0     0   0   0      2
i 10    111.500 0.500 70   9     8     6   0   0     0   0   0      2
i 10    112.000 0.500 71   1     1     7   0   0     0   0   0      2
i 10    112.500 0.500 71   9     8     6   0   0     0   0   0      2
i 10    113.000 0.500 71   12    7     6   0   0     0   0   0      2
i 10    113.500 0.500 71   1     1     7   0   0     0   0   0      2
i 10    114.000 0.500 72   9     8     6   0   0     0   0   0      2
i 10    114.500 0.500 72   1     1     7   0   0     0   0   0      2
i 10    115.000 0.500 72   9     8     6   0   0     0   0   0      2
i 10    115.500 0.500 72   1     1     7   0   0     0   0   0      2
i 10    116.000 0.500 73   9     8     6   0   0     0   0   0      2
i 10    116.500 0.500 73   1     1     7   0   0     0   0   0      2
i 10    117.000 0.500 73   9     8     6   0   0     0   0   0      2
i 10    117.500 0.500 73   12    7     6   0   0     0   0   0      2
i 10    118.000 0.500 74   1     1     7   0   0     0   0   0      2
i 10    118.500 0.500 74   9     8     6   0   0     0   0   0      2
i 10    119.000 0.500 74   1     1     7   0   0     0   0   0      2
i 10    119.500 0.500 74   9     8     6   0   0     0   0   0      2
i 10    120.000 0.500 75   1     1     7   0   0     0   0   0      2
i 10    120.500 0.500 75   9     8     6   0   0     0   0   0      2
i 10    121.000 0.500 75   12    7     6   0   0     0   0   0      2
i 10    121.500 0.500 75   1     1     7   0   0     0   0   0      2
i 10    122.000 0.500 76   9     8     6   0   0     0   0   0      2
i 10    122.500 0.500 76   12    7     6   0   0     0   0   0      2
i 10    123.000 0.500 76   1     1     7   0   0     0   0   0      2
i 10    123.500 0.500 76   9     8     6   0   0     0   0   0      2
i 10    124.000 0.500 77   12    7     6   0   0     0   0   0      2
i 10    124.500 0.500 77   1     1     7   0   0     0   0   0      2
i 10    125.000 0.500 77   9     8     6   0   0     0   0   0      2
i 10    125.500 0.500 77   12    7     6   0   0     0   0   0      2
i 10    126.000 0.500 78   1     1     7   0   0     0   0   0      2
i 10    126.500 0.500 78   9     8     6   0   0     0   0   0      2
i 10    127.000 0.500 78   12    7     6   0   0     0   0   0      2
i 10    127.500 0.500 78   9     8     6   0   0     0   0   0      2
i 10    128.000 0.500 79   12    7     6   0   0     0   0   0      2
i 10    128.500 0.500 79   1     1     7   0   0     0   0   0      2
i 10    129.000 0.500 79   9     8     6   0   0     0   0   0      2
i 10    129.500 0.500 79   12    7     6   0   0     0   0   0      2
i 10    130.000 0.500 80   9     8     6   0   0     0   0   0      2
i 10    130.500 0.500 80   12    7     6   0   0     0   0   0      2
i 10    131.000 0.500 80   9     8     6   0   0     0   0   0      2
i 10    131.500 0.500 80   12    7     6   0   0     0   0   0      2
i 10    132.000 0.500 81   1     1     7   0   0     0   0   0      2
i 10    132.500 0.500 81   9     8     6   0   0     0   0   0      2
i 10    133.000 0.500 81   12    7     6   0   0     0   0   0      2
i 10    133.500 0.500 81   1     1     7   0   0     0   0   0      2
i 10    134.000 0.500 82   9     8     6   0   0     0   0   0      2
i 10    134.500 0.500 82   12    7     6   0   0     0   0   0      2
i 10    135.000 0.500 82   1     1     7   0   0     0   0   0      2
i 10    135.500 0.500 82   9     8     6   0   0     0   0   0      2
i 10    136.000 0.500 83   12    7     6   0   0     0   0   0      2
i 10    136.500 0.500 83   9     8     6   0   0     0   0   0      2
i 10    137.000 0.500 83   12    7     6   0   0     0   0   0      2
i 10    137.500 0.500 83   1     1     7   0   0     0   0   0      2
i 10    138.000 0.500 84   9     8     6   0   0     0   0   0      2
i 10    138.500 0.500 84   12    7     6   0   0     0   0   0      2
i 10    139.000 0.500 84   9     8     6   0   0     0   0   0      2
i 10    139.500 0.500 84   7     4     6   0   0     0   0   0      2
i 10    140.000 0.500 85   1     1     7   0   0     0   0   0      2
i 10    140.500 0.500 85   9     8     6   0   0     0   0   0      2
i 10    141.000 0.500 85   7     4     6   0   0     0   0   0      2
i 10    141.500 0.500 85   9     8     6   0   0     0   0   0      2
i 10    142.000 0.500 86   7     4     6   0   0     0   0   0      2
i 10    142.500 0.500 86   9     8     6   0   0     0   0   0      2
i 10    143.000 0.500 86   7     4     6   0   0     0   0   0      2
i 10    143.500 0.500 86   1     1     7   0   0     0   0   0      2
i 10    144.000 0.500 87   9     8     6   0   0     0   0   0      2
i 10    144.500 0.500 87   7     4     6   0   0     0   0   0      2
i 10    145.000 0.500 87   9     8     6   0   0     0   0   0      2
i 10    145.500 0.500 87   7     4     6   0   0     0   0   0      2
i 10    146.000 0.500 88   1     1     7   0   0     0   0   0      2
i 10    146.500 0.500 88   9     8     6   0   0     0   0   0      2
i 10    147.000 0.500 88   7     4     6   0   0     0   0   0      2
i 10    147.500 0.500 88   9     8     6   0   0     0   0   0      2
i 10    148.000 0.500 89   7     4     6   0   0     0   0   0      2
i 10    148.500 0.500 89   1     1     7   0   0     0   0   0      2
i 10    149.000 0.500 89   9     8     6   0   0     0   0   0      2
i 10    149.500 0.500 89   7     4     6   0   0     0   0   0      2
i 10    150.000 0.500 90   9     8     6   0   0     0   0   0      2
i 10    150.500 0.500 90   7     4     6   0   0     0   0   0      2
i 10    151.000 0.500 90   1     1     7   0   0     0   0   0      2
i 10    151.500 0.500 90   9     8     6   0   0     0   0   0      2
i 10    152.000 0.500 91   7     4     6   0   0     0   0   0      2
i 10    152.500 0.500 91   9     8     6   0   0     0   0   0      2
i 10    153.000 0.500 91   7     4     6   0   0     0   0   0      2
i 10    153.500 0.500 91   9     8     6   0   0     0   0   0      2
i 10    154.000 0.500 92   7     4     6   0   0     0   0   0      2
i 10    154.500 0.500 92   1     1     7   0   0     0   0   0      2
i 10    155.000 0.500 92   9     8     6   0   0     0   0   0      2
i 10    155.500 0.500 92   7     4     6   0   0     0   0   0      2
i 10    156.000 0.500 93   1     1     7   0   0     0   0   0      2
i 10    156.500 0.500 93   9     8     6   0   0     0   0   0      2
i 10    157.000 0.500 93   7     4     6   0   0     0   0   0      2
i 10    157.500 0.500 93   9     8     6   0   0     0   0   0      2
i 10    158.000 0.500 94   7     4     6   0   0     0   0   0      2
i 10    158.500 0.500 94   1     1     7   0   0     0   0   0      2
i 10    159.000 0.500 94   9     8     6   0   0     0   0   0      2
i 10    159.500 0.500 94   7     4     6   0   0     0   0   0      2
i 10    160.000 0.500 95   1     1     7   0   0     0   0   0      2
i 10    160.500 0.500 95   9     8     6   0   0     0   0   0      2
i 10    161.000 0.500 95   7     4     6   0   0     0   0   0      2
i 10    161.500 0.500 95   9     8     6   0   0     0   0   0      2
i 10    162.000 0.500 96   7     4     6   0   0     0   0   0      2
i 10    162.500 0.500 96   9     8     6   0   0     0   0   0      2
i 10    163.000 0.500 96   7     4     6   0   0     0   0   0      2
i 10    163.500 0.500 96   1     1     7   0   0     0   0   0      2
i 10    164.000 0.500 97   9     8     6   0   0     0   0   0      2
i 10    164.500 0.500 97   7     4     6   0   0     0   0   0      2
i 10    165.000 0.500 97   1     1     7   0   0     0   0   0      2
i 10    165.500 0.500 97   9     8     6   0   0     0   0   0      2
i 10    166.000 0.500 98   7     4     6   0   0     0   0   0      2
i 10    166.500 0.500 98   1     1     7   0   0     0   0   0      2
i 10    167.000 0.500 98   9     8     6   0   0     0   0   0      2
i 10    167.500 0.500 98   7     4     6   0   0     0   0   0      2
i 10    168.000 0.500 99   9     8     6   0   0     0   0   0      2
i 10    168.500 0.100 99   7     4     6   0   0     0   0   0      2
</CsScore>
</CsoundSynthesizer>
