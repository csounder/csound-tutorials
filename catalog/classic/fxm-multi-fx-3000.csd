<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-multi-fx-3000.csd: Multi-FX 3000
; Hans Mikelson. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; MULTI-FX 3000

; adapted for live performance from MIKELSON'S MULTI-FX SYSTEM

ga_L      init      0
ga_R      init      0

          zakinit   30, 30

gk_ctl11  init      0
gk_ctl12  init      0
gk_ctl13  init      0
gk_ctl14  init      0
gk_ctl15  init      0
gk_ctl16  init      0
gk_ctl17  init      0
gk_ctl18  init      0
gk_ctl19  init      0
gk_ctl20  init      0
gk_ctl21  init      0
gk_ctl22  init      0
gk_ctl23  init      0
gk_ctl24  init      0
gk_ctl25  init      0
gk_ctl26  init      0
gk_ctl27  init      0
gk_ctl28  init      0
gk_ctl29  init      0
gk_ctl30  init      0

; AUDIO IN / CONTROL
          instr     3001

ioutch    =         p4                       ; OUTPUT CHANNEL
al        diskin2   "fox.wav", 1, 0, 1       ; the live input
al        =         al*32768
ar        =         al
          zawm      al, ioutch               ; WRITE TO OUTPUT

gk_ctl11  midictrl  11
gk_ctl12  midictrl  12
gk_ctl13  midictrl  13
gk_ctl14  midictrl  14
gk_ctl15  midictrl  15
gk_ctl16  midictrl  16
gk_ctl17  midictrl  17
gk_ctl18  midictrl  18
gk_ctl19  midictrl  19
gk_ctl20  midictrl  20
gk_ctl21  midictrl  21
gk_ctl22  midictrl  22
gk_ctl23  midictrl  23
gk_ctl24  midictrl  24
gk_ctl25  midictrl  25
gk_ctl26  midictrl  26
gk_ctl27  midictrl  27
gk_ctl28  midictrl  28
gk_ctl29  midictrl  29
gk_ctl30  midictrl  30

          endin

; COMPRESSOR/LIMITER

          instr     3011
ifqc      =         1/p4                     ; RMS CALCULATION FREQUENCY
ideltm    =         p5                       ; DELAY TIME TO APPLY COMPRESSION TO INITIAL DYNAMICS
itab      =         p6                       ; COMPRESSOR/LIMITER TABLE
ipostgain =         p7                       ; POST GAIN
iinch     =         p8                       ; INPUT CHANNEL
ioutch    =         p9                       ; OUTPUT CHANNEL

kenv      linseg    0, .02, 1, p3-.04, 1, .02, 0 ; AMP ENVELOPE TO DECLICK
asig      zar       iinch                    ; READ INPUT CHANNEL
kamp      rms       asig, ifqc               ; FIND RMS LEVEL
kampn     =         kamp/30000               ; NORMALIZE RMS LEVEL 0-1.
kcomp     tablei    kampn, itab, 1, 0        ; LOOK UP COMPRESSION VALUE IN TABLE
adel1     delayr    ideltm                   ; DELAY FOR THE INPUT DELAY TIME, 1/ifqc/2 IS TYPICAL
          delayw    asig                     ; WRITE TO DELAY LINE
acomp     =         kcomp*adel1*ipostgain    ; COMPRESS THE DELAYED SIGNAL AND POST GAIN,

          if (gk_ctl20 < 63) then            ; CONTROL ASSIGN
          zaw       acomp*kenv, ioutch       ; DECLICK AND WRITE TO OUTPUT CHANNEL
          else
          zaw       asig, ioutch             ; BYPASS
          endif
          endin

; DE-ESSER
          instr     3012
ifqc      =         1/p4                     ; RMS CALCULATION FREQUENCY
ideltm    =         p5                       ; DELAY TIME IS USUALLY 1/fqc/2
itab      =         p6                       ; DE-ESS TABLE
ifco      =         p7                       ; CUT OFF FREQUENCY
ipostgain =         p8                       ; POST GAIN
iinch     =         p9                       ; INPUT CHANNEL
ioutch    =         p10                      ; OUTPUT CHANNEL

