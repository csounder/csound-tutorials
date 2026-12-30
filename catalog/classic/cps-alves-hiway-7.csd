<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-alves-hiway-7.csd: Highway 70, Part 7
; Bill Alves. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ORCHESTRA FILE FOR PART 7 OF HIGHWAY 70 BY BILL ALVES (C)1997

gaverbl   init      0                       ; INITIALIZE THE REVERB GLOBALS
gaverbr   init      0
gipref    init      13.75                   ; INITIALIZE THE PITCH REFERENCE (A OCTAVE 1)
gitempo   init      212.001                 ; FOR BEAT TO SECOND CONVERSION
gklevell  init      0.6                     ; GLOBAL LEVEL CONTROLS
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
          instr     3                       ; GUITAR SAMPLE WITH RESONANT UPPER OCTAVE
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-10         NOT USED
; P11      =    PAN
; P12           NOT USED
; P13      =    BRIGHTNESS
ioct      pow       2, (p7-2)
iorigpch  =         223                     ; ORIGINAL FREQ OF THE GUITAR SAMPLE
ipan      =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
imaxamp   =         0.0015                  ; OVERALL AMP FACTOR
ifreq     =         gipref*ioct*p5/p6       ; CALCULATE FREQUENCY OF NOTE
irelease  =         0.2                     ; TO EXTEND THE RELEASE PAST P3
p3        =         p3+irelease

kenv      linseg    0, 0.03, p4, p3-irelease, p4, irelease, 0
aorig     diskin    "gtrA4.aif", ifreq/iorigpch, 0
kfiltenv  line      ifreq*p13, p3, ifreq*2
afilt     butterlp  aorig, kfiltenv
afilt     balance   afilt, aorig            ; NORMALIZE AMPLITUDE
acomb     comb      aorig, 9, 2/ifreq       ; RESONATE UPPER OCTAVE
acomb     balance   acomb, aorig            ; NORMALIZE AMPLITUDE
asig      =         (acomb+afilt)*imaxamp*kenv
asigl     =         asig*ipan*gklevell
asigr     =         asig*(1-ipan)*gklevelr
          outs      asigl*.68, asigr*.68
gaverbl   =         gaverbl+asigl*0.1
gaverbr   =         gaverbr+asigr*0.1
          endin

; FILTER TRAFFIC NOISE
          instr     4                       ; FILTER TRAFFIC NOISE WITH PORTAMENTO
; P4       =    LOUDNESS
; P5-7     =    START PITCH NUM/DEN, OCT
; P8-10    =    END PITCH NUM/DEN, OCT
; P11      =    START PAN
; P12      =    END PAN
; P13      =    START Q
; P14      =    END Q
; P15      =    PEAK TIME
; P16      =    ATTACK
; P17      =    DECAY
istartoct pow       2, (p7-2)
iendoct   pow       2, (p10-2)
istartp   =         gipref*istartoct*p5/p6  ; BEGINNING PITCH OF NOTE
iendp     =         gipref*iendoct*p8/p9    ; ENDING PITCH OF NOTE
istartq   =         p13                     ; FILTER Q AT BEGINNING OF NOTE
iendq     =         p14                     ; FILTER Q AT END OF NOTE
istartpan =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
iendpan   =         (p12+1)/2               ; PAN AT END OF NOTE
imaxamp   =         0.007                   ; OVERALL AMP FACTOR
ih1       =         ampdb(90)/32000         ; DEFINE RELATIVE AMPLITUDES OF
ih3       =         ampdb(80)/32000         ; HARMONICS
ih7       =         ampdb(90)/32000
ipeak     =         p15*60/gitempo          ; CONVERT TO SECONDS
iattack   =         p16*60/gitempo          ; CONVERT TO SECONDS
idecay    =         p17*60/gitempo          ; CONVERT TO SECONDS
idepth    =         0.5                     ; MAX DEPTH OF DELAY IN SECONDS
idelay1   linrand   idepth                  ; RANDOM DELAY TIME UP TO IDEPTH
idelay2   linrand   idepth
idelay3   linrand   idepth
; TRIANGULAR LOUDNESS ENVELOPE
kenv      linseg    0, iattack, p4, p3-iattack-idecay, p4, idecay, 0
kfreqndx  linseg    0, ipeak, 0.75, p3-ipeak, 1 ; LOOKUP SPLINE PITCH ENVELOPE
kfreq     tablei    kfreqndx, 3, 1          ; PITCH ENVELOPE
kfreq     =         kfreq*(istartp-iendp)+iendp
kq        expseg    istartq, ipeak, iendq, p3-ipeak, iendq ; Q ENVELOPE
kbw       =         kfreq/kq                ; CONVERT TO BANDWIDTH
kpan      linseg    istartpan, ipeak, iendpan, p3-ipeak, iendpan
kspeed    linseg    7.5/ipeak, ipeak, 7.5/ipeak, p3-ipeak, (8.6/(p3-ipeak))-(7.5/ipeak) ; NATURAL PEAK AT 7.5 SECS IN SAMPLE
asamp     diskin    "traffic.aif", kspeed   ; READ NOISY SOUND FILE

ares1     butterbp  asamp, kfreq, kbw       ; RESONATE EACH HARMONIC IN PARALLEL
ares3     butterbp  asamp, kfreq*3, kbw
ares7     butterbp  asamp, kfreq*7, kbw

ares      =         ares1*ih1+ares3*ih3+ares7*ih7 ; AND MIX THEM TOGETHER
ares      butterhp  ares, kfreq/2           ; ELIMINATE ANY RUMBLE
aorig     balance   ares, asamp             ; NORMALIZE AMPLITUDE
a0        delayr    idepth                  ; TRIPLE-TAP DELAY LINE AT RANDOM TIMES
a1        deltapi   idelay1
a2        deltapi   idelay2
a3        deltapi   idelay3
          delayw    aorig
asig      =         (aorig+a1+a2+a3)*kenv*imaxamp
asigl     =         asig*kpan*gklevell
asigr     =         asig*(1-kpan)*gklevelr
          outs      asigl*.68, asigr*.68
gaverbl   =         gaverbl+asigl
gaverbr   =         gaverbr+asigr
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
istartpan =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
iendpan   =         (p12+1)/2               ; PAN AT END OF NOTE
imaxamp   =         0.001                   ; OVERALL AMP FACTOR
iorigpch  =         376                     ; ORIGINAL FREQ OF THE GUITAR SAMPLE
idepth    =         p14                     ; MAX DEPTH OF DELAY IN SECONDS
idelay1   linrand   idepth                  ; RANDOM DELAY TIMES UP TO IDEPTH
idelay2   linrand   idepth
idelay3   linrand   idepth
ipeak     =         p15*60/gitempo          ; CONVERT TO SECONDS
; TRIANGULAR LOUDNESS ENVELOPE
kenv      linseg    0, ipeak, p4, 0.5*(p3-ipeak), 0.2, 0.5*(p3-ipeak), 0
kfreqndx  linseg    0, ipeak, 0.895, p3-ipeak, 1 ; LOOKUP SPLINE PITCH ENVELOPE
kdoppler  tablei    kfreqndx, 2, 1          ; PITCH ENVELOPE
kpan      =         kdoppler*(istartpan-iendpan)+iendpan
kspeed    =         (kdoppler*(istartp-iendp)+iendp)/iorigpch
asamp     diskin    "carhorn.aif", kspeed
kfiltenv  =         kspeed*iorigpch*p13*(1+kenv)/p4 ; LP FILTER ENVELOPE
ares      tone      asamp, kfiltenv
aorig     balance   ares, asamp             ; NORMALIZE AMPLITUDE
a0        delayr    idepth                  ; TRIPLE-TAP DELAY LINE AT RANDOM TIMES
a1        deltapi   idelay1
a2        deltapi   idelay2
a3        deltapi   idelay3
          delayw    aorig
asig      =         (aorig+a1+a2+a3)*kenv*imaxamp
asigl     =         asig*kpan*gklevell
asigr     =         asig*(1-kpan)*gklevelr
          outs      asigl*.68, asigr*.68
gaverbl   =         gaverbl+asigl*3
gaverbr   =         gaverbr+asigr*3
          endin

; GUITAR 1
          instr     6                       ; INSTRUMENT TO PLAY BASS SAMPLE WITH RESONANT 3RD HARMONIC
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-10         NOT USED
; P11      =    PAN
; P12      =    ATTACK
; P13      =    BRIGHTNESS
ioct      pow       2, (p7-1)
iorigpch  =         113                     ; ORIGINAL FREQ OF THE BASS SAMPLE
ipan      =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
imaxamp   =         0.005                   ; OVERALL AMP FACTOR
ifreq     =         gipref*ioct*p5/p6       ; CALCULATE FREQUENCY OF NOTE
irelease  =         0.1                     ; TO EXTEND THE RELEASE PAST P3
p3        =         p3+irelease             ;

kenv      linseg    0, p12, p4, p3*0.5, p4, p3*0.5-p12, 0
kfiltenv  linseg    ifreq*p13, p3, ifreq*p13/2 ; LP FILTER ENVELOPE
asamp     diskin    "bassexta.aif", ifreq/iorigpch, 0.3
aharm     butterbp  asamp, ifreq*3, 10      ; RESONATE 3RD HARMONIC (12TH)
alp       butterlp  asamp, kfiltenv         ; LP FILTER IN PARALLEL
alp       tone      alp, kfiltenv           ; AND AGAIN IN SERIES
asig      =         aharm*3+alp             ; MIX THE TWO
asig      =         asig*imaxamp*kenv
asigl     =         asig*ipan*gklevell
asigr     =         asig*(1-ipan)*gklevelr
          outs      asigl*.68, asigr*.68
gaverbl   =         gaverbl+asigl*0.2
gaverbr   =         gaverbr+asigr*0.2
          endin

; GUITAR 2
          instr     7                       ; INSTRUMENT TO PLAY AND DISTORT ELECTRIC BASS SAMPLE
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-10         NOT USED
; P11      =    PAN
; P12      =    ATTACK
; P13      =    BRIGHTNESS
ioct      pow       2, (p7-1)
iorigpch  =         113                     ; ORIGINAL FREQ OF THE BASS SAMPLE
imaxamp   =         0.003                   ; OVERALL AMP FACTOR
ipan      =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
ifreq     =         gipref*ioct*p5/p6       ; CALCULATE FREQUENCY OF NOTE
irelease  =         0.05                    ; TO EXTEND THE RELEASE PAST P3
p3        =         p3+irelease             ;

kenv      linseg    0, p12, p4, p3-irelease, p4, irelease, 0
asig      diskin    "BassA3.aif", ifreq/iorigpch, 0
asamp     tablei    ((asig/32768)+1)/2, 1, 1 ; NON-LINEAR DISTORTION LOOKUP
kfiltenv  linseg    ifreq*p13, 0.5, ifreq*p13/8, 0.5, ifreq*p13, p3-1, ifreq*p13
ares      butterlp  asamp, kfiltenv         ; LP FILTER SWEEP (ON LONG NOTES)
aorig     balance   ares, asamp             ; NORMALIZE AMPLITUDE
asig      =         asig*imaxamp*kenv
asigl     =         asig*ipan*gklevell
asigr     =         asig*(1-ipan)*gklevelr
          outs      asigl*.68, asigr*.68
gaverbl   =         gaverbl+asigl*0.5
gaverbr   =         gaverbr+asigr*0.5
          endin

; GUITAR 3
          instr     8                       ; ANOTHER INSTRUMENT TO DISTORT ELECTRIC BASS SAMPLE
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-10         NOT USED
; P11      =    START PAN
; P12      =    END PAN
; P13      =    BRIGHTNESS
ioct      pow       2, (p7-1)
iorigpch  =         113                     ; ORIGINAL FREQ OF THE BASS SAMPLE
imaxamp   =         0.007                   ; OVERALL AMP FACTOR
istartpan =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
iendpan   =         (p12+1)/2               ; PAN AT END OF NOTE
ifreq     =         gipref*ioct*p5/p6       ; CALCULATE FREQUENCY OF NOTE
irelease  =         0.05                    ; TO EXTEND THE RELEASE PAST P3
p3        =         p3+irelease             ;

kpan      linseg    istartpan, p3, iendpan
kenv      linseg    p4, p3-irelease, p4, irelease, 0
asig      diskin    "BassA3.aif", ifreq/iorigpch, 0
asamp     tablei    ((asig/32768)+1)/2, 1, 1 ; NON-LINEAR DISTORTION LOOKUP
kfiltenv  linseg    ifreq*p13, 0.5, ifreq*p13/8, 0.5, ifreq*p13, p3-1, ifreq*p13
ares      butterlp  asamp, kfiltenv         ; LP FILTER SWEEP (ON LONG NOTES)
aorig     balance   ares, asamp             ; NORMALIZE AMPLITUDE
asig      =         asig*imaxamp*kenv
asigl     =         asig*kpan*gklevell
asigr     =         asig*(1-kpan)*gklevelr
          outs      asigl*.68, asigr*.68