kenv      linseg    0, .02, 1, p3-.04, 1, .02, 0 ; DECLICK ENVELOPE
asig      zar       iinch                    ; READ INPUT CHANNEL
afilt     butterhp  asig, ifco               ; HIGH PASS FILTER THE SIGNAL
kamp      rms       afilt, ifqc              ; CALCULATE RMS ON THE HIGH PASS SIGNAL
kampn     =         kamp/30000               ; NORMALIZE RMS 0-1
kcomp     tablei    kampn, itab, 1, 0        ; LOOK UP DE-ESSER VALUE IN TABLE
adel1     delayr    ideltm                   ; DELAY SIGNAL FOR DELAY TIME
          delayw    asig
acomp     =         kcomp*adel1*ipostgain    ; APPLY DE-ESS AND POST GAIN

          if (gk_ctl17 > 63) then            ; CONTROL ASSIGN
          zaw       acomp*kenv, ioutch       ; DECLICK AND WRITE TO OUTPUT CHANNEL
          else
          zaw       asig, ioutch             ; BYPASS
          endif
          endin

; TUBE DISTORTION
          instr     3013
igaini    =         p4                       ; PRE GAIN
igainf    =         p5                       ; POST GAIN
iduty     =         p6                       ; DUTY CYCLE OFFSET
islope    =         p7                       ; SLOPE OFFSET
itable    =         p8                       ; WAVESHAPING TABLE
izin      =         p9                       ; INPUT CHANNEL
izout     =         p10                      ; OUTPUT CHANNEL

asign     init      0                        ; DELAYED SIGNAL
kamp      linseg    0, .002, 1, p3-.004, 1, .002, 0 ; DECLICK
asig      zar       izin                     ; READ INPUT CHANNEL
asign     init      0                        ; DELAYED SIGNAL
aold      =         asign                    ; SAVE THE LAST SIGNAL
asign     =         igaini*asig/60000        ; NORMALIZE THE SIGNAL
aclip     tablei    asign, itable, 1, .5     ; READ THE WAVESHAPING TABLE
aclip     =         igainf*aclip*15000       ; RE-AMPLIFY THE SIGNAL
atemp     delayr    .1                       ; AMPLITUDE AND SLOPE BASED DELAY
aout      deltapi   (2-iduty*asign)/1500 + islope*(asign-aold)/300
          delayw    aclip

          if (gk_ctl20 > 63) then            ; CONTROL ASSIGN
          zaw       aout, izout              ; WRITE TO OUTPUT CHANNEL
          else
          zaw       asig, izout              ; BYPASS
          endif

          endin

; DISTORTION FEEDBACK GENERATOR
          instr     3014
igaini    =         p4                       ; PRE GAIN
igainf    =         p5                       ; POST GAIN
iduty     =         p6                       ; DUTY CYCLE SHIFT
itabd     =         p7                       ; DISTORTION TABLE
iresfqc   =         p8                       ; RESONANCE FREQUENCY
ideltim   =         p9                       ; FEEDBACK DELAY TIME
ifeedbk   =         p10                      ; FEEDBACK GAIN
itabc     =         p11                      ; LIMITER TABLE
izin      =         p12                      ; INPUT CHANNEL
izout     =         p13                      ; OUTPUT CHANNEL

asign     init      0                        ; INITIALIZE LAST VALUE
kdclick   linseg    0, .1, 1, p3-.3, 1, .2, 0 ; RAMP FEEDBACK IN AND OUT
kamp      linseg    0, .002, 1, p3-.004, 1, .002, 0 ; DECLICK
asig      zar       izin                     ; READ INPUT CHANNEL
asign     init      0                        ; INITIALIZE LAST VALUE
kamt      =         (gk_ctl25/127)           ; CONTROL FEEDBACK AMOUNT
kamts     portk     kamt, .1                 ; SMOOTH CONTROLLER
kamp      linseg    0, .002, 1, p3-.004, 1, .002, 0 ; DECLICK
afdbk     =         asig/100                 ; REDUCE ORIGINAL SIGNAL
adel1     delayr    ideltim                  ; FEED BACK DELAY
afilt     butterbp  adel1, iresfqc, iresfqc/4 ; FILTER THE DELAYED SIGNAL
kamprms   rms       afilt                    ; FIND RMS LEVEL
kampn     =         kamprms/30000            ; NORMALIZE RMS LEVEL 0-1.
kcomp     tablei    kampn, itabc, 1, 0       ; LOOK UP COMPRESSION VALUE IN TABLE
          delayw    afdbk+kcomp*ifeedbk*afilt *kamts ; ADD LIMITED FEEDBACK
aold      =         asign                    ; SAVE THE OLD VALUE
asign     =         (afilt)/60000            ; NORMALIZE
aclip     tablei    asign, itabd, 1, .5      ; WAVESHAPE WITH DISTORTION TABLE
aclip     =         igainf*aclip*15000       ; RESCALE
atemp     delayr    .1                       ; AMPLITUDE BASED DELAYS
aout      deltapi   (2-iduty*asign)/1500 + iduty*(asign-aold)/300
          delayw    aclip

          zaw       asig+(aout/2), izout     ; WRITE TO THE OUTPUT CHANNELS

          endin

; LOW PASS RESONANT FILTER
          instr     3015
kdur      =         p4                       ; SWEEP TIME
itab1     =         p5                       ; CUT-OFF FREQUENCY
itab2     =         p6                       ; RESONANCE
ilpmix    =         p7                       ; LOW-PASS SIGNAL MULTIPLIER
irzmix    =         p8                       ; RESONANCE SIGNAL MULTIPLIER
izin      =         p9                       ; INPUT CHANNEL
izout     =         p10                      ; OUTPUT CHANNEL
kfco      oscil     1, 1/kdur, itab1         ; CUT-OFF FREQUENCY ENVELOPE FROM TABLE
kfcort    =         sqrt(kfco)               ; NEEDED FOR THE FILTER
krezo     oscil     1, 1/kdur, itab2         ; RESONANCE ENVELOPE FROM TABLE
krez      =         krezo*kfco/500           ; ADD MORE RESONANCE AT HIGH FCO
kamp      linseg    0, .002, 1, p3-.004, 1, .002, 0 ; DECLICK
axn       zar       izin                     ; READ INPUT CHANNEL
ka1       =         1000/krez/kfco-1         ; COMPUTE FILTER COEFF. a1
ka2       =         100000/kfco/kfco         ; COMPUTE FILTER COEFF. a2
kb        =         1+ka1+ka2                ; COMPUTE FILTER COEFF. b
ay1       nlfilt    axn/kb, (ka1+2*ka2)/kb, -ka2/kb, 0, 0, 1 ; USE THE NON-LINEAR FILTER
ay        nlfilt    ay1/kb, (ka1+2*ka2)/kb, -ka2/kb, 0, 0, 1 ; AS AN ORDINARY FILTER
ka1lp     =         1000/kfco-1              ; RESONANCE OF 1 IS A LOW PASS FILTER
ka2lp     =         100000/kfco/kfco
kblp      =         1+ka1lp+ka2lp
ay1lp     nlfilt    axn/kblp, (ka1lp+2*ka2lp)/kblp, -ka2lp/kblp, 0, 0, 1 ; LOW-PASS FILTER
aylp      nlfilt    ay1lp/kblp, (ka1lp+2*ka2lp)/kblp, -ka2lp/kblp, 0, 0, 1
ayrez     =         ay - aylp                ; ExtRACT THE RESONANCE PART
ayrz      =         ayrez/kfco               ; USE LOWER AMPLITUDES AT HIGHER FCO
ay2       =         aylp*6*ilpmix + ayrz*300*irzmix ; SCALE THE LOW PASS AND RESONANCE SEPARATELY

          if (gk_ctl13 > 63) then            ; CONTROL ASSIGN
          zaw       ay2, izout               ; WRITE TO THE OUTPUT CHANNEL
          else
          zaw       axn, izout               ; BYPASS
          endif
          endin

; Auto Wah
          instr     3016

krate     =         p4                       ; AUTO WAH RATE
idepth    =         p5                       ; LOW PASS DEPTH
ilow      =         p6                       ; MINIMUM FREQUENCY
ifmix     =         p7/1000                  ; FORMANT MIX
itab1     =         p8                       ; WAVE FORM TABLE
izin      =         p9                       ; INPUT CHANNEL
izout     =         p10                      ; OUTPUT CHANNEL