gaverbl   =         gaverbl+asigl*0.5
gaverbr   =         gaverbr+asigr*0.5
          endin

; DISTORTED GUITAR
          instr     9                       ; INSTRUMENT TO PLAY DISTORTED GUITAR SAMPLE
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-10         NOT USED
; P11      =    PAN
; P12           NOT USED
; P11      =    BRIGHTNESS
ioct      pow       2, (p7-1)
iorigpch  =         113                     ; ORIGINAL FREQ OF THE GUITAR SAMPLE
ipan      =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
imaxamp   =         0.0013                  ; OVERALL AMP FACTOR
ifreq     =         gipref*ioct*p5/p6       ; CALCULATE FREQUENCY OF NOTE
irelease  =         0.08                    ; TO EXTEND THE RELEASE PAST P3
p3        =         p3+irelease             ;

kenv      linseg    p4, p3*0.5, p4, p3*0.5, 0
aorig     diskin    "disgtrA4.aif", ifreq/iorigpch, 0
asig      =         aorig*imaxamp*kenv
asig      tone      asig, ifreq*p13         ; LP FILTER, P13 IS BRIGHTNESS
asig      balance   asig, aorig             ; NORMALIZE AMPLITUDE
asigl     =         asig*ipan*gklevell
asigr     =         asig*(1-ipan)*gklevelr
          outs      asigl*.68, asigr*.68
gaverbl   =         gaverbl+asigl
gaverbr   =         gaverbr+asigr
          endin

; GLOCK
          instr     10                      ; INSTRUMENT TO PLAY GLOCK SAMPLE
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-11         NOT USED
; P12      =    RELEASE
; P13      =    BRIGHTNESS
ioct      pow       2, p7+1
iorigpch  =         3520                    ; ORIGINAL FREQ OF THE GLOCK SAMPLE
imaxamp   =         0.006                   ; OVERALL AMP FACTOR
ipan      =         (1+p11)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
ifreq     =         gipref*ioct*p5/p6       ; CALCULATE FREQUENCY OF NOTE
irelease  =         p12                     ; TO EXTEND THE RELEASE PAST P3
p3        =         p3+irelease             ;

kenv      linseg    p4, p3-0.1, p4, 0.1, 0
aorig     diskin    "glockA5.aif", ifreq/iorigpch, 0
kfiltenv  line      ifreq*p13, p3, ifreq/5  ; LP FILTER ENVELOPE
afilt     tone      aorig, kfiltenv
asig      balance   afilt, aorig            ; NORMALIZE AMPLITUDE
asig      =         asig*imaxamp*kenv
asigl     =         asig*ipan*gklevell
asigr     =         asig*(1-ipan)*gklevelr
          outs      asigl*.68, asigr*.68
gaverbl   =         gaverbl+asigl
gaverbr   =         gaverbr+asigr
          endin

; CAR DOOR
          instr     11                      ; DRUM-LIKE SOUND
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-10         NOT USED
; P11      =    PAN
ioct      pow       2, (p7-2)
iorigpch  =         175                     ; REFERENCE FREQ OF THE CAR DOOR SAMPLE
ipan      =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
imaxamp   =         0.005                   ; OVERALL AMP FACTOR
ifreq     =         gipref*ioct*p5/p6       ; CALCULATE FREQUENCY OF NOTE
irelease  =         0                       ; TO EXTEND THE RELEASE PAST P3
p3        =         p3+irelease             ;

kenv      linseg    p4, p3-0.1, p4, 0.1, 0
aorig     diskin    "LoCarDr.aif", ifreq/iorigpch, 0
asig      =         aorig*imaxamp*kenv
asigl     =         asig*ipan*gklevell
asigr     =         asig*(1-ipan)*gklevelr
          outs      asigl*.68, asigr*.68
gaverbl   =         gaverbl+asigl*0.01
gaverbr   =         gaverbr+asigr*0.01
          endin

; GONG
          instr     12                      ; INSTRUMENT TO PLAY GONG SAMPLE IN 8VES
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-10         NOT USED
; P11      =    PAN
ioct      pow       2, (p7-3)
iorigpch  =         55                      ; ORIGINAL FREQ OF THE GONG SAMPLE
imaxamp   =         0.004                   ; OVERALL AMP FACTOR
ipan      =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
ifreq     =         gipref*ioct*p5/p6       ; CALCULATE FREQUENCY OF NOTE
irelease  =         0                       ; TO EXTEND THE RELEASE PAST P3
p3        =         p3+irelease             ;

kenv      linseg    p4, p3-0.1, p4, 0.1, 0
aorig     diskin    "Gong.aif", ifreq/iorigpch, 0 ; READ GONG SAMPLE
aoct      diskin    "Gong.aif", 2*ifreq/iorigpch, 0 ; GONG SAMPLE 8VA
asig      =         (aoct+aorig)*imaxamp*kenv ; MIX THEM
asigl     =         asig*ipan*gklevell
asigr     =         asig*(1-ipan)*gklevelr
          outs      asigl*.68, asigr*.68
gaverbl   =         gaverbl+asigl
gaverbr   =         gaverbr+asigr
          endin

; MID CAR DOOR
          instr     13                      ; DRUM-LIKE SOUND
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-10         NOT USED
; P11      =    PAN
ioct      pow       2, (p7-2)
iorigpch  =         175                     ; REFERENCE FREQ OF THE CAR DOOR SAMPLE
imaxamp   =         0.005                   ; OVERALL AMP FACTOR
ipan      =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
ifreq     =         gipref*ioct*p5/p6       ; CALCULATE FREQUENCY OF NOTE
irelease  =         0                       ; TO EXTEND THE RELEASE PAST P3
p3        =         p3+irelease             ;

kenv      linseg    p4, p3-0.1, p4, 0.1, 0
aorig     diskin    "MidCarDr.aif", ifreq/iorigpch, 0
asig      =         aorig*imaxamp*kenv
asigl     =         asig*ipan*gklevell
asigr     =         asig*(1-ipan)*gklevelr
          outs      asigl*.68, asigr*.68
gaverbl   =         gaverbl+asigl*0.01
gaverbr   =         gaverbr+asigr*0.01
          endin

; VOICE-CONVOLVED GUITAR
          instr     14                      ; INSTRUMENT TO PLAY GUITAR CONVOLVED WITH VOICE SAMPLE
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
imaxamp   =         0.01                    ; OVERALL AMP FACTOR
iattack   =         0.001+p13*60/gitempo    ; CONVERT TO SECONDS
idecay    =         0.001+p14*60/gitempo    ; CONVERT TO SECONDS
ipeak     =         0.001+p15*60/gitempo    ; CONVERT TO SECONDS
igtrfreq  =         750                     ; ORIGINAL FREQ OF THE GUITAR SAMPLE
ivcfreq   =         750                     ; ORIGINAL FREQ OF THE CONVOLVED SAMPLE
idepth    =         0.5                     ; MAX DEPTH OF DELAY IN SECONDS
idelay1   linrand   idepth                  ; RANDOM DELAY TIMES UP TO IDEPTH
idelay2   linrand   idepth
idelay3   linrand   idepth
irelease  =         0.2                     ; TO EXTEND RELEASE PAST P3
p3        =         p3+irelease
; TRIANGULAR LOUDNESS ENVELOPE
kenv      linseg    0, iattack, p4, p3-iattack-idecay, p4, idecay, 0
kfreqndx  linseg    0, ipeak, 0.75, p3-ipeak, 1 ; LOOKUP SPLINE PITCH ENVELOPE
kfreq     tablei    kfreqndx, 3, 1          ; PITCH ENVELOPE
kfreq     =         kfreq*(istartp-iendp)+iendp
kpan      linseg    istartpan, ipeak, iendpan, p3-ipeak, iendpan
agtr      diskin    "warpgtrf.aif", kfreq/igtrfreq ; TIME-SHIFTED GUITAR SAMPLE
avc       diskin    "gtrvcfs4.aif", kfreq/ivcfreq ; VOICE-CONVOLVED GTR SAMPLE
agtr      tone      agtr, kfreq*1.5         ; lp filter gtr
ares      =         avc*2+agtr              ; AND MIX THEM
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
          outs      asigl*.68, asigr*.68
gaverbl   =         gaverbl+asigl*0.2
gaverbr   =         gaverbr+asigr*0.2
          endin

; BASS
          instr     15                      ; another instrument to distort electric bass sample
; p4       =    loudness
; p5-7     =    pitch num/den, oct
; p8-10         not used
; p11      =    start pan
; p12      =    end pan
; p13      =    brightness
ioct      pow       2, (p7-1)
iorigpch  =         113                     ; ORIGINAL FREQ OF THE BASS SAMPLE
imaxamp   =         0.01                    ; OVERALL AMP FACTOR
istartpan =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
iendpan   =         (p12+1)/2               ; PAN AT END OF NOTE
ifreq     =         gipref*ioct*p5/p6       ; CALCULATE FREQUENCY OF NOTE
irelease  =         0.05                    ; TO EXTEND THE RELEASE PAST P3
p3        =         p3+irelease             ;

kpan      linseg    istartpan, p3, iendpan
kenv      linseg    0, 0.02, p4, p3-irelease, p4, irelease, 0
asig      diskin    "BassA3.aif", ifreq/iorigpch, 0
asamp     tablei    ((asig/32768)+1)/2, 1, 1 ; NON-LINEAR DISTORTION LOOKUP
kfiltenv  linseg    ifreq*p13, 0.5, ifreq*p13/8, 0.5, ifreq*p13, p3-1, ifreq*p13
ares      butterlp  asamp, kfiltenv         ; LP FILTER SWEEP (ON LONG NOTES)
aorig     balance   ares, asamp             ; NORMALIZE AMPLITUDE
asig      =         asig*imaxamp*kenv
asigl     =         asig*kpan*gklevell
asigr     =         asig*(1-kpan)*gklevelr
          outs      asigl*.68, asigr*.68
gaverbl   =         gaverbl+asigl*0.5
gaverbr   =         gaverbr+asigr*0.5
          endin

; HIGH GTR
          instr     16                      ; INSTRUMENT TO PLAY A COMBED DISTORTED GUITAR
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
p3        =         p3 + irelease

kenv      linseg    0, p12, p4, p3-0.06, 0
asamp     diskin    "disgtrA4.aif", ifreq/(4*iorigpch), 0
acomb     comb      asamp, 99, 1/ifreq      ; FILTER OUT EVERYTHING BUT HARMONICS
asigf     butterlp  acomb, ifreq*p13        ; LP FILTER, P13 IS BRIGHTNESS
asigh     butterhp  asigf, ifreq/2          ; ALSO HP
asig      balance   asigh, asamp            ; NORMALIZE AMPLITUDE
asig      =         asig*imaxamp*kenv
asigl     =         asig*ipan*gklevell
asigr     =         asig*(1-ipan)*gklevelr
          outs      asigl*.68, asigr*.68
gaverbl   =         gaverbl+ asigl*0.2
gaverbr   =         gaverbr+asigr*0.2
          endin

; BREAKING GLASS
          instr     17                      ; INSTRUMENT TO BANDPASS HARMONICS FROM A BREAKING GLASS SAMPLE
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-10         NOT USED
; P11      =    PAN
; P12      =    ATTACK
; P13      =    BRIGHTNESS
ioct      pow       2, p7+1
; iorigpch      =         3520                ;REFERENCE FREQ OF THE GLASS SAMPLE
ipan      =         (p11+1)/2               ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
imaxamp   =         0.005                   ; OVERALL AMP FACTOR
ifreq     =         gipref*ioct*p5/p6       ; CALCULATE FREQUENCY OF NOTE
irelease  =         0.2                     ; TO EXTEND THE RELEASE PAST P3
p3        =         p3 + irelease

kenv      linseg    0, p12, p4, p3-0.06, 0
asamp     diskin    "glass.aif", 1, 0.2
asamp     butterhp  asamp, ifreq/2          ; ELIMINATE ANYTHING BELOW FUND.
ah2       butterbp  asamp, ifreq*2, 50      ; RESONATE HARMONICS 2-19
ah3       butterbp  asamp, ifreq*3, 50      ; IN PARALLEL
ah4       butterbp  asamp, ifreq*4, 50      ; COMB COULD DO SOMETHING SIMILAR
ah5       butterbp  asamp, ifreq*5, 50      ; BUT PROVED TOO UNSTABLE
ah6       butterbp  asamp, ifreq*6, 50
ah7       butterbp  asamp, ifreq*7, 50
ah8       butterbp  asamp, ifreq*8, 50
ah9       butterbp  asamp, ifreq*9, 50
ah10      butterbp  asamp, ifreq*10, 50
ah11      butterbp  asamp, ifreq*11, 50
ah12      butterbp  asamp, ifreq*12, 50
ah13      butterbp  asamp, ifreq*13, 50
ah14      butterbp  asamp, ifreq*14, 50
ah15      butterbp  asamp, ifreq*15, 50
ah16      butterbp  asamp, ifreq*16, 50
ah17      butterbp  asamp, ifreq*17, 50
ah18      butterbp  asamp, ifreq*18, 50
ah19      butterbp  asamp, ifreq*19, 50
asig      =         ah2+ah3+ah4+ah5+ah6+ah7+ah8+ah9+ah10+ah11+ah12+ah13+ah14+ah15+ah16+ah17+ah18+ah19+asamp*0.5 ; mix the harmonics with original
asig      balance   asig, asamp             ; NORMALIZE AMPLITUDE
asig      =         asig*imaxamp*kenv
asigl     =         asig*ipan*gklevell
asigr     =         asig*(1-ipan)*gklevelr
          outs      asigl*.68, asigr*.68
gaverbl   =         gaverbl+ asigl*0.2
gaverbr   =         gaverbr+asigr*0.2
          endin

; REVERB
          instr     99                      ; REVERB INSTRUMENT, RUNS ALWAYS, MUST BE NUMBERED LAST
averbl    reverb    gaverbl, 2              ; USE DIFFERENT REVERB ALGORITHMS
averbr    reverb2   gaverbr, 1.5, 0.3       ; FOR LEFT AND RIGHT CHANNELS
          outs      (averbl*0.2+averbr*0.05)*.68, (averbl*0.05+averbr*0.2)*.68
gaverbl   =         0                       ; REINITIALIZE GLOBAL REVERB VARIABLES
gaverbr   =         0
          endin
</CsInstruments>
<CsScore>
; Score file for part 7 of highway 70 by bill alves (c)1997

; DISTORTION LOOKUP FOR BASS INSTR
f 1 0 256 7 -1 100 -1 56 1 100 1
; SPLINE PITCH ENVELOPE FOR DOPPLER
f 2 0 4096 8 1 2301 0.86 897 0.55 468 0 182 0.01 248 0
; SPLINE PITCH ENVELOPE FOR SUSTAIN
f 3 0 4096 8 1 204 0.1 1024 0 1024 0
; SINE WAVE FOR MODULATION
f 4 0 8192 10 1

t 0.000 212.001 18.00 209 21.00 200  ; SLIGHT RITARD AT END

; SECTION 7 -- MEASURE 317
i 1 0  0 13.75  ; PITCH REF = A 1ST OCTAVE (A=440)
i 1 27 0 22.00  ; PITCH REF = F (8/5) FOR HARMONIC CHANGE
i 1 45 0 13.75  ; PITCH REF = BACK TO A
i 1 63 0 22.00  ; PITCH REF = F (8/5) FOR HARMONIC CHANGE
i 1 81 0 13.75  ; PITCH REF = BACK TO A

i 2 0   0.001 0.6  0.6  0.6  0.6  ; OVERALL VOLUME FACTOR START
i 2 15  12    0.6  0.6  0.75 0.75  ; SMALL CRESCENDO BEATS 15 - 27
i 2 45  5     0.75 0.75 0.6  0.6  ; LEVEL DOWN BEATS 45 - 50
i 2 100 7.9   0.6  0.6  0.9  0.9  ; SMALL CRESCENDO BEATS 100-108
i 2 108 18.6  0.9  0.9  1.15 1.15  ; CRESCENDO TO END CHORD
i 2 127 4.9   1.15 1.15 0.3  0.3  ; AND FADE OUT
i 2 132 8     0.3  0.3  0.01 0.01

i 99 0 150  ; TURN ON REVERB

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 3     45.000  4.500 80   7     4     7   0   0     0   0.2 0      5
i 3     49.500  1.500 80   11    8     7   0   0     0   0.2 0      5
i 3     51.000  3.000 80   3     2     7   0   0     0   0.2 0      5
i 3     54.000  1.500 80   5     4     7   0   0     0   0.2 0      5
i 3     55.500  3.000 80   11    8     7   0   0     0   0.2 0      5
i 3     58.500  1.500 80   1     1     7   0   0     0   0.2 0      5
i 3     60.000  1.500 80   5     4     7   0   0     0   0.2 0      5
i 3     61.500  1.500 80   11    8     7   0   0     0   0.2 0      5
i 3     63.000  4.500 80   9     8     7   0   0     0   0.2 0      5
i 3     67.500  1.500 80   3     2     6   0   0     0   0.2 0      5
i 3     69.000  3.000 80   7     4     6   0   0     0   0.2 0      5
i 3     72.000  1.500 80   21    16    6   0   0     0   0.2 0      5
i 3     73.500  3.000 80   3     2     6   0   0     0   0.2 0      5
i 3     76.500  1.500 80   5     4     6   0   0     0   0.2 0      5
i 3     78.000  1.500 80   21    16    6   0   0     0   0.2 0      5
i 3     79.500  1.500 80   3     2     6   0   0     0   0.2 0      5
i 3     81.000  4.500 80   7     4     7   0   0     0   0.2 0      5
i 3     85.500  1.500 80   11    8     7   0   0     0   0.2 0      5
i 3     87.000  3.000 80   3     2     7   0   0     0   0.2 0      5
i 3     90.000  1.500 80   5     4     7   0   0     0   0.2 0      5
i 3     91.500  3.000 80   11    8     7   0   0     0   0.2 0      5
i 3     94.500  3.000 80   7     4     7   0   0     0   0.2 0      5
i 3     97.500  1.500 80   11    8     7   0   0     0   0.2 0      5
i 3     99.000  3.000 80   3     2     7   0   0     0   0.2 0      5
i 3     102.000 1.500 80   5     4     7   0   0     0   0.2 0      5
i 3     103.500 3.000 80   11    8     7   0   0     0   0.2 0      5
i 3     106.500 1.500 80   1     1     7   0   0     0   0.2 0      5

i 3 108.000 1.500 180 7 4 7 0 0 0 -1  0 5
i 3 109.500 0.500 180 1 1 8 0 0 0 1   0 5
i 3 110.500 0.500 180 7 4 7 0 0 0 -1  0 5
i 3 112.000 0.500 180 7 4 7 0 0 0 -1  0 5
i 3 113.000 0.500 180 1 1 8 0 0 0 1   0 5
i 3 114.000 1.500 180 7 4 7 0 0 0 -1  0 5
i 3 115.500 0.500 180 1 1 8 0 0 0 1   0 5
i 3 116.500 0.500 180 7 4 7 0 0 0 -1  0 5
i 3 118.000 0.500 180 1 1 8 0 0 0 1   0 5
i 3 119.000 0.500 180 7 4 7 0 0 0 0   0 5
i 3 120.000 0.500 180 3 2 7 0 0 0 -1  0 5
i 3 121.000 1.500 180 1 1 7 0 0 0 0.2 0 5
i 3 121.000 1.500 180 1 1 8 0 0 0 0.2 0 5
i 3 122.500 0.500 180 1 1 7 0 0 0 0.2 0 5
i 3 122.500 0.500 180 1 1 8 0 0 0 0.2 0 5
i 3 124.000 0.500 180 1 1 7 0 0 0 0.2 0 5
i 3 124.000 0.500 180 1 1 8 0 0 0 0.2 0 5
i 3 126.500 0.500 100 1 1 7 0 0 0 0.2 0 5
i 3 126.500 0.500 100 1 1 8 0 0 0 0.2 0 5

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 10    121.000 1.500 80   1     1     7   0   0     0   0.2 0.5    2
i 10    121.000 1.500 80   1     1     8   0   0     0   0.2 0.5    2
i 10    122.500 0.500 80   1     1     7   0   0     0   0.2 0.5    2
i 10    122.500 0.500 80   1     1     8   0   0     0   0.2 0.5    2
i 10    124.000 0.500 80   1     1     7   0   0     0   0.2 0.5    2
i 10    124.000 0.500 80   1     1     8   0   0     0   0.2 0.5    2
i 10    126.500 0.500 50   1     1     7   0   0     0   0.2 0.5    2
i 10    126.500 0.500 50   1     1     8   0   0     0   0.2 0.5    2

; 1   2         3    4    5    6    7    8    9    10   11   12   13   14   15
; instr start dur   loud pitch ratio oct end pitch oct pan   endpan attack decay peak
i 14    0.000 26.00 150  1     1     6   1   1     6   -0.25 -0.25  13     13    13
i 14    0.000 26.00 150  3     2     6   3   2     6   0.5   0.5    13     13    13
i 14    0.000 26.00 150  7     4     6   7   4     6   -0.75 -0.75  13     13    13
i 14    0.000 26.00 150  1     1     7   1   1     7   1     1      13     13    13
i 14    0.000 26.00 150  5     4     8   5   4     8   -1    -1     13     13    13
i 14    0.000 26.00 150  11    8     7   11  8     7   0.75  0.75   13     13    13
i 14    0.000 26.00 150  3     2     8   3   2     8   -0.5  -0.5   13     13    13
i 14    0.000 26.00 150  7     4     7   7   4     7   0.25  0.25   13     13    13
i 14    0.000 26.00 150  1     1     9   1   1     9   0     0      13     13    13

i 14 45.00 20.00 70 1  1 6 1  1 6 -0.25 -0.25 4 13 13
i 14 45.00 20.00 70 3  2 6 3  2 6 0.5   0.5   4 13 13
i 14 45.00 20.00 70 7  4 6 7  4 6 -0.75 -0.75 4 13 13
i 14 45.00 20.00 70 1  1 7 1  1 7 1     1     4 13 13
i 14 45.00 20.00 70 5  4 8 5  4 8 -1    -1    4 13 13
i 14 45.00 20.00 70 11 8 7 11 8 7 0.75  0.75  4 13 13
i 14 45.00 20.00 70 3  2 8 3  2 8 -0.5  -0.5  4 13 13
i 14 45.00 20.00 70 7  4 7 7  4 7 0.25  0.25  4 13 13
i 14 45.00 20.00 70 1  1 9 1  1 9 0     0     4 13 13

i 14 45.00 27.10 100 1  1 6 1  1 6 -0.25 -0.25 27 0.1 30
i 14 45.00 27.10 100 3  2 6 3  2 6 0.5   0.5   27 0.1 30
i 14 45.00 27.10 100 7  4 6 7  4 6 -0.75 -0.75 27 0.1 30
i 14 45.00 27.10 100 1  1 7 1  1 7 1     1     27 0.1 30
i 14 45.00 27.10 100 5  4 8 5  4 8 -1    -1    27 0.1 30
i 14 45.00 27.10 100 11 8 7 11 8 7 0.75  0.75  27 0.1 30
i 14 45.00 27.10 100 3  2 8 3  2 8 -0.5  -0.5  27 0.1 30
i 14 45.00 27.10 100 7  4 7 7  4 7 0.25  0.25  27 0.1 30
i 14 45.00 27.10 100 1  1 9 1  1 9 0     0     27 0.1 30

i 14 45.000  4.500 80 7  4  7 7  4  7 -0.2 -0.2 0.1 0.7 0.1
i 14 49.500  1.500 80 11 8  7 11 8  7 -0.2 -0.2 0.1 0.7 0.1
i 14 51.000  3.000 80 3  2  7 3  2  7 -0.2 -0.2 0.1 0.7 0.1
i 14 54.000  1.500 80 5  4  7 5  4  7 -0.2 -0.2 0.1 0.7 0.1
i 14 55.500  3.000 80 11 8  7 11 8  7 -0.2 -0.2 0.1 0.7 0.1
i 14 58.500  1.500 80 1  1  7 1  1  7 -0.2 -0.2 0.1 0.7 0.1
i 14 60.000  1.500 80 5  4  7 5  4  7 -0.2 -0.2 0.1 0.7 0.1
i 14 61.500  1.500 80 11 8  7 11 8  7 -0.2 -0.2 0.1 0.7 0.1
i 14 63.000  4.500 80 9  8  7 9  8  7 -0.2 -0.2 0.1 0.7 0.1
i 14 67.500  1.500 80 3  2  6 3  2  6 -0.2 -0.2 0.1 0.7 0.1
i 14 69.000  3.000 80 7  4  6 7  4  6 -0.2 -0.2 0.1 0.7 0.1
i 14 72.000  1.500 20 21 16 6 21 16 6 -0.2 -0.2 0.1 0.7 0.1
i 14 73.500  3.000 80 3  2  6 3  2  6 -0.2 -0.2 0.1 0.7 0.1
i 14 76.500  1.500 80 5  4  6 5  4  6 -0.2 -0.2 0.1 0.7 0.1
i 14 78.000  1.500 80 21 16 6 21 16 6 -0.2 -0.2 0.1 0.7 0.1
i 14 79.500  1.500 80 3  2  6 3  2  6 -0.2 -0.2 0.1 0.7 0.1
i 14 81.000  4.500 80 7  4  7 7  4  7 -0.2 -0.2 0.1 0.7 0.1
i 14 85.500  1.500 80 11 8  7 11 8  7 -0.2 -0.2 0.1 0.7 0.1
i 14 87.000  3.000 80 3  2  7 3  2  7 -0.2 -0.2 0.1 0.7 0.1
i 14 90.000  1.500 80 5  4  7 5  4  7 -0.2 -0.2 0.1 0.7 0.1
i 14 91.500  3.000 20 11 8  7 11 8  7 -0.2 -0.2 0.1 0.7 0.1
i 14 94.500  3.000 20 7  4  7 7  4  7 -0.2 -0.2 0.1 0.7 0.1
i 14 97.500  1.500 80 11 8  7 11 8  7 -0.2 -0.2 0.1 0.7 0.1
i 14 99.000  3.000 80 3  2  7 3  2  7 -0.2 -0.2 0.1 0.7 0.1
i 14 102.000 1.500 80 5  4  7 5  4  7 -0.2 -0.2 0.1 0.7 0.1
i 14 103.500 3.000 80 11 8  7 11 8  7 -0.2 -0.2 0.1 0.7 0.1
i 14 106.500 1.500 80 1  1  7 1  1  7 -0.2 -0.2 0.1 0.7 0.1