kosc1     oscil     .5, krate, itab1, .25    ; OSCILATOR
kosc2     =         kosc1 + .5               ; RESCALE FOR 0-1
kosc3     =         kosc2                    ; FORMANT DEPTH 0-1
klopass   =         idepth*kosc2+ilow        ; LOW PASS FILTER RANGE
kform1    =         430*kosc2 + 300          ; FORMANT 1 RANGE
kamp1     =         ampdb(-2*kosc3 + 59)*ifmix ; FORMANT 1 LEVEL
kform2    =         220*kosc2 + 870          ; FORMANT 2 RANGE
kamp2     =         ampdb(-14*kosc3 + 55)*ifmix ; FORMANT 2 LEVEL
kform3    =         200*kosc2 + 2240         ; FORMANT 3 RANGE
kamp3     =         ampdb(-15*kosc3 + 32)*ifmix ; FORMANT 3 LEVEL
asig      zar       izin                     ; READ INPUT CHANNEL
afilt     butterlp  asig, klopass            ; LOW PASS FILTER
ares1     reson     afilt, kform1, kform1/8  ; COMPUTE SOME FORMANTS
ares2     reson     afilt, kform2, kform1/8  ; TO ADD CHARACTER TO THE
ares3     reson     afilt, kform3, kform1/8  ; SOUND
aresbal1  balance   ares1, afilt             ; ADJUST FORMANT LEVELS
aresbal2  balance   ares2, afilt
aresbal3  balance   ares3, afilt

          if (gk_ctl14 > 63) then            ; CONTROL ASSIGN
          zaw       afilt+kamp1*aresbal1+kamp2*aresbal2+kamp3*aresbal3, izout
          else
          zaw       asig, izout
          endif
          endin

; Talk-Box
          instr     3017
krate     =         p4                       ; VOWEL RATE
ixtab     =         p5                       ; INDEX TABLE
ifrmtab   =         p6                       ; FORMANT TABLE
iamptab   =         p7                       ; FORMANT AMPLITUDE TABLE
izin      =         p8                       ; INPUT CHANNEL
izout     =         p9                       ; OUTPUT CHANNEL

kptime    =         krate/128                ; TIME TO SLIDE HALF WAY TO NEXT FORMANT SET
kdeclick  linseg    1, p3-.002, 1, .002, 0   ; DECLICK
kformi    oscil     1, 1/krate, ixtab        ; READ THE FORMANT INDEX TABLE
kform1    table     3*kformi, ifrmtab        ; READ THE FIRST FORMANT FREQUENCY
kdb1      table     3*kformi, ifrmtab        ; READ THE FIRST FORMANT dB's
kamp1     =         dbamp(60+kdb1)/200       ; CONVERT FROM DECIBELS TO AMPLITUDE
kform2    table     3*kformi+1, ifrmtab      ; READ THE SECOND FORMANT FREQUENCY
kdb2      table     3*kformi+1, ifrmtab      ; READ THE SECOND FORMANT dB's
kamp2     =         dbamp(60+kdb2)/200       ; CONVERT dB TO AMP
kform3    table     3*kformi+2, ifrmtab      ; READ THE THIRD FORMANT FREQUENCY
kdb3      table     3*kformi+2, ifrmtab      ; READ THE THIRD FORMNAT dB's
kamp3     =         dbamp(60+kdb3)/200       ; CONVERT dB TO AMP
kfrm1p    portk     kform1, kptime, 300      ; PORTAMENTO TO THE NEXT FORMANT
kamp1p    portk     kamp1, kptime, .15       ; PORTAMENTO TO THE NEXT AMPLITUDE
kfrm2p    portk     kform2, kptime, 2000     ; REPEAT FOR SECOND
kamp2p    portk     kamp2, kptime, .15
kfrm3p    portk     kform3, kptime, 4000     ; AND AGAIN FOR THE THIRD
kamp3p    portk     kamp3, kptime, .15
asig      zar       izin                     ; OUTPUT CHANNEL
aform1    reson     asig, kfrm1p, kfrm1p/8   ; COMPUTE THE THREE RESONANCES
aform2    reson     asig, kfrm2p, kfrm2p/8
aform3    reson     asig, kfrm3p, kfrm3p/8
abal1     balance   aform1, asig             ; ADJUST THE LEVELS
abal2     balance   aform2, asig
abal3     balance   aform3, asig
aout      =         abal1*kamp1p+abal2*kamp2p+abal3*kamp3p ; SCALE AND SUM

          if (gk_ctl14 > 63) then            ; CONTROL ASSIGN
          zaw       aout*kdeclick, izout     ; WRITE TO THE OUTPUT CHANNEL
          else
          zaw       asig, izout              ; BYPASS
          endif

          endin

; 3 BAND EQUALIZER
          instr     3018
ilogain   =         p4                       ; LOW GAIN
imidgain  =         p5*1.2                   ; MIDRANGE GAIN
ihigain   =         p6                       ; HIGH GAIN
ilofco    =         p7                       ; LOW FREQUENCY CUT-OFF
ihifco    =         p8                       ; HIGH FREQUENCY CUT-OFF
izin      =         p9                       ; INPUT CHANNEL
izout     =         p10                      ; OUTPUT CHANNEL
asig      zar       izin                     ; READ FROM INPUT CHANNEL
alosig    butterlp  asig, ilofco             ; LOW PASS FILTER
atmpsig   butterhp  asig, ilofco-ilofco/4    ; HIGH PASS AT LOW FREQUENCY CUT-OFF
amidsig   butterlp  atmpsig, ihifco+ihifco/4 ; THEN LOW PASS AT HIGH FREQUENCY CUT-OFF
ahisig    butterhp  asig, ihifco             ; HI PASS FILTER
aout      =         ilogain*alosig+imidgain*amidsig+ihigain*ahisig ; APPLY GAIN AND RECONSTRUCT SIGNAL

          if (gk_ctl20 > 63) then            ; CONTROL ASSIGN
          zaw       aout, izout              ; WRITE TO OUTPUT CHANNEL
          else
          zaw       asig, izout              ; BYPASS
          endif
          endin

; RESONATOR
          instr     3019
itabres   =         p4                       ; RESONANCE TABLE
itabdb    =         p5                       ; AMPLITUDE TABLE
izin      =         p6                       ; INPUT CHANNEL
izout     =         p7                       ; OUTPUT CHANNEL
ires1     table     1, itabres               ; READ THE FOUR RESONANCE FREQUENCIES
ires2     table     2, itabres               ; FROM THE TABLE
ires3     table     3, itabres
ires4     table     4, itabres
idb1      table     1, itabdb                ; READ THE AMPLITUDES FROM THE TABLE
idb2      table     2, itabdb
idb3      table     3, itabdb
idb4      table     4, itabdb
iamp1     =         dbamp(idb1)/300          ; CONVERT dB TO AMPLITUDE
iamp2     =         dbamp(idb2)/300
iamp3     =         dbamp(idb3)/300
iamp4     =         dbamp(idb4)/300
asig      zar       izin                     ; READ FROM INPUT CHANNEL
ares1     reson     asig, ires1, ires1/8     ; FILTER THE RESONANCES
ares2     reson     asig, ires2, ires2/8
ares3     reson     asig, ires3, ires3/8
ares4     reson     asig, ires4, ires4/8
abal1     balance   ares1, asig              ; BALANCE THE RESONANCES
abal2     balance   ares2, asig              ; SCALE EACH AND OUTPUT
abal3     balance   ares3, asig
abal4     balance   ares4, asig

          if (gk_ctl20 > 63) then            ; CONTROL ASSIGN
          zaw       iamp1*abal1+iamp2*abal2+iamp3*abal3+iamp4*abal4, izout
          else
          zaw       asig, izout
          endif
          endin

; VIBRATO
          instr     3020

iamp      =         p4/1000                  ; VIBRATO AMPLITUDE
kfqc      =         gk_ctl21/16              ; p5 ; VIBRATO FREQUENCY
itab1     =         p5                       ; WAVE SHAPE
iphase    =         p6                       ; PHASE SHIFT
idelay    =         p7                       ; DELAY TIME BEFORE VIBRATO BEGINS
irmptim   =         p8                       ; RAMP TIME FOR VIBRATO
izin      =         p9                       ; INPUT CHANNEL
izout     =         p10                      ; OUTPUT CHANNEL
asig      zar       izin                     ; READ INPUT CHANNEL
kramp     linseg    0, idelay, 0, irmptim, 1, p3-idelay-irmptim, 1 ; DELAY AND RAMP VIBRATO
kvib      portk     (gk_ctl21/127), .1
kosc      oscil     kramp*iamp*kvib, kfqc, itab1 ; LOW FREQUENCY OSCILLATOR
atmp      delayr    3*iamp                   ; DELAY THE SIGNAL
aout      deltapi   kosc+1.5*iamp            ; VARIABLE DELAY TAP
          delayw    asig

          zaw       aout, izout              ; WRITE TO THE OUTPUT CHANNEL

          endin

; TREMELO
          instr     3021
iamp      =         p4
kfqc      =         (gk_ctl22/6)             ; p5
itab1     =         p5
iphase    =         p6
izin      =         p7
izout     =         p8

asig      zar       izin
kosc      oscil     iamp, kfqc, itab1, iphase
aout      =         asig*(kosc+1)/2

          if (gk_ctl12 > 63) then            ; CONTROL ASSIGN
          zaw       aout, izout
          else
          zaw       asig, izout
          endif
          endin

; PITCH SHIFTER
          instr     3022

ipshift   =         (p4<=1 ? p4-1 : p4/2)
itab1     =         p5
izin      =         p6
izout     =         p7