i 4 0.000 27.00 50 1  1 3 1  1 3 0     0     13 13  13.5
i 4 0.000 20.00 30 1  1 6 1  1 6 -0.25 -0.25 21 0.5 19
i 4 0.000 20.00 30 3  2 6 3  2 6 0.5   0.5   21 0.5 19
i 4 0.000 20.00 30 7  4 6 7  4 6 -0.75 -0.75 21 0.5 19
i 4 0.000 20.00 30 1  1 7 1  1 7 1     1     21 0.5 19
i 4 0.000 20.00 30 5  4 8 5  4 8 -1    -1    21 0.5 19
i 4 0.000 20.00 30 11 8 7 11 8 7 0.75  0.75  21 0.5 19
i 4 0.000 20.00 30 3  2 8 3  2 8 -0.5  -0.5  21 0.5 19
i 4 0.000 20.00 30 7  4 7 7  4 7 0.25  0.25  21 0.5 19
i 4 0.000 20.00 30 1  1 9 1  1 9 0     0     21 0.5 19

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start  dur   loud pitch ratio oct end pitch oct pan attack bright
i 6     9.000  4.500 300  7     4     6   0   0     0   0   0.06   5
i 6     9.000  4.500 300  7     4     4   0   0     0   0   0.06   5
i 6     13.500 1.500 300  11    8     6   0   0     0   0   0.06   5
i 6     13.500 1.500 300  11    8     4   0   0     0   0   0.06   5
i 6     15.000 3.000 300  3     2     6   0   0     0   0   0.06   5
i 6     15.000 3.000 300  3     2     4   0   0     0   0   0.06   5
i 6     18.000 1.500 300  5     4     6   0   0     0   0   0.06   5
i 6     18.000 1.500 300  5     4     4   0   0     0   0   0.06   5
i 6     19.500 3.000 300  11    8     6   0   0     0   0   0.06   5
i 6     19.500 3.000 300  11    8     4   0   0     0   0   0.06   5
i 6     22.500 1.500 300  1     1     6   0   0     0   0   0.06   5
i 6     22.500 1.500 300  1     1     4   0   0     0   0   0.06   5
i 6     24.000 1.500 300  5     4     6   0   0     0   0   0.06   5
i 6     24.000 1.500 300  5     4     4   0   0     0   0   0.06   5
i 6     25.500 1.500 300  11    8     6   0   0     0   0   0.06   5
i 6     25.500 1.500 300  11    8     4   0   0     0   0   0.06   5
i 6     27.000 4.500 300  9     8     6   0   0     0   0   0.06   5
i 6     27.000 4.500 300  9     8     4   0   0     0   0   0.06   5
i 6     31.500 1.500 300  3     2     5   0   0     0   0   0.06   5
i 6     31.500 1.500 300  3     2     3   0   0     0   0   0.06   5
i 6     33.000 3.000 300  7     4     5   0   0     0   0   0.06   5
i 6     33.000 3.000 300  7     4     3   0   0     0   0   0.06   5
i 6     36.000 1.500 300  21    16    5   0   0     0   0   0.06   5
i 6     36.000 1.500 300  21    16    3   0   0     0   0   0.06   5
i 6     37.500 3.000 300  3     2     5   0   0     0   0   0.06   5
i 6     37.500 3.000 300  3     2     3   0   0     0   0   0.06   5
i 6     40.500 1.500 300  5     4     5   0   0     0   0   0.06   5
i 6     40.500 1.500 300  5     4     3   0   0     0   0   0.06   5
i 6     42.000 1.500 300  21    16    5   0   0     0   0   0.06   5
i 6     42.000 1.500 300  21    16    3   0   0     0   0   0.06   5
i 6     43.500 1.500 300  3     2     5   0   0     0   0   0.06   5
i 6     43.500 1.500 300  3     2     3   0   0     0   0   0.06   5