asig      zar       izin

fsig      pvsanal   asig, 1024, 256, 1024, 1
kpch, kamp pvspitch  fsig, .01

          if (kpch > 0) then
kfqc      =         kpch
          else
kfqc      =         440
          endif

kosc      oscil     1/kfqc, kfqc*ipshift, itab1
atmp      delayr    .1
aout      deltapi   kosc+1/kfqc
          delayw    asig

          if (gk_ctl18 > 63) then            ; CONTROL ASSIGN
          zaw       aout, izout
          else
          zaw       asig, izout
          endif
          endin

; RING MODULATOR

          instr     3023
izin1     =         p4
izin2     =         p5
izout     =         p6
asig1     zar       izin1
armod     =         asig1*asig1
aout      balance   armod, asig1*.75

          if (gk_ctl18 > 63) then            ; CONTROL ASSIGN
          zaw       aout, izout
          else
          zaw       asig1, izout
          endif

          endin

; PANNER
          instr     3024
iamp      =         p4
kfqc      =         (gk_ctl22/16)            ; p5
itab1     =         p5
iphase    =         p6
izin      =         p7
izoutl    =         p8
izoutr    =         p9

asig      zar       izin
kpan      portk     (gk_ctl22/127), .1
kosc      oscil     iamp*kpan, kfqc, itab1, iphase
kpanl     =         (kosc+1)/2
kpanr     =         1-kpanl
aoutl     =         asig*kpanl
aoutr     =         asig*kpanr

          zaw       aoutl, izoutl
          zaw       aoutr, izoutr
          endin

; FLANGER
          instr     3030
irate     =         p4
idepth    =         p5/1000
iwave     =         p6
ifdbk     =         p7
imix      =         p8
ideloff   =         p9/1000
iphase    =         p10
izin      =         p11
izout     =         p12
adel1     init      0
kamp      linseg    0, .002, 1, p3-.004, 1, .002, 0
asig      zar       izin
asig1     =         asig+ifdbk*adel1
aosc1     oscil     idepth, irate, iwave, iphase
aosc2     =         aosc1+ideloff
atemp     delayr    idepth+ideloff
adel1     deltapi   aosc2
          delayw    asig1
aout      =         (imix*adel1+asig)/2

          if (gk_ctl19 > 63) then            ; CONTROL ASSIGN
          zaw       aout, izout
          else
          zaw       asig, izout
          endif

          endin

; CHORUS
          instr     3035
irate     =         p4
idepth    =         p5/1000
iwave     =         p6
imix      =         p7
ideloff   =         p8/1000
iphase    =         p9
izin      =         p10
izout     =         p11
kamp      linseg    0, .002, 1, p3-.004, 1, .002, 0
asig      zar       izin
aosc1     oscil     idepth, irate, iwave, iphase
aosc2     =         aosc1+ideloff
atemp     delayr    idepth+ideloff
adel1     deltapi   aosc2
          delayw    asig
aout      =         (adel1*imix+asig)/1.25*kamp

; if (gk_ctl14 > 63) then ;CONTROL ASSIGN
          zaw       aout, izout
; else
; zaw     asig, izout
; endif

          endin

; Phaser
          instr     3037
irate     =         p4
idepth    =         p5/1000
iwave     =         p6
ifdbk     =         p7
imix      =         p8
ideloff   =         p9/1000
iphase    =         p10
izin      =         p11
izout     =         p12
aout      init      0
kamp      linseg    0, .002, 1, p3-.004, 1, .002, 0
asig      zar       izin
asig1     =         asig+ifdbk*aout
kosc1     oscil     idepth, irate, iwave, iphase
kosc2     =         kosc1+ideloff
atemp     delayr    idepth+ideloff
adel1     deltapi   kosc2
          delayw    asig1
aout      =         adel1-ifdbk*asig

          if (gk_ctl18 > 63) then            ; CONTROL ASSIGN
          zaw       aout/2, izout
          else
          zaw       asig, izout
          endif

          endin

; DELAY
          instr     3040
itim1     =         p4
ifdbk1    =         p5
ixfdbk1   =         p6
itim2     =         p7
ifdbk2    =         p8
ixfdbk2   =         p9
kamnt     =         p10
izinl     =         p11
izinr     =         p12
izoutl    =         p13
izoutr    =         p14
aoutl     init      0
aoutr     init      0
asigl     zar       izinl
asigr     zar       izinr
aoutl     delayr    itim1
          delayw    asigl+ifdbk1*aoutl+ixfdbk1*aoutr ; SUM DELAYED SIGNAL WITH ORIGINAL