i 6 45.000  4.500 120 5  4  6 0 0 0 0 0.05 2
i 6 45.000  4.500 120 3  2  6 0 0 0 0 0.05 2
i 6 45.000  4.500 300 7  4  6 0 0 0 0 0.05 2
i 6 45.000  4.500 300 7  4  5 0 0 0 0 0.05 2
i 6 49.500  1.500 120 11 8  5 0 0 0 0 0.05 2
i 6 49.500  1.500 120 1  1  6 0 0 0 0 0.05 2
i 6 49.500  1.500 120 5  4  6 0 0 0 0 0.05 2
i 6 49.500  1.500 300 11 8  6 0 0 0 0 0.05 2
i 6 49.500  1.500 300 11 8  5 0 0 0 0 0.05 2
i 6 51.000  3.000 120 3  2  5 0 0 0 0 0.05 2
i 6 51.000  3.000 120 7  4  5 0 0 0 0 0.05 2
i 6 51.000  3.000 120 5  4  6 0 0 0 0 0.05 2
i 6 51.000  3.000 300 3  2  6 0 0 0 0 0.05 2
i 6 51.000  3.000 300 3  2  5 0 0 0 0 0.05 2
i 6 54.000  1.500 120 5  4  5 0 0 0 0 0.05 2
i 6 54.000  1.500 120 3  2  5 0 0 0 0 0.05 2
i 6 54.000  1.500 120 1  1  6 0 0 0 0 0.05 2
i 6 54.000  1.500 300 5  4  6 0 0 0 0 0.05 2
i 6 54.000  1.500 300 5  4  5 0 0 0 0 0.05 2
i 6 55.500  3.000 120 11 8  5 0 0 0 0 0.05 2
i 6 55.500  3.000 120 1  1  6 0 0 0 0 0.05 2
i 6 55.500  3.000 120 5  4  6 0 0 0 0 0.05 2
i 6 55.500  3.000 300 11 8  6 0 0 0 0 0.05 2
i 6 55.500  3.000 300 11 8  5 0 0 0 0 0.05 2
i 6 58.500  1.500 300 1  1  5 0 0 0 0 0.05 2
i 6 58.500  1.500 300 1  1  6 0 0 0 0 0.05 2
i 6 60.000  1.500 300 5  4  5 0 0 0 0 0.05 2
i 6 60.000  1.500 300 5  4  6 0 0 0 0 0.05 2
i 6 61.500  1.500 300 11 8  5 0 0 0 0 0.05 2
i 6 61.500  1.500 300 11 8  6 0 0 0 0 0.05 2
i 6 63.000  4.500 120 9  8  5 0 0 0 0 0.05 2
i 6 63.000  4.500 120 3  2  5 0 0 0 0 0.05 2
i 6 63.000  4.500 120 7  4  5 0 0 0 0 0.05 2
i 6 63.000  4.500 300 9  8  6 0 0 0 0 0.05 2
i 6 63.000  4.500 300 9  8  5 0 0 0 0 0.05 2
i 6 67.500  1.500 120 3  2  4 0 0 0 0 0.05 2
i 6 67.500  4.500 120 7  4  4 0 0 0 0 0.05 2
i 6 67.500  1.500 120 5  4  5 0 0 0 0 0.05 2
i 6 67.500  1.500 300 3  2  4 0 0 0 0 0.05 2
i 6 67.500  1.500 300 3  2  5 0 0 0 0 0.05 2
i 6 69.000  3.000 120 9  8  5 0 0 0 0 0.05 2
i 6 69.000  3.000 120 3  2  5 0 0 0 0 0.05 2
i 6 69.000  3.000 300 7  4  5 0 0 0 0 0.05 2
i 6 69.000  3.000 300 7  4  4 0 0 0 0 0.05 2
i 6 72.000  1.500 120 21 16 4 0 0 0 0 0.05 2
i 6 72.000  1.500 120 7  4  4 0 0 0 0 0.05 2
i 6 72.000  1.500 120 9  8  5 0 0 0 0 0.05 2
i 6 72.000  1.500 300 21 16 5 0 0 0 0 0.05 2
i 6 72.000  1.500 300 21 16 4 0 0 0 0 0.05 2
i 6 73.500  3.000 120 3  2  4 0 0 0 0 0.05 2
i 6 73.500  3.000 120 1  1  5 0 0 0 0 0.05 2
i 6 73.500  4.500 120 5  4  5 0 0 0 0 0.05 2
i 6 73.500  3.000 300 3  2  4 0 0 0 0 0.05 2
i 6 73.500  3.000 300 3  2  5 0 0 0 0 0.05 2
i 6 76.500  1.500 300 5  4  4 0 0 0 0 0.05 2
i 6 76.500  1.500 300 5  4  5 0 0 0 0 0.05 2
i 6 78.000  1.500 300 21 16 4 0 0 0 0 0.05 2
i 6 78.000  1.500 300 21 16 5 0 0 0 0 0.05 2
i 6 79.500  1.500 300 3  2  4 0 0 0 0 0.05 2
i 6 79.500  1.500 300 3  2  5 0 0 0 0 0.05 2
i 6 81.000  4.500 120 7  4  5 0 0 0 0 0.05 2
i 6 81.000  4.500 120 5  4  6 0 0 0 0 0.05 2
i 6 81.000  4.500 120 3  2  6 0 0 0 0 0.05 2
i 6 81.000  4.500 300 7  4  6 0 0 0 0 0.05 2
i 6 81.000  4.500 300 7  4  5 0 0 0 0 0.05 2
i 6 85.500  1.500 120 11 8  5 0 0 0 0 0.05 2
i 6 85.500  1.500 120 1  1  6 0 0 0 0 0.05 2
i 6 85.500  1.500 120 5  4  6 0 0 0 0 0.05 2
i 6 85.500  1.500 300 11 8  6 0 0 0 0 0.05 2
i 6 85.500  1.500 300 11 8  5 0 0 0 0 0.05 2
i 6 87.000  3.000 120 3  2  5 0 0 0 0 0.05 2
i 6 87.000  3.000 120 7  4  5 0 0 0 0 0.05 2
i 6 87.000  3.000 120 5  4  6 0 0 0 0 0.05 2
i 6 87.000  3.000 300 3  2  6 0 0 0 0 0.05 2
i 6 87.000  3.000 300 3  2  5 0 0 0 0 0.05 2
i 6 90.000  1.500 120 5  4  5 0 0 0 0 0.05 2
i 6 90.000  1.500 120 3  2  5 0 0 0 0 0.05 2
i 6 90.000  1.500 120 1  1  6 0 0 0 0 0.05 2
i 6 90.000  1.500 300 5  4  5 0 0 0 0 0.05 2
i 6 90.000  1.500 300 5  4  6 0 0 0 0 0.05 2
i 6 91.500  3.000 120 11 8  5 0 0 0 0 0.05 2
i 6 91.500  3.000 120 1  1  6 0 0 0 0 0.05 2
i 6 91.500  3.000 120 5  4  6 0 0 0 0 0.05 2
i 6 91.500  3.000 300 11 8  5 0 0 0 0 0.05 2
i 6 91.500  3.000 300 11 8  6 0 0 0 0 0.05 2
i 6 94.500  3.000 120 7  4  5 0 0 0 0 0.05 2
i 6 94.500  0.500 120 5  4  6 0 0 0 0 0.05 2
i 6 94.500  0.500 120 3  2  6 0 0 0 0 0.05 2
i 6 94.500  3.000 300 7  4  5 0 0 0 0 0.05 2
i 6 94.500  3.000 300 7  4  6 0 0 0 0 0.05 2
i 6 97.500  1.500 120 11 8  5 0 0 0 0 0.05 2
i 6 97.500  1.500 120 1  1  6 0 0 0 0 0.05 2
i 6 97.500  1.500 120 5  4  6 0 0 0 0 0.05 2
i 6 97.500  1.500 300 11 8  5 0 0 0 0 0.05 2
i 6 97.500  1.500 300 11 8  6 0 0 0 0 0.05 2
i 6 99.000  4.500 120 3  2  5 0 0 0 0 0.05 2
i 6 99.000  3.000 120 7  4  5 0 0 0 0 0.05 2
i 6 99.000  4.500 120 5  4  6 0 0 0 0 0.05 2
i 6 99.000  3.000 300 3  2  5 0 0 0 0 0.05 2
i 6 99.000  3.000 300 3  2  6 0 0 0 0 0.05 2
i 6 102.000 1.500 120 5  4  5 0 0 0 0 0.05 2
i 6 102.000 1.500 120 1  1  6 0 0 0 0 0.05 2
i 6 102.000 1.500 120 3  2  5 0 0 0 0 0.05 2
i 6 102.000 1.500 300 5  4  5 0 0 0 0 0.05 2
i 6 102.000 1.500 300 5  4  6 0 0 0 0 0.05 2
i 6 103.500 3.000 120 11 8  5 0 0 0 0 0.05 2
i 6 103.500 3.000 120 1  1  6 0 0 0 0 0.05 2
i 6 103.500 3.000 120 5  4  6 0 0 0 0 0.05 2
i 6 103.500 3.000 300 11 8  5 0 0 0 0 0.05 2
i 6 103.500 3.000 300 11 8  6 0 0 0 0 0.05 2
i 6 106.500 1.500 120 1  1  5 0 0 0 0 0.05 2
i 6 106.500 1.500 120 5  4  5 0 0 0 0 0.05 2
i 6 106.500 1.500 120 3  2  5 0 0 0 0 0.05 2
i 6 106.500 1.500 300 1  1  5 0 0 0 0 0.05 2
i 6 106.500 1.500 300 1  1  6 0 0 0 0 0.05 2

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start   dur   loud pitch ratio oct end pitch oct pan  attack bright
i 15    108.000 1.500 40   7     4     5   0   0     0   -0.8 0      5
i 15    108.000 1.500 40   5     4     6   0   0     0   -0.8 0      5
i 15    108.000 1.500 40   11    8     6   0   0     0   -0.8 0      5
i 15    108.000 1.500 40   3     2     6   0   0     0   -0.8 0      5
i 15    108.000 1.500 40   7     4     6   0   0     0   -0.8 0      5
i 15    109.500 0.500 40   1     1     6   0   0     0   0.8  0      5
i 15    109.500 0.500 40   5     4     6   0   0     0   0.8  0      5
i 15    109.500 0.500 40   11    8     6   0   0     0   0.8  0      5
i 15    109.500 0.500 40   3     2     6   0   0     0   0.8  0      5
i 15    109.500 0.500 40   1     1     7   0   0     0   0.8  0      5
i 15    110.500 0.500 40   7     4     5   0   0     0   -0.8 0      5
i 15    110.500 0.500 40   5     4     6   0   0     0   -0.8 0      5
i 15    110.500 0.500 40   11    8     6   0   0     0   -0.8 0      5
i 15    110.500 0.500 40   3     2     6   0   0     0   -0.8 0      5
i 15    110.500 0.500 40   7     4     6   0   0     0   -0.8 0      5
i 15    112.000 0.500 40   7     4     5   0   0     0   -0.8 0      5
i 15    112.000 0.500 40   5     4     6   0   0     0   -0.8 0      5
i 15    112.000 0.500 40   11    8     6   0   0     0   -0.8 0      5
i 15    112.000 0.500 40   3     2     6   0   0     0   -0.8 0      5
i 15    112.000 0.500 40   7     4     6   0   0     0   -0.8 0      5
i 15    113.000 0.500 40   1     1     6   0   0     0   0.8  0      5
i 15    113.000 0.500 40   5     4     6   0   0     0   0.8  0      5
i 15    113.000 0.500 40   11    8     6   0   0     0   0.8  0      5
i 15    113.000 0.500 40   3     2     6   0   0     0   0.8  0      5
i 15    113.000 0.500 40   1     1     7   0   0     0   0.8  0      5
i 15    114.000 1.500 40   7     4     5   0   0     0   -0.8 0      5
i 15    114.000 1.500 40   5     4     6   0   0     0   -0.8 0      5
i 15    114.000 1.500 40   11    8     6   0   0     0   -0.8 0      5
i 15    114.000 1.500 40   3     2     6   0   0     0   -0.8 0      5
i 15    114.000 1.500 40   7     4     6   0   0     0   -0.8 0      5
i 15    115.500 0.500 40   1     1     6   0   0     0   0.8  0      5
i 15    115.500 0.500 40   5     4     6   0   0     0   0.8  0      5
i 15    115.500 0.500 40   11    8     6   0   0     0   0.8  0      5
i 15    115.500 0.500 40   3     2     6   0   0     0   0.8  0      5
i 15    115.500 0.500 40   1     1     7   0   0     0   0.8  0      5
i 15    116.500 0.500 40   7     4     5   0   0     0   -0.8 0      5
i 15    116.500 0.500 40   5     4     6   0   0     0   -0.8 0      5
i 15    116.500 0.500 40   11    8     6   0   0     0   -0.8 0      5
i 15    116.500 0.500 40   3     2     6   0   0     0   -0.8 0      5
i 15    116.500 0.500 40   7     4     6   0   0     0   -0.8 0      5
i 15    118.000 0.500 40   1     1     6   0   0     0   0.8  0      5
i 15    118.000 0.500 40   5     4     6   0   0     0   0.8  0      5
i 15    118.000 0.500 40   11    8     6   0   0     0   0.8  0      5
i 15    118.000 0.500 40   3     2     6   0   0     0   0.8  0      5
i 15    118.000 0.500 40   1     1     7   0   0     0   0.8  0      5
i 15    119.000 0.500 40   7     4     5   0   0     0   0    0      5
i 15    119.000 0.500 40   5     4     6   0   0     0   0    0      5
i 15    119.000 0.500 40   11    8     6   0   0     0   0    0      5
i 15    119.000 0.500 40   3     2     6   0   0     0   0    0      5
i 15    119.000 0.500 40   7     4     6   0   0     0   0    0      5
i 15    120.000 0.500 40   3     2     5   0   0     0   -0.8 0      5
i 15    120.000 0.500 40   1     1     6   0   0     0   -0.8 0      5
i 15    120.000 0.500 40   5     4     6   0   0     0   -0.8 0      5
i 15    120.000 0.500 40   11    8     6   0   0     0   -0.8 0      5
i 15    120.000 0.500 40   3     2     6   0   0     0   -0.8 0      5
i 15    121.000 1.500 40   1     1     6   0   0     0   -0.2 0      5
i 15    121.000 1.500 40   1     1     7   0   0     0   -0.2 0      5
i 15    122.500 0.500 40   1     1     6   0   0     0   -0.2 0      5
i 15    122.500 0.500 40   1     1     7   0   0     0   -0.2 0      5
i 15    124.000 0.500 40   1     1     6   0   0     0   -0.2 0      5
i 15    124.000 0.500 40   1     1     7   0   0     0   -0.2 0      5
i 15    126.500 0.500 25   1     1     6   0   0     0   -0.2 0      5
i 15    126.500 0.500 25   1     1     7   0   0     0   -0.2 0      5

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 7     0.000   0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     0.500   0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     1.000   0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     1.500   0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     2.000   0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     2.500   0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     3.000   0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     3.500   0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     4.000   0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     4.500   0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     5.000   0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     5.500   0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     6.000   0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     6.500   0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     7.000   0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     7.500   0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     8.000   0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     8.500   0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     9.000   0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     9.500   0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     10.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     10.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     11.000  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     11.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     12.000  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     12.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     13.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     13.500  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     14.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     14.500  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     15.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     15.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     16.000  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     16.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     17.000  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     17.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     18.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     18.500  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     19.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     19.500  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     20.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     20.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     21.000  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     21.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     22.000  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     22.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     23.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     23.500  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     24.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     24.500  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     25.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     25.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     26.000  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     26.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     27.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     27.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     28.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     28.500  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     29.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     29.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     30.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     30.500  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     31.000  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     31.500  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     32.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     32.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     33.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     33.500  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     34.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     34.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     35.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     35.500  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     36.000  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     36.500  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     37.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     37.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     38.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     38.500  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     39.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     39.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     40.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     40.500  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     41.000  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     41.500  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     42.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     42.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     43.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     43.500  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     44.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     44.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     45.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     45.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     46.000  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     46.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     47.000  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     47.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     48.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     48.500  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     49.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     49.500  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     50.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     50.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     51.000  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     51.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     52.000  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     52.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     53.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     53.500  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     54.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     54.500  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     55.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     55.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     56.000  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     56.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     57.000  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     57.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     58.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     58.500  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     59.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     59.500  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     60.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     60.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     61.000  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     61.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     62.000  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     62.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     63.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     63.500  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     64.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     64.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     65.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     65.500  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     66.000  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     66.500  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     67.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     67.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     68.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     68.500  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     69.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     69.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     70.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     70.500  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     71.000  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     71.500  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     72.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     72.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     73.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     73.500  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     74.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     74.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     75.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     75.500  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     76.000  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     76.500  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     77.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     77.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     78.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     78.500  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     79.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     79.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     80.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     80.500  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     81.000  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     81.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     82.000  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     82.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     83.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     83.500  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     84.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     84.500  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     85.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     85.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     86.000  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     86.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     87.000  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     87.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     88.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     88.500  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     89.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     89.500  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     90.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     90.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     91.000  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     91.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     92.000  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     92.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     93.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     93.500  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     94.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     94.500  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     95.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     95.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     96.000  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     96.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     97.000  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     97.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     98.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     98.500  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     99.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     99.500  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     100.000 0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     100.500 0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     101.000 0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     101.500 0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     102.000 0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     102.500 0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     103.000 0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     103.500 0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     104.000 0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     104.500 0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     105.000 0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     105.500 0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     106.000 0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     106.500 0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     107.000 0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     107.500 0.500 64   1     1     6   0   0     0   1   0.02   4

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 7     0.000   0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     0.750   0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     1.500   0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     2.000   0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     2.500   0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     3.250   0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     4.000   0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     4.500   0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     5.000   0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     5.750   0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     6.500   0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     7.000   0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     7.500   0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     8.250   0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     9.000   0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     9.500   0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     10.000  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     10.750  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     11.500  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     12.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     12.500  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     13.250  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     14.000  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     14.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     15.000  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     15.750  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     16.500  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     17.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     17.500  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     18.250  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     19.000  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     19.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     20.000  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     20.750  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     21.500  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     22.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     22.500  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     23.250  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     24.000  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     24.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     25.000  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     25.750  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     26.500  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     27.000  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     27.500  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     28.250  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     29.000  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     29.500  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     30.000  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     30.750  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     31.500  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     32.000  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     32.500  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     33.250  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     34.000  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     34.500  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     35.000  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     35.750  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     36.500  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     37.000  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     37.500  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     38.250  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     39.000  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     39.500  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     40.000  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     40.750  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     41.500  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     42.000  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     42.500  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     43.000  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     43.750  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     44.500  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     45.000  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     45.750  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     46.500  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     47.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     47.500  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     48.250  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     49.000  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     49.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     50.000  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     50.750  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     51.500  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     52.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     52.500  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     53.250  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     54.000  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     54.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     55.000  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     55.750  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     56.500  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     57.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     57.500  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     58.250  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     59.000  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     59.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     60.000  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     60.750  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     61.500  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     62.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     62.500  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     63.250  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     64.000  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     64.500  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     65.000  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     65.750  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     66.500  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     67.000  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     67.500  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     68.250  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     69.000  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     69.500  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     70.000  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     70.750  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     71.500  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     72.000  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     72.500  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     73.250  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     74.000  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     74.500  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     75.000  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     75.750  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     76.500  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     77.000  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     77.500  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     78.250  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     79.000  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     79.500  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     80.000  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     80.750  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     81.500  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     82.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     82.500  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     83.250  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     84.000  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     84.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     85.000  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     85.750  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     86.500  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     87.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     87.500  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     88.250  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     89.000  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     89.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     90.000  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     90.750  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     91.500  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     92.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     92.500  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     93.250  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     94.000  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     94.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     95.000  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     95.750  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     96.500  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     97.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     97.500  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     98.250  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     99.000  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     99.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     100.000 0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     100.750 0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     101.500 0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     102.000 0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     102.500 0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     103.250 0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     104.000 0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     104.500 0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     105.000 0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     105.750 0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     106.500 0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     107.000 0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     107.500 0.750 64   3     2     5   0   0     0   1   0.02   4

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start   dur   loud pitch ratio oct end pitch oct pan  attack bright
i 8     0.000   0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     0.500   0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     1.000   0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     1.500   0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     2.000   0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     2.500   0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     3.000   0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     3.500   0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     4.000   0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     4.500   0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     5.000   0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     5.500   0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     6.000   0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     6.500   0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     7.000   0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     7.500   0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     8.000   0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     8.500   0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     9.000   0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     9.500   0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     10.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     10.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     11.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     11.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     12.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     12.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     13.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     13.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     14.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     14.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     15.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     15.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     16.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     16.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     17.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     17.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     18.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     18.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     19.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     19.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     20.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     20.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     21.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     21.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     22.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     22.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     23.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     23.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     24.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     24.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     25.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     25.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     26.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     26.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     27.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     27.500  0.500 64   1     1     3   0   0     0   -0.8 0.02   4
i 8     28.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     28.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     29.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     29.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     30.000  0.500 64   1     1     3   0   0     0   -0.8 0.02   4
i 8     30.500  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     31.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     31.500  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     32.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     32.500  0.500 64   1     1     3   0   0     0   -0.8 0.02   4
i 8     33.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     33.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     34.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     34.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     35.000  0.500 64   1     1     3   0   0     0   -0.8 0.02   4
i 8     35.500  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     36.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     36.500  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     37.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     37.500  0.500 64   1     1     3   0   0     0   -0.8 0.02   4
i 8     38.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     38.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     39.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     39.500  0.500 64   9     8     4   0   0     0   -0.8 0.02   4
i 8     45.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     45.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     46.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     46.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     47.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     47.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     48.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     48.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     49.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     49.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     50.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     50.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     51.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     51.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     52.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     52.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     53.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     53.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     54.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     54.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     55.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     55.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     56.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     56.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     57.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     57.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     58.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     58.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     59.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     59.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     60.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     60.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     61.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     61.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     62.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     62.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     63.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     63.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     64.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     64.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     65.000  0.500 64   1     1     3   0   0     0   -0.8 0.02   4
i 8     65.500  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     66.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     66.500  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     67.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     67.500  0.500 64   1     1     3   0   0     0   -0.8 0.02   4
i 8     68.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     68.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     69.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     69.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     70.000  0.500 64   1     1     3   0   0     0   -0.8 0.02   4
i 8     70.500  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     71.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     71.500  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     72.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     72.500  0.500 64   1     1     3   0   0     0   -0.8 0.02   4
i 8     73.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     73.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     74.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     74.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     75.000  0.500 64   9     8     3   0   0     0   -0.8 0.02   4
i 8     75.500  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     76.000  0.500 64   9     8     4   0   0     0   -0.8 0.02   4
i 8     76.500  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     77.000  0.500 64   9     8     4   0   0     0   -0.8 0.02   4
i 8     77.500  0.500 64   9     8     3   0   0     0   -0.8 0.02   4
i 8     78.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     78.500  0.500 64   9     8     4   0   0     0   -0.8 0.02   4
i 8     79.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     79.500  0.500 64   9     8     4   0   0     0   -0.8 0.02   4
i 8     80.000  0.500 64   9     8     3   0   0     0   -0.8 0.02   4
i 8     80.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     81.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     81.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     82.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     82.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     83.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     83.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     84.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     84.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     85.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     85.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     86.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     86.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     87.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     87.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     88.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     88.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     89.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     89.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     90.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     90.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     91.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     91.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     92.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     92.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     93.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     93.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     94.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     94.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     95.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     95.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     96.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     96.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     97.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     97.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     98.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     98.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     99.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     99.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     100.000 0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     100.500 0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     101.000 0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     101.500 0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     102.000 0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     102.500 0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     103.000 0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     103.500 0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     104.000 0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     104.500 0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     105.000 0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     105.500 0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     106.000 0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     106.500 0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     107.000 0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     107.500 0.500 64   1     1     4   0   0     0   -0.8 0.02   4

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start  dur   loud pitch ratio oct end pitch oct pan attack bright
i 6     0.000  27.00 200  1     1     3   0   0     0   0   0.1    5
i 9     0.000  27.00 100  1     1     4   0   0     0   0   0.1    5
i 6     27.000 12.00 200  1     1     4   0   0     0   0   0.1    5
i 6     27.000 12.00 200  1     1     3   0   0     0   0   0.1    5
i 6     39.000 6.000 200  9     8     4   0   0     0   0   0.1    5
i 6     39.000 6.000 200  9     8     3   0   0     0   0   0.1    5
i 6     45.000 18.00 200  1     1     3   0   0     0   0   0.1    5
i 6     45.000 18.00 200  1     1     4   0   0     0   0   0.1    5
i 6     63.000 12.00 200  1     1     4   0   0     0   0   0.1    5
i 6     63.000 12.00 200  1     1     3   0   0     0   0   0.1    5
i 6     75.000 6.000 200  9     8     4   0   0     0   0   0.1    5
i 6     75.000 6.000 200  9     8     3   0   0     0   0   0.1    5

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 15    81.000  1.500 90   1     1     3   0   0     0   0   0      5
i 15    81.000  1.500 90   1     1     4   0   0     0   0   0      5
i 15    82.500  1.500 90   3     2     3   0   0     0   0   0      5
i 15    82.500  1.500 90   3     2     4   0   0     0   0   0      5
i 15    84.000  3.000 90   11    8     3   0   0     0   0   0      5
i 15    84.000  3.000 90   11    8     4   0   0     0   0   0      5
i 15    87.000  1.500 90   21    16    3   0   0     0   0   0      5
i 15    87.000  1.500 90   21    16    4   0   0     0   0   0      5
i 15    88.500  3.000 90   5     4     3   0   0     0   0   0      5
i 15    88.500  3.000 90   5     4     4   0   0     0   0   0      5
i 15    91.500  1.500 90   19    16    3   0   0     0   0   0      5
i 15    91.500  1.500 90   19    16    4   0   0     0   0   0      5
i 15    93.000  1.500 90   9     8     3   0   0     0   0   0      5
i 15    93.000  1.500 90   9     8     4   0   0     0   0   0      5
i 15    94.500  1.500 90   1     1     3   0   0     0   0   0      5
i 15    94.500  1.500 90   1     1     4   0   0     0   0   0      5
i 15    96.000  1.500 90   3     2     3   0   0     0   0   0      5
i 15    96.000  1.500 90   3     2     4   0   0     0   0   0      5
i 15    97.500  3.000 90   11    8     3   0   0     0   0   0      5
i 15    97.500  3.000 90   11    8     4   0   0     0   0   0      5
i 15    100.500 1.500 90   21    16    3   0   0     0   0   0      5
i 15    100.500 1.500 90   21    16    4   0   0     0   0   0      5
i 15    102.000 3.000 90   5     4     3   0   0     0   0   0      5
i 15    102.000 3.000 90   5     4     4   0   0     0   0   0      5
i 15    105.000 1.500 90   19    16    3   0   0     0   0   0      5
i 15    105.000 1.500 90   19    16    4   0   0     0   0   0      5
i 15    106.500 1.500 90   9     8     3   0   0     0   0   0      5
i 15    106.500 1.500 90   9     8     4   0   0     0   0   0      5

i 15 108.000 1.500 56 1 1 3 0 0 0 -0.6 0 5
i 15 108.000 1.500 56 1 1 4 0 0 0 -0.6 0 5
i 15 109.500 0.500 56 7 4 2 0 0 0 0.6  0 5
i 15 109.500 0.500 56 7 4 3 0 0 0 0.6  0 5
i 15 110.500 0.500 56 1 1 3 0 0 0 -0.6 0 5
i 15 110.500 0.500 56 1 1 4 0 0 0 -0.6 0 5
i 15 112.000 0.500 56 1 1 3 0 0 0 -0.6 0 5
i 15 112.000 0.500 56 1 1 4 0 0 0 -0.6 0 5
i 15 113.000 0.500 56 7 4 2 0 0 0 0.6  0 5
i 15 113.000 0.500 56 7 4 3 0 0 0 0.6  0 5
i 15 114.000 1.500 56 1 1 3 0 0 0 -0.6 0 5
i 15 114.000 1.500 56 1 1 4 0 0 0 -0.6 0 5
i 15 115.500 0.500 56 7 4 2 0 0 0 0.6  0 5
i 15 115.500 0.500 56 7 4 3 0 0 0 0.6  0 5
i 15 116.500 0.500 56 1 1 3 0 0 0 -0.6 0 5
i 15 116.500 0.500 56 1 1 4 0 0 0 -0.6 0 5
i 15 118.000 0.500 56 7 4 2 0 0 0 0.6  0 5
i 15 118.000 0.500 56 7 4 3 0 0 0 0.6  0 5
i 15 119.000 0.500 56 1 1 3 0 0 0 0.6  0 5
i 15 119.000 0.500 56 1 1 4 0 0 0 0.6  0 5
i 15 120.000 0.500 56 9 8 3 0 0 0 0.6  0 5
i 15 120.000 0.500 56 9 8 4 0 0 0 0.6  0 5
i 15 121.000 1.500 56 1 1 4 0 0 0 0    0 5
i 15 121.000 1.500 56 1 1 5 0 0 0 0    0 5
i 15 122.500 0.500 56 1 1 4 0 0 0 0    0 5
i 15 122.500 0.500 56 1 1 5 0 0 0 0    0 5
i 15 124.000 0.500 56 1 1 4 0 0 0 0    0 5
i 15 124.000 0.500 56 1 1 5 0 0 0 0    0 5

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 9     126.500 1.900 60   1     1     3   0   0     0   0   0.02   5
i 9     126.500 1.900 60   1     1     4   0   0     0   0   0.02   5

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 10    0.000   0.125 84   7     4     8   0   0     0   0   2.5    2
i 10    0.000   0.500 100  7     4     5   0   0     0   0   1      2
i 10    0.125   0.125 84   11    8     8   0   0     0   0   2.5    2
i 10    0.250   0.125 84   1     1     8   0   0     0   0   2.5    2
i 10    0.375   0.125 84   7     4     8   0   0     0   0   2.5    2
i 10    0.500   0.125 84   3     2     8   0   0     0   0   2.5    2
i 10    0.500   0.500 100  1     1     6   0   0     0   0   1      2
i 10    0.625   0.125 84   7     4     8   0   0     0   0   2.5    2
i 10    0.750   0.125 84   1     1     8   0   0     0   0   2.5    2
i 10    0.875   0.125 84   9     8     8   0   0     0   0   2.5    2
i 10    1.000   0.125 82   11    8     8   0   0     0   0   2.5    2
i 10    1.000   0.500 100  5     4     6   0   0     0   0   1      2
i 10    1.125   0.125 82   3     2     8   0   0     0   0   2.5    2
i 10    1.250   0.125 82   11    8     8   0   0     0   0   2.5    2
i 10    1.375   0.125 82   1     1     8   0   0     0   0   2.5    2
i 10    1.500   0.500 100  1     1     6   0   0     0   0   1      2
i 10    1.625   0.125 82   7     4     8   0   0     0   0   2.5    2
i 10    1.750   0.125 82   3     2     8   0   0     0   0   2.5    2
i 10    1.875   0.125 82   9     8     8   0   0     0   0   2.5    2
i 10    2.000   0.125 80   11    8     8   0   0     0   0   2.5    2
i 10    2.000   0.500 100  11    8     6   0   0     0   0   1      2
i 10    2.125   0.125 80   1     1     8   0   0     0   0   2.5    2
i 10    2.375   0.125 80   3     2     8   0   0     0   0   2.5    2
i 10    2.500   0.166 80   9     8     8   0   0     0   0   2.5    2
i 10    2.500   0.500 100  7     4     5   0   0     0   0   1      2
i 10    2.666   0.167 80   1     1     8   0   0     0   0   2.5    2
i 10    2.833   0.167 80   11    8     8   0   0     0   0   2.5    2
i 10    3.000   0.143 78   1     1     8   0   0     0   0   2.5    2
i 10    3.000   0.500 100  1     1     6   0   0     0   0   1      2
i 10    3.143   0.143 78   9     8     8   0   0     0   0   2.5    2
i 10    3.285   0.143 78   1     1     8   0   0     0   0   2.5    2
i 10    3.428   0.144 78   9     8     8   0   0     0   0   2.5    2
i 10    3.500   0.500 100  5     4     6   0   0     0   0   1      2
i 10    3.571   0.143 78   7     4     8   0   0     0   0   2.5    2
i 10    3.714   0.143 78   3     2     8   0   0     0   0   2.5    2
i 10    3.856   0.144 78   7     4     8   0   0     0   0   2.5    2
i 10    4.000   0.500 100  1     1     6   0   0     0   0   1      2
i 10    4.166   0.167 76   7     4     8   0   0     0   0   2.5    2
i 10    4.333   0.166 76   9     8     8   0   0     0   0   2.5    2
i 10    4.500   0.500 100  11    8     6   0   0     0   0   1      2
i 10    4.666   0.167 76   11    8     8   0   0     0   0   2.5    2
i 10    4.833   0.167 76   1     1     8   0   0     0   0   2.5    2
i 10    5.000   0.500 100  7     4     5   0   0     0   0   1      2
i 10    5.166   0.167 74   7     4     8   0   0     0   0   2.5    2
i 10    5.500   0.199 74   11    8     8   0   0     0   0   2.5    2
i 10    5.500   0.500 100  1     1     6   0   0     0   0   1      2
i 10    5.699   0.200 74   1     1     8   0   0     0   0   2.5    2
i 10    5.899   0.200 74   3     2     8   0   0     0   0   2.5    2
i 10    6.000   0.500 100  5     4     6   0   0     0   0   1      2
i 10    6.100   0.200 72   9     8     8   0   0     0   0   2.5    2
i 10    6.300   0.200 72   11    8     8   0   0     0   0   2.5    2
i 10    6.500   0.199 72   1     1     8   0   0     0   0   2.5    2
i 10    6.500   0.500 100  1     1     6   0   0     0   0   1      2
i 10    6.699   0.200 72   3     2     8   0   0     0   0   2.5    2
i 10    6.899   0.200 72   9     8     8   0   0     0   0   2.5    2
i 10    7.000   0.500 100  11    8     6   0   0     0   0   1      2
i 10    7.100   0.200 70   11    8     8   0   0     0   0   2.5    2
i 10    7.500   0.199 70   1     1     8   0   0     0   0   2.5    2
i 10    7.500   0.500 100  7     4     5   0   0     0   0   1      2
i 10    7.699   0.200 70   3     2     8   0   0     0   0   2.5    2
i 10    7.899   0.200 70   11    8     8   0   0     0   0   2.5    2
i 10    8.000   0.500 100  1     1     6   0   0     0   0   1      2
i 10    8.100   0.200 68   9     8     8   0   0     0   0   2.5    2
i 10    8.300   0.200 68   7     4     8   0   0     0   0   2.5    2
i 10    8.500   0.250 68   11    8     8   0   0     0   0   2.5    2
i 10    8.500   0.500 100  5     4     6   0   0     0   0   1      2
i 10    9.000   0.250 66   7     4     8   0   0     0   0   2.5    2
i 10    9.000   0.500 100  1     1     6   0   0     0   0   1      2
i 10    9.500   0.250 66   3     2     8   0   0     0   0   2.5    2
i 10    9.500   0.500 100  11    8     6   0   0     0   0   1      2
i 10    9.750   0.250 66   7     4     8   0   0     0   0   2.5    2
i 10    10.000  0.500 100  7     4     5   0   0     0   0   1      2
i 10    10.250  0.250 64   3     2     8   0   0     0   0   2.5    2
i 10    10.500  0.500 100  1     1     6   0   0     0   0   1      2
i 10    10.750  0.250 64   7     4     8   0   0     0   0   2.5    2
i 10    11.000  0.500 100  5     4     6   0   0     0   0   1      2
i 10    11.166  0.167 62   9     8     8   0   0     0   0   2.5    2
i 10    11.499  0.167 62   11    8     8   0   0     0   0   2.5    2
i 10    11.500  0.500 100  1     1     6   0   0     0   0   1      2
i 10    11.833  0.167 62   9     8     8   0   0     0   0   2.5    2
i 10    12.000  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    12.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    13.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    13.500  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    14.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    14.500  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    15.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    15.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    16.000  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    16.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    17.000  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    17.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    18.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    18.500  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    19.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    19.500  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    20.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    20.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    21.000  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    21.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    22.000  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    22.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    23.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    23.500  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    24.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    24.500  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    25.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    25.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    26.000  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    26.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    27.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    27.500  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    28.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    28.500  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    29.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    29.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    30.000  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    30.500  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    31.000  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    31.500  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    32.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    32.500  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    33.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    33.500  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    34.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    34.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    35.000  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    35.500  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    36.000  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    36.500  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    37.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    37.500  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    38.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    38.500  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    39.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    39.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    40.000  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    40.500  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    41.000  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    41.500  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    42.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    42.500  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    43.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    43.500  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    44.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    44.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    45.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    45.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    46.000  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    46.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    47.000  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    47.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    48.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    48.500  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    49.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    49.500  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    50.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    50.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    51.000  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    51.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    52.000  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    52.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    53.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    53.500  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    54.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    54.500  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    55.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    55.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    56.000  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    56.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    57.000  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    57.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    58.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    58.500  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    59.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    59.500  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    60.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    60.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    61.000  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    61.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    62.000  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    62.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    63.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    63.500  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    64.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    64.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    65.000  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    65.500  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    66.000  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    66.500  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    67.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    67.500  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    68.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    68.500  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    69.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    69.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    70.000  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    70.500  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    71.000  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    71.500  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    72.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    72.500  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    73.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    73.500  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    74.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    74.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    75.000  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    75.500  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    76.000  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    76.500  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    77.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    77.500  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    78.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    78.500  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    79.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    79.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    80.000  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    80.500  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    81.000  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    81.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    82.000  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    82.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    83.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    83.500  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    84.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    84.500  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    85.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    85.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    86.000  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    86.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    87.000  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    87.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    88.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    88.500  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    89.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    89.500  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    90.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    90.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    91.000  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    91.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    92.000  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    92.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    93.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    93.500  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    94.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    94.500  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    95.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    95.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    96.000  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    96.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    97.000  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    97.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    98.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    98.500  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    99.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    99.500  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    100.000 0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    100.500 0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    101.000 0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    101.500 0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    102.000 0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    102.500 0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    103.000 0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    103.500 0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    104.000 0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    104.500 0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    105.000 0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    105.500 0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    106.000 0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    106.500 0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    107.000 0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    107.500 0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    126.500 0.125 84   7     4     7   0   0     0   0   3      2
i 10    126.625 0.125 84   11    8     7   0   0     0   0   3      2
i 10    126.750 0.125 84   1     1     7   0   0     0   0   3      2
i 10    126.875 0.125 84   7     4     7   0   0     0   0   3      2
i 10    127.000 0.125 82   3     2     7   0   0     0   0   3      2
i 10    127.125 0.125 82   7     4     7   0   0     0   0   3      2
i 10    127.250 0.125 82   1     1     7   0   0     0   0   3      2
i 10    127.375 0.125 82   9     8     7   0   0     0   0   3      2
i 10    127.500 0.125 82   11    8     7   0   0     0   0   3      2
i 10    127.625 0.125 82   3     2     7   0   0     0   0   3      2
i 10    127.750 0.125 82   11    8     7   0   0     0   0   3      2
i 10    127.875 0.125 82   1     1     7   0   0     0   0   3      2
i 10    128.125 0.125 80   7     4     7   0   0     0   0   3      2
i 10    128.250 0.125 80   3     2     7   0   0     0   0   3      2
i 10    128.375 0.125 80   9     8     7   0   0     0   0   3      2
i 10    128.500 0.125 80   11    8     7   0   0     0   0   3      2
i 10    128.625 0.125 80   1     1     7   0   0     0   0   3      2
i 10    128.875 0.125 80   3     2     7   0   0     0   0   3      2
i 10    129.000 0.166 78   9     8     7   0   0     0   0   3      2
i 10    129.166 0.167 78   1     1     7   0   0     0   0   3      2
i 10    129.333 0.167 78   11    8     7   0   0     0   0   3      2
i 10    129.500 0.143 78   1     1     7   0   0     0   0   3      2
i 10    129.643 0.143 78   9     8     7   0   0     0   0   3      2
i 10    129.785 0.143 78   1     1     7   0   0     0   0   3      2
i 10    129.928 0.144 78   9     8     7   0   0     0   0   3      2
i 10    130.071 0.143 76   7     4     7   0   0     0   0   3      2
i 10    130.214 0.143 76   3     2     7   0   0     0   0   3      2
i 10    130.356 0.144 76   7     4     7   0   0     0   0   3      2
i 10    130.666 0.167 76   7     4     7   0   0     0   0   3      2
i 10    130.833 0.166 76   9     8     7   0   0     0   0   3      2
i 10    131.166 0.167 74   11    8     7   0   0     0   0   3      2
i 10    131.333 0.167 74   1     1     7   0   0     0   0   3      2
i 10    131.666 0.167 74   7     4     7   0   0     0   0   3      2
i 10    132.000 0.199 72   11    8     7   0   0     0   0   3      2
i 10    132.199 0.200 72   1     1     7   0   0     0   0   3      2
i 10    132.399 0.200 72   3     2     7   0   0     0   0   3      2
i 10    132.600 0.200 72   9     8     7   0   0     0   0   3      2
i 10    132.800 0.200 72   11    8     7   0   0     0   0   3      2
i 10    133.000 0.199 70   1     1     7   0   0     0   0   3      2
i 10    133.199 0.200 70   3     2     7   0   0     0   0   3      2
i 10    133.399 0.200 70   9     8     7   0   0     0   0   3      2
i 10    133.600 0.200 70   11    8     7   0   0     0   0   3      2
i 10    134.000 0.199 68   1     1     7   0   0     0   0   3      2
i 10    134.199 0.200 68   3     2     7   0   0     0   0   3      2
i 10    134.399 0.200 68   11    8     7   0   0     0   0   3      2
i 10    134.600 0.200 68   9     8     7   0   0     0   0   3      2
i 10    134.800 0.200 68   7     4     7   0   0     0   0   3      2
i 10    135.000 0.250 66   11    8     7   0   0     0   0   3      2
i 10    135.500 0.250 66   7     4     7   0   0     0   0   3      2
i 10    136.000 0.250 64   3     2     7   0   0     0   0   3      2
i 10    136.250 0.250 64   7     4     7   0   0     0   0   3      2
i 10    136.750 0.250 64   3     2     7   0   0     0   0   3      2
i 10    137.250 0.250 62   7     4     7   0   0     0   0   3      2
i 10    137.666 0.167 62   9     8     7   0   0     0   0   3      2
i 10    137.999 0.167 62   11    8     7   0   0     0   0   3      2
i 10    138.333 0.167 60   9     8     7   0   0     0   0   3      2