aoutr     delayr    itim2                    ; AND ADD CROSS-FEEDBACK SIGNAL.
          delayw    asigr+ifdbk2*aoutr+ixfdbk2*aoutl

          if (gk_ctl17 > 63) then            ; CONTROL ASSIGN
          zaw       asigl+(aoutl*kamnt), izoutl
          zaw       asigr+(aoutr*kamnt), izoutr
          else
          zaw       asigl, izoutl
          zaw       asigr, izoutr
          endif
          endin

; REVERB
          instr     3045
kfblvl    =         p4
kfco      =         p5
ipitchm   =         p6
kamnt     =         p7
izin1     =         p8
izin2     =         p9
izoutl    =         p10
izoutr    =         p11

asigl     zar       izin1
asigr     zar       izin2
aoutl, aoutr reverbsc  asigl, asigr, kfblvl, kfco, sr, ipitchm

          if (gk_ctl16 > 63) then            ; CONTROL ASSIGN
          zaw       asigl+(aoutl*kamnt), izoutl
          zaw       asigr+(aoutr*kamnt), izoutr
          else
          zaw       asigl, izoutl
          zaw       asigr, izoutr
          endif
          endin

; MIXER SECTION
          instr     3099
asig1     zar       p4                       ; p4 = ch1 IN
igl1      init      p5*p6                    ; p5 = ch1 GAIN
igr1      init      p5*(1-p6)                ; p6 = ch1 PAN
asig2     zar       p7                       ; p7 = ch2 IN
igl2      init      p8*p9                    ; p8 = ch2 GAIN
igr2      init      p8*(1-p9)                ; p9 = ch2 PAN
asigl     =         asig1*igl1+asig2*igl2
asigr     =         asig1*igr1+asig2*igr2
          outs      asigl/32768, asigr/32768
          zacl      0, 30
          endin
</CsInstruments>
<CsScore>
; CURVES:
; COMPRESSION CURVE
f 1 0 1024 7 1 128 1 128 .4 256 .2 256 .1 256 .01
; LIMITING CURVE
f 2 0 1025 7 1 256 1 512 .01 257 .01
; DE-ESSER CURVE
f 3 0 1025 7 1 128 .5 128 .3 256 .2 256 .1 257 .01
; LIGHT TUBE DISTORTION
f 4 0 8192 8 -.8 336 -.78 800 -.7 5920 .7 800 .78 336 .8
; HEAVY TUBE DISTORTION
f 5 0 8192 7 -.8 934 -.79 934 -.77 934 -.64 1034 -.48 520 .47 2300 .48 1536 .48
; COMPRESSION CURVE
f 7 0 1025 7 1 128 1 128 .8 256 .6 256 .1 257 .01

; FILTER FUNCTIONS:
; CUTOFF
f 8 0 8192 -7 50 1024 300 1024 50 2048 300 4096 40
; RESONANCE
f 9 0 8192 -7 12 1024 10 1024 12 2048 10 4096 18

; WAVE FORMS:
; SINE WAVE
f 10 0 8192 10 1
; SQUARE WAVE
f 20 0 8192 7 1 4096 1 0 -1 4096 -1
; SAW WAVE
f 21 0 1024 7 1 1024 0

; FORMANT FUNCTIONS:
; MALE
f 11 0 16 -2 270 2290 3010 730 1090 2440 300 870 2240 570 840 2410 660 1720 2410 0
; FEMALE
f 12 0 16 -2 310 2790 3310 850 1220 2810 370 950 2670 590 920 2710 760 2050 2850 0
; CHILD
f 13 0 16 -2 370 3200 3730 1030 1370 3170 430 1170 3260 680 1060 3180 1010 2320 3320 0
; AMPLITUDES
f 14 0 16 -2 -4 -24 -28 -1 -5 -28 -3 -19 -43 0 -7 -34 -1 -12 -22 0
; Formants 0="ee", 1="aah", 2="oo", 3="aw", 4="ae"
f 15 0 8 -2 1 0 0 2 1 1 2 2

; RESONATOR FUNCTIONS
; ACOUSTIC GUITAR BODY RESONANCES
f 16 0 4 -2 100 200 400 1400
; AMPLITUDES IN dB.
f 17 0 4 -2 59 64 62 59