; 1   2         3    4    5    6    7    8    9    10   11
; instr start   dur   loud pitch ratio oct end pitch oct pan
i 11    0.000   0.500 90   9     8     5   0   0     0   -0.3
i 11    0.500   0.500 64   1     1     5   0   0     0   -0.8
i 11    1.000   0.500 64   1     1     5   0   0     0   -0.8
i 11    1.500   0.500 90   9     8     5   0   0     0   -0.3
i 11    2.000   0.500 64   1     1     5   0   0     0   -0.8
i 11    2.500   0.500 90   9     8     5   0   0     0   -0.3
i 11    3.000   0.500 64   1     1     5   0   0     0   -0.8
i 11    3.500   0.500 64   1     1     5   0   0     0   -0.8
i 11    4.000   0.500 90   9     8     5   0   0     0   -0.3
i 11    4.500   0.500 64   1     1     5   0   0     0   -0.8
i 11    5.000   0.500 90   9     8     5   0   0     0   -0.3
i 11    5.500   0.500 64   1     1     5   0   0     0   -0.8
i 11    6.000   0.500 64   1     1     5   0   0     0   -0.8
i 11    6.500   0.500 90   9     8     5   0   0     0   -0.3
i 11    7.000   0.500 64   1     1     5   0   0     0   -0.8
i 11    7.500   0.500 90   9     8     5   0   0     0   -0.3
i 11    8.000   0.500 64   1     1     5   0   0     0   -0.8
i 11    8.500   0.500 64   1     1     5   0   0     0   -0.8
i 11    9.000   0.500 90   9     8     5   0   0     0   -0.3
i 11    9.500   0.500 64   1     1     5   0   0     0   -0.8
i 11    10.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    10.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    11.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    11.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    12.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    12.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    13.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    13.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    14.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    14.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    15.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    15.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    16.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    16.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    17.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    17.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    18.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    18.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    19.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    19.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    20.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    20.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    21.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    21.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    22.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    22.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    23.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    23.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    24.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    24.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    25.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    25.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    26.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    26.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    27.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    27.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    28.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    28.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    29.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    29.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    30.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    30.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    31.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    31.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    32.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    32.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    33.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    33.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    34.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    34.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    35.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    35.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    36.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    36.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    37.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    37.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    38.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    38.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    39.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    39.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    40.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    40.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    41.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    41.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    42.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    42.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    43.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    43.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    44.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    44.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    45.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    45.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    46.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    46.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    47.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    47.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    48.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    48.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    49.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    49.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    50.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    50.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    51.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    51.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    52.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    52.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    53.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    53.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    54.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    54.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    55.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    55.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    56.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    56.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    57.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    57.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    58.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    58.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    59.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    59.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    60.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    60.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    61.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    61.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    62.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    62.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    63.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    63.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    64.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    64.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    65.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    65.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    66.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    66.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    67.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    67.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    68.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    68.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    69.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    69.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    70.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    70.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    71.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    71.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    72.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    72.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    73.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    73.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    74.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    74.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    75.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    75.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    76.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    76.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    77.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    77.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    78.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    78.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    79.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    79.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    80.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    80.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    81.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    81.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    82.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    82.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    83.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    83.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    84.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    84.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    85.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    85.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    86.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    86.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    87.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    87.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    88.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    88.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    89.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    89.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    90.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    90.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    91.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    91.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    92.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    92.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    93.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    93.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    94.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    94.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    95.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    95.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    96.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    96.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    97.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    97.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    98.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    98.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    99.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    99.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    100.000 0.500 90   9     8     5   0   0     0   -0.3
i 11    100.500 0.500 64   1     1     5   0   0     0   -0.8
i 11    101.000 0.500 64   1     1     5   0   0     0   -0.8
i 11    101.500 0.500 90   9     8     5   0   0     0   -0.3
i 11    102.000 0.500 64   1     1     5   0   0     0   -0.8
i 11    102.500 0.500 90   9     8     5   0   0     0   -0.3
i 11    103.000 0.500 64   1     1     5   0   0     0   -0.8
i 11    103.500 0.500 64   1     1     5   0   0     0   -0.8
i 11    104.000 0.500 90   9     8     5   0   0     0   -0.3
i 11    104.500 0.500 64   1     1     5   0   0     0   -0.8
i 11    105.000 0.500 90   9     8     5   0   0     0   -0.3
i 11    105.500 0.500 64   1     1     5   0   0     0   -0.8
i 11    106.000 0.500 64   1     1     5   0   0     0   -0.8
i 11    106.500 0.500 64   1     1     5   0   0     0   -0.8
i 11    107.000 0.500 64   1     1     5   0   0     0   -0.8
i 11    107.500 0.500 64   1     1     5   0   0     0   -0.8

; 1   2         3    4    5    6    7    8    9    10   11
; instr start   dur   loud pitch ratio oct end pitch oct pan
i 13    0.000   0.750 90   1     1     6   0   0     0   0.3
i 13    0.750   0.750 64   7     4     5   0   0     0   0.8
i 13    1.500   0.750 90   1     1     6   0   0     0   0.3
i 13    2.250   0.750 64   7     4     5   0   0     0   0.8
i 13    3.000   1.000 90   1     1     6   0   0     0   0.3
i 13    4.000   1.000 90   1     1     6   0   0     0   0.3
i 13    5.000   0.750 90   1     1     6   0   0     0   0.3
i 13    5.750   0.750 64   7     4     5   0   0     0   0.8
i 13    6.500   0.750 90   1     1     6   0   0     0   0.3
i 13    7.250   0.750 64   7     4     5   0   0     0   0.8
i 13    8.000   1.000 90   1     1     6   0   0     0   0.3
i 13    9.000   1.000 90   1     1     6   0   0     0   0.3
i 13    10.000  0.750 90   1     1     6   0   0     0   0.3
i 13    10.750  0.750 64   7     4     5   0   0     0   0.8
i 13    11.500  0.750 90   1     1     6   0   0     0   0.3
i 13    12.250  0.750 64   7     4     5   0   0     0   0.8
i 13    13.000  1.000 90   1     1     6   0   0     0   0.3
i 13    14.000  1.000 90   1     1     6   0   0     0   0.3
i 13    15.000  0.750 90   1     1     6   0   0     0   0.3
i 13    15.750  0.750 64   7     4     5   0   0     0   0.8
i 13    16.500  0.750 90   1     1     6   0   0     0   0.3
i 13    17.250  0.750 64   7     4     5   0   0     0   0.8
i 13    18.000  1.000 90   1     1     6   0   0     0   0.3
i 13    19.000  1.000 90   1     1     6   0   0     0   0.3
i 13    20.000  0.750 90   1     1     6   0   0     0   0.3
i 13    20.750  0.750 64   7     4     5   0   0     0   0.8
i 13    21.500  0.750 90   1     1     6   0   0     0   0.3
i 13    22.250  0.750 64   7     4     5   0   0     0   0.8
i 13    23.000  1.000 90   1     1     6   0   0     0   0.3
i 13    24.000  1.000 90   1     1     6   0   0     0   0.3
i 13    25.000  0.750 90   1     1     6   0   0     0   0.3
i 13    25.750  0.750 64   7     4     5   0   0     0   0.8
i 13    26.500  0.750 90   1     1     6   0   0     0   0.3
i 13    27.250  0.750 64   7     4     5   0   0     0   0.8
i 13    28.000  1.000 90   1     1     6   0   0     0   0.3
i 13    29.000  1.000 90   1     1     6   0   0     0   0.3
i 13    30.000  0.750 90   1     1     6   0   0     0   0.3
i 13    30.750  0.750 64   7     4     5   0   0     0   0.8
i 13    31.500  0.750 90   1     1     6   0   0     0   0.3
i 13    32.250  0.750 64   7     4     5   0   0     0   0.8
i 13    33.000  1.000 90   1     1     6   0   0     0   0.3
i 13    34.000  1.000 90   1     1     6   0   0     0   0.3
i 13    35.000  0.750 90   1     1     6   0   0     0   0.3
i 13    35.750  0.750 64   7     4     5   0   0     0   0.8
i 13    36.500  0.750 90   1     1     6   0   0     0   0.3
i 13    37.250  0.750 64   7     4     5   0   0     0   0.8
i 13    38.000  1.000 90   1     1     6   0   0     0   0.3
i 13    39.000  1.000 90   1     1     6   0   0     0   0.3
i 13    40.000  0.750 90   1     1     6   0   0     0   0.3
i 13    40.750  0.750 64   7     4     5   0   0     0   0.8
i 13    41.500  0.750 90   1     1     6   0   0     0   0.3
i 13    42.250  0.750 64   7     4     5   0   0     0   0.8
i 13    43.000  1.000 90   1     1     6   0   0     0   0.3
i 13    44.000  1.000 90   1     1     6   0   0     0   0.3
i 13    45.000  0.750 90   1     1     6   0   0     0   0.3
i 13    45.750  0.750 64   7     4     5   0   0     0   0.8
i 13    46.500  0.750 90   1     1     6   0   0     0   0.3
i 13    47.250  0.750 64   7     4     5   0   0     0   0.8
i 13    48.000  1.000 90   1     1     6   0   0     0   0.3
i 13    49.000  1.000 90   1     1     6   0   0     0   0.3
i 13    50.000  0.750 90   1     1     6   0   0     0   0.3
i 13    50.750  0.750 64   7     4     5   0   0     0   0.8
i 13    51.500  0.750 90   1     1     6   0   0     0   0.3
i 13    52.250  0.750 64   7     4     5   0   0     0   0.8
i 13    53.000  1.000 90   1     1     6   0   0     0   0.3
i 13    54.000  1.000 90   1     1     6   0   0     0   0.3
i 13    55.000  0.750 90   1     1     6   0   0     0   0.3
i 13    55.750  0.750 64   7     4     5   0   0     0   0.8
i 13    56.500  0.750 90   1     1     6   0   0     0   0.3
i 13    57.250  0.750 64   7     4     5   0   0     0   0.8
i 13    58.000  1.000 90   1     1     6   0   0     0   0.3
i 13    59.000  1.000 90   1     1     6   0   0     0   0.3
i 13    60.000  0.750 90   1     1     6   0   0     0   0.3
i 13    60.750  0.750 64   7     4     5   0   0     0   0.8
i 13    61.500  0.750 90   1     1     6   0   0     0   0.3
i 13    62.250  0.750 64   7     4     5   0   0     0   0.8
i 13    63.000  1.000 90   1     1     6   0   0     0   0.3
i 13    64.000  1.000 90   1     1     6   0   0     0   0.3
i 13    65.000  0.750 90   1     1     6   0   0     0   0.3
i 13    65.750  0.750 64   7     4     5   0   0     0   0.8
i 13    66.500  0.750 90   1     1     6   0   0     0   0.3
i 13    67.250  0.750 64   7     4     5   0   0     0   0.8
i 13    68.000  1.000 90   1     1     6   0   0     0   0.3
i 13    69.000  1.000 90   1     1     6   0   0     0   0.3
i 13    70.000  0.750 90   1     1     6   0   0     0   0.3
i 13    70.750  0.750 64   7     4     5   0   0     0   0.8
i 13    71.500  0.750 90   1     1     6   0   0     0   0.3
i 13    72.250  0.750 64   7     4     5   0   0     0   0.8
i 13    73.000  1.000 90   1     1     6   0   0     0   0.3
i 13    74.000  1.000 90   1     1     6   0   0     0   0.3
i 13    75.000  0.750 90   1     1     6   0   0     0   0.3
i 13    75.750  0.750 64   7     4     5   0   0     0   0.8
i 13    76.500  0.750 90   1     1     6   0   0     0   0.3
i 13    77.250  0.750 64   7     4     5   0   0     0   0.8
i 13    78.000  1.000 90   1     1     6   0   0     0   0.3
i 13    79.000  1.000 90   1     1     6   0   0     0   0.3
i 13    80.000  0.750 90   1     1     6   0   0     0   0.3
i 13    80.750  0.750 64   7     4     5   0   0     0   0.8
i 13    81.500  0.750 90   1     1     6   0   0     0   0.3
i 13    82.250  0.750 64   7     4     5   0   0     0   0.8
i 13    83.000  1.000 90   1     1     6   0   0     0   0.3
i 13    84.000  1.000 90   1     1     6   0   0     0   0.3
i 13    85.000  0.750 90   1     1     6   0   0     0   0.3
i 13    85.750  0.750 64   7     4     5   0   0     0   0.8
i 13    86.500  0.750 90   1     1     6   0   0     0   0.3
i 13    87.250  0.750 64   7     4     5   0   0     0   0.8
i 13    88.000  1.000 90   1     1     6   0   0     0   0.3
i 13    89.000  1.000 90   1     1     6   0   0     0   0.3
i 13    90.000  0.750 90   1     1     6   0   0     0   0.3
i 13    90.750  0.750 64   7     4     5   0   0     0   0.8
i 13    91.500  0.750 90   1     1     6   0   0     0   0.3
i 13    92.250  0.750 64   7     4     5   0   0     0   0.8
i 13    93.000  1.000 90   1     1     6   0   0     0   0.3
i 13    94.000  1.000 90   1     1     6   0   0     0   0.3
i 13    95.000  0.750 90   1     1     6   0   0     0   0.3
i 13    95.750  0.750 64   7     4     5   0   0     0   0.8
i 13    96.500  0.750 90   1     1     6   0   0     0   0.3
i 13    97.250  0.750 64   7     4     5   0   0     0   0.8
i 13    98.000  1.000 90   1     1     6   0   0     0   0.3
i 13    99.000  1.000 90   1     1     6   0   0     0   0.3
i 13    100.000 0.750 90   1     1     6   0   0     0   0.3
i 13    100.750 0.750 64   7     4     5   0   0     0   0.8
i 13    101.500 0.750 90   1     1     6   0   0     0   0.3
i 13    102.250 0.750 64   7     4     5   0   0     0   0.8
i 13    103.000 1.000 90   1     1     6   0   0     0   0.3
i 13    104.000 1.000 90   1     1     6   0   0     0   0.3
i 13    105.000 0.750 90   1     1     6   0   0     0   0.3
i 13    105.750 0.750 64   7     4     5   0   0     0   0.8
i 13    106.500 0.750 90   1     1     6   0   0     0   0.3
i 13    107.250 0.750 64   7     4     5   0   0     0   0.8

; 1   2         3    4    5    6    7    8    9    10   11   12   13   14   15
; instr start   dur   loud pitch ratio oct end pitch oct pan endpan bright depth peak
i 5     113.000 22.00 70   7     6     7   1   1     7   0   -0.5   4      0.5   13
i 5     121.000 22.00 100  7     6     8   1   1     8   0   1      4      0.5   4.25
i 5     123.250 22.00 100  7     6     8   1   1     8   0   -1     4      0.5   3.0

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 17    126.550 12.00 150  1     1     4   0   0     0   0   0.01   5

; 1   2         3    4    5    6    7    8    9    10   11   12   13
; instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 16    126.500 0.250 50   1     1     4   0   0     0   0   0.01   5
i 16    126.500 0.250 50   5     4     4   0   0     0   0   0.01   5
i 16    126.500 0.250 50   3     2     4   0   0     0   0   0.01   5
i 16    126.500 0.250 50   7     4     4   0   0     0   0   0.01   5

; 1   2         3    4    5    6    7    8    9    10   11
; instr start dur   loud pitch ratio oct end pitch oct pan
i 12    0.000 12.00 150  1     1     3   0   0     0   0
i 12    0.000 12.00 100  1     1     4   0   0     0   0
</CsScore>
</CsoundSynthesizer>