; SIGNAL IN
i 3001 0 30 1
; 3011 COMPRESSOR
; COMPRESSOR/LIMITER
;      STA DUR RMSTIME DELTIME TABLE POSTGAIN INCH OUTCH
i 3011 0   30  .02     .01     1     1.5      1    1
; 3012 DE-ESSER
; DE-ESSER
;        sta  dur  rmstime  deltime  table  frequency  postgain  inch  outch
; I 3012  0    600  .02      .01      1      5000       1         1     1
; 3013 TUBE DISTORTION
; TUBE AMP
;      STA DUR PREGAIN POSTGAIN DUTYOFFSET SLOPESHIFT TABLE INCH OUTCH
i 3013 0   30  1       1        1          1          5     1    1
; 3014 FEEDBACK
; DISTORTION FEEDBACK
;      STA DUR PRAMP PSTAMP DUTY D-TAB RES DELAY FDBK C-TAB INCH OUTCH
i 3014 0   30  1     1      1    5     880 .02   1.4  7     1    1
; 3015 RESONANT LOW-PASS FILTER
; STA  DUR SWEEP TIME TABLE1 TABLE2 LPMIX RZMIX INCH OUTCH
i 3015 0   30    2    8      9      1     1.5   1    1
; 3016 AUTO WAH
;       sta  dur   w-rate  depth  minfqc  vocalmix  table  inch  outch
; I 3016 0   600   2.5      10000  250     1         10     1     1
; 3017 TALK BOX
;      STA DUR RATE I-TABLE F-TABLE A-TABLE INCH OUTCH
i 3017 0   30  10   15      12      14      1    1
; 3018 3 BAND EQUALIZER
;      STA DUR LOGAIN MIDGAIN HIGAIN LOFCO HIFCO INCH OUTCH
i 3018 0   30  1      .1      .3     5000  15000 1    1
; 3019 RESONATOR
;       sta  dur  restab  dbtab inch  outch
; i 3019 0    600  16       17  1     1
; 3020 VIBRATO
; STA  DUR AMP FQC TABLE PHASE DELAY RAMPTIME INCH OUTCH
i 3020 0   30  1   10    0     .5    .5       1    1
; 3021 TREMELO
;       sta  dur   amp  fqc  table  phase  inch  outch
; I 3021 0    600   .9        20     0      1     1
; 3022 PITCH SHIFTER
; PITCH SHIFTER (NEWFQC=SHIFT*FQC)
;       sta  dur  shift  table  inch  outch
; i 3022 0    600  2      21     1     1
; 3023 RING MOD
;        STA  DUR  INCH1  INCH2  OUTCH
; i 3023  0    600  1      2      1
; 3024 PANNER
; PANNER
; STA  DUR AMP FREQ TABLE PHASE INCH OUTCH1 OUTCH2
i 3024 0.0 30  .9   10    0     1    1      2
; 3030 FLANGER
; FLANGER
;       sta  dur  rate   depth   wave  feedbk  mix  delay  phase  inch  outch
; (.1-4)
i 3030 0 30 .5 .5 10 .8 1 1 0   1 1
i 3030 0 30 .5 .5 10 .8 1 1 .25 2 2
; 3035 CHORUS
; CHORUS
;       sta  dur  rate   depth   wave  mix  delay  phase  inch  outch
; (.1-4)
i 3035 0 30 .5 2 10 1 25 0   1 1
i 3035 0 30 .5 2 10 1 20 .25 2 2
; 3037 PHASER
; PHASER
;      STA DUR RATE DEPTH WAVE FEEDBK MIX DELAY PHASE INCH OUTCH
i 3037 0   30  .5   1     10   .5     1   2     0     1    1
i 3037 0   30  .5   1     10   .5     1   2     .25   2    2
; 3040 STEREO DELAY
; STEREO DELAY
;      STA DUR DELAY1 FEEDBK1 XFEEDBK1 DELAY2 FEEDBK2 XFEEDBK2 AMOUNT INCH1 INCH2 OUTCH1 OUTCH2
i 3040 0   30  .15    .1      .6       .25    .1      .6       .3     1     2     1      2
; 3045 STEREO REVERB
; STEREO REVERB
;      STA DUR FEEDBK CUTOFF PCHMOD AMOUNT INCH1 INCH2 OUTCH1 OUTCH2
i 3045 0   30  .85    12500  .6     .5     1     2     1      2
; 3099 MIXER
; MIXER
;      STA DUR CH1 GAIN PAN CH2 GAIN PAN
i 3099 0   30  1   1    1   2   1    0
</CsScore>
</CsoundSynthesizer>
