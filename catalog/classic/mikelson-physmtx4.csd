<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-physmtx4.csd: Physical Model Band, the Long Piece
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; PHYSICAL MODELS
; CODED:        1/22/97 HANS MIKELSON

; BASS PHYSICAL MODEL
          instr     2

; INITIALIZATIONS
ifqc      init      cpspch(p5)
ipluck    init      1 / ifqc * p6
kcount    init      0
adline    init      0
ablock2   init      0
ablock3   init      0
afiltr    init      0
afeedbk   init      0

koutenv   linseg    0, .01, 1, p3 - .11, 1, .1, 0        ; AMPLITUDE ENVELOPE
kfltenv   linseg    0, 1.5, 1, 1.5, 0                    ; FILTER ENVELOPE

; THIS ENVELOPE LOADS THE STRING WITH A TRIANGLE WAVE.
kenvstr   linseg    0, ipluck / 4, - p4 / 2, ipluck / 2, p4 / 2, ipluck / 4, 0, p3 - ipluck, 0

aenvstr   =         kenvstr                              ; CONVERT TO AUDIO RATE FOR FILTERING
ainput    tone      aenvstr, ifqc * 2                    ; FILTER THE TRIANLE TO ROUND OFF THE PEAK

ablock2   =         afeedbk - ablock3 + .99 * ablock2    ; THIS IS A DC BLOCKING FILTER
ablock3   =         afeedbk                              ; USED TO PREVENT DRIFT AWAY FROM
ablock    =         ablock2                              ; ZERO.

adline    delay     ablock + ainput, 1 / ifqc - 15 / sr  ; DELAY LINE LENGTH 1/FREQUENCY.
afeedbk   tone      adline, 400                          ; FILTERED FEEDBACK.

abody1    reson     afeedbk, 110, 40                     ; TWO BODY RESONANCES ARE ADDED
abody1    =         abody1 / 5000                        ; TO THE TONE.
abody2    reson     afeedbk, 70, 20
abody2    =         abody2 / 50000

aout      =         afeedbk
          outall    50 * koutenv * (aout + kfltenv * (abody1 + abody2))

          endin

; FLUTE INSTRUMENT BASED ON PERRY COOK'S SLIDE FLUTE

          instr     3

aflute1   init      0
ifqc      =         cpspch(p5)
ipress    =         p6
ibreath   =         p7
ifeedbk1  =         p8
ifeedbk2  =         p9

kenv1     linseg    0, .06, 1.1 * ipress, .2, ipress, p3 - .16, ipress, .02, 0 ; FLOW SETUP
kenv2     linseg    0, .01, 1, p3 - .02, 1, .01, 0       ; FLOW MUST BE ABOUT 1 OR IT WILL BLOW UP
kenvibr   linseg    0, .5, 0, .5, 1, p3 - 1, 1           ; VIBRATO ENVELOPE

aflow1    rand      kenv1                                ; NOISE IS USED TO SIMULATE BREATH SOUND.
kvibr     oscil     .1 * kenvibr, 5, 3                   ; LOW FREQUENCY VIBRATO
asum1     =         ibreath * aflow1 + kenv1 + kvibr     ; ADD FLOW, NOISE AND VIBRATO.
asum2     =         asum1 + aflute1 * ifeedbk1           ; ADD ABOVE TO SCALED FEEDBACK.
afqc      =         1 / ifqc - asum1 / 20000 - 9 / sr + ifqc / 12000000 ; FIND DELAY LENGTH.

atemp1    delayr    1 / ifqc / 2                         ; THE EMBOUCHOURE DELAY SHOULD
ax        deltapi   afqc / 2                             ; BE ABOUT 1/2 THE BORE DELAY.
          delayw    asum2

apoly     =         ax - ax * ax * ax                    ; A POLYNOMIAL IS USED TO ADJUST
asum3     =         apoly + aflute1 * ifeedbk2           ; THE FEEDBACK.

avalue    tone      asum3, 2000

; BORE, THE BORE LENGTH DETERMINES PITCH.  SHORTER IS HIGHER PITCH.
atemp2    delayr    1 / ifqc
aflute1   deltapi   afqc
          delayw    avalue

          outall    avalue * p4 * kenv2

          endin

; CLARINET INSTRUMENT BASED ON PERRY COOK'S CLARINET

          instr     4
areedbell init      0
ifqc      =         cpspch(p5)
ifco      =         p7
ibore     =         1/ifqc-15/sr

kenv1     linseg    0, .005, .55+.3*p6, p3-.015, .55+.3*p6, .01, 0
kenvibr   linseg    0, .1, 0, .9, 1, p3-1, 1             ; VIBRATO ENVELOPE

kemboff   =         p8                                   ; CAN BE USED TO ADJUST REED STIFFNESS.

avibr     oscil     .1 * kenvibr, 5, 3                   ; BREATH PRESSURE.
apressm   =         kenv1 + avibr

arefilt   tone      areedbell, ifco                      ; REFLECTION FILTER FROM THE BELL IS LOWPASS.

abellreed delay     arefilt, ibore                       ; THE DELAY FROM BELL TO REED.

; BACK PRESSURE AND REED TABLE LOOK UP.
asum2     =         - apressm -.95 * arefilt - kemboff
areedtab  tablei    asum2 / 4 + .34, p9, 1, .5
amult1    =         asum2 * areedtab

; FORWARD PRESSURE
asum1     =         apressm + amult1

areedbell delay     asum1, ibore

aofilt    atone     areedbell, ifco

          outall    aofilt * p4

          endin

          instr     8                                    ; DRUM STICK 1

gadrum    init      0

; FREQUENCY
ifqc      =         cpspch(p5)

; AMP ENVELOPE
; kampenv  linseg    0, .01, 1, p3 - .01, 1

; INITIALIZE THE DELAY LINE WITH NOISE
ashape    linseg    0, 1/ifqc/8, -p4/2, 1/ifqc/4, p4/2, 1/ifqc/8, 0, p3-1/ifqc, 0
gadrum    tone      ashape, p6

          endin

          instr     9                                    ; A SQUARE DRUM

itube     init      p7
ifdbck1   init      p8
ifdbck2   init      p9
iwidth    init      p10
ilength   init      p11
idiagnl   =         sqrt(iwidth * iwidth + ilength * ilength)
ifco      init      2000

anodea    init      0
anodeb    init      0
anodec    init      0
anoded    init      0
afiltr    init      0

; Ê
ifqc      =         cpspch(p5)
ipfilt    =         p6

; AMPLITUDE ENVELOPE
kampenv   linseg    0, .01, p4, p3-.02, p4, .01, 0

; DELAY LINES
alineab   delay     anodea + gadrum + afiltr, ilength / ifqc
alineba   delay     anodeb + gadrum + afiltr, ilength / ifqc
alinebc   delay     anodeb + gadrum + afiltr, iwidth / ifqc
alinecb   delay     anodec + gadrum + afiltr, iwidth / ifqc
alinecd   delay     anodec + gadrum + afiltr, ilength / ifqc
alinedc   delay     anoded + gadrum + afiltr, ilength / ifqc
alinead   delay     anodea + gadrum + afiltr, iwidth / ifqc
alineda   delay     anoded+gadrum+afiltr, iwidth/ifqc
alineac   delay     anodea+gadrum+afiltr, idiagnl/ifqc
alineca   delay     anodec+gadrum+afiltr, idiagnl/ifqc
alinebd   delay     anodeb+gadrum+afiltr, idiagnl/ifqc
alinedb   delay     anoded+gadrum+afiltr, idiagnl/ifqc

; FILTER THE DELAYED SIGNAL AND FEEDBACK INTO THE DELAY.
; IMPLEMENTS DC BLOCKING.
anodea    butterlp  -(alineba + alineca + alineda)/ifdbck1, ifco
anodeb    butterlp  -(alineba + alineca + alineda)/ifdbck1, ifco
anodec    butterlp  -(alineba + alineca + alineda)/ifdbck1, ifco
anoded    butterlp  -(alineba + alineca + alineda)/ifdbck1, ifco

; BODY RESONANCE
atube     delay     anodea, itube / ifqc
afiltr    tone      atube / ifdbck2, 1000

; SCALE AND OUTPUT
aout      butterhp  anodea, 20
          outall    aout * kampenv *  .0305

          endin
</CsInstruments>
<CsScore>
; Drum, bass, flute and clarinette physical models
; a0 0 352
; TABLE FOR REED PHYSICAL MODEL
f 1 0 256 7 1 80 1 156 -1 20 -1

; SINE
f 3 0 1024 10 1

t 0 600

; DRUM 1
;   start  dur  amp    pitch prefilter  tube  feedbk1  feedbk2  length  width  description
i 9 0 2 200 8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 + 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 4 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 4 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 4 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 4 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 4 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 4 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 4 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 4 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 4 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 4 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 4 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 4 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 4 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 4 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 4 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 4 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 4 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 4 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 4 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 4 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 4 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 4 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum
i 9 . 2 .   9.00 1000 4 3.0 4.8 1 .5  ; Wood Block 1
i 9 . 2 .   8.00 1000 4 3.2 4.3 1 .7  ; Latin Drum

; DRUMSTICK
;   start  dur  amp   pitch  prefilter  description
i 8 0 2 .5  7.06 850  ; Latin Drum
i 8 + 2 .3  7.03 650  ; Latin Drum
i 8 . 2 .23 8.10 400  ; Wood Block 1
i 8 . 4 .35 7.06 850  ; Latin Drum
i 8 . 2 .43 7.03 850  ; Latin Drum
i 8 . 2 .27 9.00 400  ; Wood Block 1
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .3  7.03 650  ; Latin Drum
i 8 . 2 .23 8.10 400  ; Wood Block 1
i 8 . 4 .35 7.06 850  ; Latin Drum
i 8 . 2 .43 7.03 850  ; Latin Drum
i 8 . 2 .27 9.00 400  ; Wood Block 1
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .3  7.03 650  ; Latin Drum
i 8 . 2 .23 8.10 400  ; Wood Block 1
i 8 . 4 .35 7.06 850  ; Latin Drum
i 8 . 2 .43 7.03 850  ; Latin Drum
i 8 . 2 .27 9.00 400  ; Wood Block 1
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .3  7.03 650  ; Latin Drum
i 8 . 2 .23 8.10 400  ; Wood Block 1
i 8 . 4 .35 7.06 850  ; Latin Drum
i 8 . 2 .43 7.03 850  ; Latin Drum
i 8 . 2 .27 9.00 400  ; Wood Block 1
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .3  7.03 650  ; Latin Drum
i 8 . 2 .23 8.10 400  ; Wood Block 1
i 8 . 4 .35 7.06 850  ; Latin Drum
i 8 . 2 .43 7.03 850  ; Latin Drum
i 8 . 2 .27 9.00 400  ; Wood Block 1
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .3  7.03 650  ; Latin Drum
i 8 . 2 .23 8.10 400  ; Wood Block 1
i 8 . 4 .35 7.06 850  ; Latin Drum
i 8 . 2 .43 7.03 850  ; Latin Drum
i 8 . 2 .27 9.00 400  ; Wood Block 1
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .3  7.03 650  ; Latin Drum
i 8 . 2 .23 8.10 400  ; Wood Block 1
i 8 . 4 .35 7.06 850  ; Latin Drum
i 8 . 2 .43 7.03 850  ; Latin Drum
i 8 . 2 .27 9.00 400  ; Wood Block 1
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .3  7.03 650  ; Latin Drum
i 8 . 2 .23 8.10 400  ; Wood Block 1
i 8 . 4 .35 7.06 850  ; Latin Drum
i 8 . 2 .43 7.03 850  ; Latin Drum
i 8 . 2 .27 9.00 400  ; Wood Block 1
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .3  7.03 650  ; Latin Drum
i 8 . 2 .23 8.10 400  ; Wood Block 1
i 8 . 4 .35 7.06 850  ; Latin Drum
i 8 . 2 .43 7.03 850  ; Latin Drum
i 8 . 2 .27 9.00 400  ; Wood Block 1
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .3  7.03 650  ; Latin Drum
i 8 . 2 .23 8.10 400  ; Wood Block 1
i 8 . 4 .35 7.06 850  ; Latin Drum
i 8 . 2 .43 7.03 850  ; Latin Drum
i 8 . 2 .27 9.00 400  ; Wood Block 1
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .3  7.03 650  ; Latin Drum
i 8 . 2 .23 8.10 400  ; Wood Block 1
i 8 . 4 .35 7.06 850  ; Latin Drum
i 8 . 2 .43 7.03 850  ; Latin Drum
i 8 . 2 .27 9.00 400  ; Wood Block 1
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .3  7.03 650  ; Latin Drum
i 8 . 2 .23 8.10 400  ; Wood Block 1
i 8 . 4 .35 7.06 850  ; Latin Drum
i 8 . 2 .43 7.03 850  ; Latin Drum
i 8 . 2 .27 9.00 400  ; Wood Block 1
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .3  7.03 650  ; Latin Drum
i 8 . 2 .23 8.10 400  ; Wood Block 1
i 8 . 4 .35 7.06 850  ; Latin Drum
i 8 . 2 .43 7.03 850  ; Latin Drum
i 8 . 2 .27 9.00 400  ; Wood Block 1
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .3  7.03 650  ; Latin Drum
i 8 . 2 .23 8.10 400  ; Wood Block 1
i 8 . 4 .35 7.06 850  ; Latin Drum
i 8 . 2 .43 7.03 850  ; Latin Drum
i 8 . 2 .27 9.00 400  ; Wood Block 1
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .3  7.03 650  ; Latin Drum
i 8 . 2 .23 8.10 400  ; Wood Block 1
i 8 . 4 .35 7.06 850  ; Latin Drum
i 8 . 2 .43 7.03 850  ; Latin Drum
i 8 . 2 .27 9.00 400  ; Wood Block 1
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .3  7.03 650  ; Latin Drum
i 8 . 2 .23 8.10 400  ; Wood Block 1
i 8 . 4 .35 7.06 850  ; Latin Drum
i 8 . 2 .43 7.03 850  ; Latin Drum
i 8 . 2 .27 9.00 400  ; Wood Block 1
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .3  7.03 650  ; Latin Drum
i 8 . 2 .23 8.10 400  ; Wood Block 1
i 8 . 4 .35 7.06 850  ; Latin Drum
i 8 . 2 .43 7.03 850  ; Latin Drum
i 8 . 2 .27 9.00 400  ; Wood Block 1
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .3  7.03 650  ; Latin Drum
i 8 . 2 .23 8.10 400  ; Wood Block 1
i 8 . 4 .35 7.06 850  ; Latin Drum
i 8 . 2 .43 7.03 850  ; Latin Drum
i 8 . 2 .27 9.00 400  ; Wood Block 1
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .3  7.03 650  ; Latin Drum
i 8 . 2 .23 8.10 400  ; Wood Block 1
i 8 . 4 .35 7.06 850  ; Latin Drum
i 8 . 2 .43 7.03 850  ; Latin Drum
i 8 . 2 .27 9.00 400  ; Wood Block 1
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .3  7.03 650  ; Latin Drum
i 8 . 2 .23 8.10 400  ; Wood Block 1
i 8 . 4 .35 7.06 850  ; Latin Drum
i 8 . 2 .43 7.03 850  ; Latin Drum
i 8 . 2 .27 9.00 400  ; Wood Block 1
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .3  7.03 650  ; Latin Drum

i 8 . 2 .23 8.10 400  ; Wood Block 1
i 8 . 4 .35 7.06 850  ; Latin Drum
i 8 . 2 .43 7.03 850  ; Latin Drum
i 8 . 2 .27 9.00 400  ; Wood Block 1
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .5  7.06 850  ; Latin Drum
i 8 . 2 .3  7.03 650  ; Latin Drum
i 8 . 2 .23 8.10 400  ; Wood Block 1
i 8 . 4 .35 7.06 850  ; Latin Drum
i 8 . 2 .43 7.03 850  ; Latin Drum
i 8 . 2 .27 9.00 400  ; Wood Block 1
i 8 . 2 .5  7.06 850  ; Latin Drum

; PLUCKED BASS
;   START DUR AMP   PITCH PLUCKDUR
i 2 16    4   .0244 6.00  0.25
i 2 +     2   .0305 6.01  0.32
i 2 .     4   .0427 6.05  0.42
i 2 .     2   .0549 6.07  0.14
i 2 .     2   .0427 6.05  0.24
i 2 .     2   .0305 6.01  0.34
i 2 .     4   .0244 6.00  0.35
i 2 .     2   .0214 5.10  0.25
i 2 .     4   .0305 6.00  0.32
i 2 .     2   .0214 5.10  0.42
i 2 .     4   .0305 6.00  0.24
i 2 .     4   .0244 6.00  0.35
i 2 .     2   .0214 5.10  0.25
i 2 .     4   .0305 6.00  0.32
i 2 .     2   .0214 5.10  0.42
i 2 .     4   .0305 6.00  0.24
i 2 .     4   .0244 6.00  0.35
i 2 .     2   .0214 5.10  0.25
i 2 .     4   .0305 6.00  0.32
i 2 .     2   .0214 5.10  0.42
i 2 .     4   .0305 6.00  0.24
i 2 .     4   .0244 6.00  0.35
i 2 .     2   .0214 5.10  0.25
i 2 .     4   .0305 6.00  0.32
i 2 .     2   .0214 5.10  0.42
i 2 .     4   .0305 6.00  0.24
i 2 .     8   .0244 6.00  0.35
i 2 .     8   .0214 5.10  0.42
i 2 .     8   .0244 6.00  0.35
i 2 .     8   .0214 5.10  0.42
i 2 .     8   .0244 6.00  0.35
i 2 .     8   .0214 5.10  0.42
i 2 .     8   .0244 6.00  0.35
i 2 .     8   .0214 5.10  0.42
i 2 .     4   .0244 6.00  0.35
i 2 .     2   .0214 5.10  0.25
i 2 .     4   .0305 6.00  0.32
i 2 .     2   .0214 5.10  0.42
i 2 .     4   .0305 6.00  0.24
i 2 .     4   .0244 6.00  0.35
i 2 .     2   .0214 5.10  0.25
i 2 .     4   .0305 6.00  0.32
i 2 .     2   .0214 5.10  0.42
i 2 .     4   .0305 6.00  0.24
i 2 .     4   .0244 6.00  0.35
i 2 .     2   .0214 5.10  0.25
i 2 .     4   .0305 6.00  0.32
i 2 .     2   .0214 5.10  0.42
i 2 .     4   .0305 6.00  0.24
i 2 .     4   .0244 6.00  0.35
i 2 .     2   .0214 5.10  0.25
i 2 .     4   .0305 6.00  0.32
i 2 .     2   .0214 5.10  0.42
i 2 .     4   .0305 6.00  0.24
i 2 .     8   .0244 6.00  0.35
i 2 .     8   .0214 5.10  0.42
i 2 .     8   .0244 6.00  0.35
i 2 .     8   .0214 5.10  0.42
i 2 .     8   .0244 6.00  0.35
i 2 .     8   .0214 5.10  0.42
i 2 .     8   .0244 6.00  0.35
i 2 .     8   .0214 5.10  0.42
i 2 .     4   .0244 6.00  0.35
i 2 .     2   .0214 5.10  0.25
i 2 .     4   .0305 6.00  0.32
i 2 .     2   .0214 5.10  0.42
i 2 .     4   .0305 6.00  0.24
i 2 .     4   .0244 6.00  0.35
i 2 .     2   .0214 5.10  0.25
i 2 .     4   .0305 6.00  0.32
i 2 .     2   .0214 5.10  0.42
i 2 .     4   .0305 6.00  0.24
i 2 .     4   .0244 6.00  0.35
i 2 .     2   .0214 5.10  0.25
i 2 .     4   .0305 6.00  0.32
i 2 .     2   .0214 5.10  0.42
i 2 .     4   .0305 6.00  0.24
i 2 .     16  .0366 6.00  0.55

; SLIDE FLUTE
;   START DUR AMPLITUDE PITCH PRESSURE BREATH FEEDBK1 FEEDBK2
i 3 48    4   .122      8.00  0.92     .036   .4      .4
i 3 +     4   <         8.01  0.96     .      .       .
i 3 .     4   <         8.03  0.97     .      .       .
i 3 .     4   <         8.04  0.98     .      .       .
i 3 .     16  .214      9.00  1.00     .      .       .
i 3 .     8   .183      9.01  0.98     .      .       .
i 3 .     8   .         8.10  0.99     .      .       .
i 3 .     16  .214      9.00  1.00     .      .       .
i 3 .     8   .183      8.05  0.98     .      .       .
i 3 .     8   .         8.07  0.99     .      .       .
i 3 .     16  .214      8.10  1.00     .      .       .
i 3 .     8   .122      8.05  0.98     .      .       .
i 3 .     8   <         8.01  0.99     .      .       .
i 3 .     32  .214      8.00  1.00     .      .       .

; CLARINET
;    start  dur    amp      pitch   press  filter     embouchure  reed table
; (20000) (8.00-9.00) (0-2) (500-1200) (0-1)
i 4 176 16 .0916 8.00 1.5 1000 .22 1
i 4 +   4  <     8.01 1.8 1000 .24 1
i 4 .   2  <     8.03 1.6 1000 .26 1
i 4 .   2  <     8.04 1.7 1000 .24 1
i 4 .   2  <     8.05 1.6 1000 .28 1
i 4 .   2  <     8.07 1.7 1000 .26 1
i 4 .   4  <     8.10 1.7 1000 .22 1
i 4 .   16 .214  9.00 1.8 1000 .18 1
i 4 .   8  .183  8.05 1.6 1000 .20 1
i 4 .   2  .     7.10 1.7 1000 .24 1
i 4 .   2  .     8.01 1.7 1000 .26 1
i 4 .   4  .     8.07 1.7 1000 .28 1
i 4 .   16 .214  8.10 1.8 1000 .32 1
i 4 .   8  .183  8.05 1.6 1000 .30 1
i 4 .   2  .     8.01 1.5 1000 .34 1
i 4 .   2  .     7.07 1.5 1000 .30 1
i 4 .   4  .153  7.10 1.5 1000 .26 1
i 4 .   32 .229  8.00 1.4 1000 .22 1

; DRUMBELL SOLO BEGINS AT 352
;   START DUR AMP PITCH PREFILTER TUBE FEEDBK1 FEEDBK2 LENGTH WIDTH
i 9 352   16  200 8.00  1500      4    3.5     2.2     1      .21
i 9 +     16  200 8.00  1500      4    3.5     2.3     1      .22
i 9 .     4   120 8.05  1500      4    3.1     3.1     1      .2
i 9 .     4   120 8.05  1500      4    3.1     3.1     1      .2
i 9 .     2   110 8.05  700       4    3.2     3.5     1      .5
i 9 .     6   120 8.05  1500      4    3.1     3.1     1      .2
i 9 .     1   100 8.05  700       4    3.2     3.5     1      .5
i 9 .     .   <   8.05  700       4    3.2     .       1      <
i 9 .     .   <   8.05  700       4    3.2     .       1      <
i 9 .     .   <   8.05  700       4    3.2     .       1      <
i 9 .     .   <   8.05  700       4    3.2     .       1      <
i 9 .     .   <   8.05  700       4    3.2     .       1      <
i 9 .     .   <   8.05  700       4    3.2     .       1      <
i 9 .     .   <   8.05  700       4    3.2     .       1      <
i 9 .     .   50  8.05  700       4    3.2     .       1      .2
i 9 .     2   110 8.05  700       4    3.2     .       1      .5
i 9 .     6   120 8.05  1500      4    3.1     3.1     1      .2
i 9 .     4   120 8.05  1500      4    3.1     3.8     1      .2
i 9 .     4   120 8.05  1500      4    3.1     3.8     1      .2
i 9 .     2   110 8.05  700       4    3.2     4.2     1      .5
i 9 .     6   120 8.05  1500      4    3.1     3.8     1      .2
i 9 .     1   50  8.05  700       4    3.2     3.8     1      .2
i 9 .     .   <   8.05  700       4    3.2     .       1      <
i 9 .     .   <   8.05  700       4    3.2     .       1      <
i 9 .     .   <   8.05  700       4    3.2     .       1      <
i 9 .     .   <   8.05  700       4    3.2     .       1      <
i 9 .     .   <   8.05  700       4    3.2     .       1      <
i 9 .     .   <   8.05  700       4    3.2     .       1      <
i 9 .     .   <   8.05  700       4    3.2     .       1      <
i 9 .     .   150 8.05  700       4    3.2     .       1      .4
i 9 .     2   110 8.05  700       4    3.2     .       1      .5
i 9 .     6   120 8.05  1500      4    3.1     3.5     1      .2
i 9 .     4   120 8.00  1500      4    3.1     3.8     1      .2
i 9 .     4   120 .     1500      4    3.1     3.8     1      .2
i 9 .     2   110 .     700       4    3.2     4.2     1      .5
i 9 .     6   120 .     1500      4    3.1     3.8     1      .2
i 9 .     1   100 .     700       4    3.2     3.8     1      .5
i 9 .     .   <   .     700       4    .       .       1      <
i 9 .     .   <   .     700       4    .       .       1      <
i 9 .     .   <   .     700       4    .       .       1      <
i 9 .     .   <   .     700       4    .       .       1      <
i 9 .     .   <   .     700       4    .       .       1      <
i 9 .     .   <   .     700       4    .       .       1      <
i 9 .     .   <   .     700       4    .       .       1      <
i 9 .     .   30  .     700       4    .       .       1      .2
i 9 .     2   120 .     700       4    .       3.8     1      .5
i 9 .     6   150 .     1500      4    3.1     4.1     1      .2
i 9 .     4   150 .     1500      4    3.1     3.8     1      .2
i 9 .     4   150 .     1500      4    3.1     3.8     1      .2
i 9 .     2   120 .     700       4    3.2     4.2     1      .5
i 9 .     6   150 .     1500      4    3.1     3.8     1      .2
i 9 .     1   30  .     700       4    3.2     4.1     1      .2
i 9 .     .   <   .     700       4    3.2     .       1      <
i 9 .     .   <   .     700       4    3.2     .       1      <
i 9 .     .   <   .     700       4    3.2     .       1      <
i 9 .     .   <   .     700       4    3.2     .       1      <
i 9 .     .   <   .     700       4    3.2     .       1      <
i 9 .     .   <   .     700       4    3.2     .       1      <
i 9 .     .   <   .     700       4    3.2     .       1      <
i 9 .     .   100 .     700       4    3.2     .       1      .4
i 9 .     2   120 .     700       4    3.2     3.8     1      .5
i 9 .     6   150 .     1500      4    3.1     4.1     1      .2
i 9 .     32  300 7.07  500       6.5  3.3     2.8     1      .7
i 8 352   16  .15 9.00  700  ; Long Bell
i 8 +     16  .15 9.00  700  ; Long Bell
i 8 .     4   .15 9.06  700  ; Short Bell
i 8 .     4   .15 9.06  700  ; Short Bell
i 8 .     2   .13 10.00 600  ; Heavy Glass
i 8 .     6   .15 9.06  700  ; Short Bell
i 8 .     1   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     2   .17 10.00 600  ; Heavy Glass
i 8 .     6   .15 9.06  700  ; Short Bell
i 8 .     4   .15 9.06  700  ; Short Bell
i 8 .     4   .15 9.06  700  ; Short Bell
i 8 .     2   .17 10.00 600  ; Heavy Glass
i 8 .     6   .15 9.06  700  ; Short Bell
i 8 .     1   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     2   .17 10.00 600  ; Heavy Glass
i 8 .     6   .15 9.06  700  ; Short Bell
i 8 .     4   .15 9.06  700  ; Short Bell
i 8 .     4   .15 9.06  700  ; Short Bell
i 8 .     2   .17 10.00 600  ; Heavy Glass
i 8 .     6   .15 9.06  700  ; Short Bell
i 8 .     1   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     2   .17 10.00 600  ; Heavy Glass
i 8 .     6   .15 9.06  700  ; Short Bell
i 8 .     4   .15 9.06  700  ; Short Bell
i 8 .     4   .15 9.06  700  ; Short Bell
i 8 .     2   .17 10.00 600  ; Heavy Glass
i 8 .     6   .15 9.06  700  ; Short Bell
i 8 .     1   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     .   .17 10.00 600  ; Heavy Glass
i 8 .     2   .17 10.00 600  ; Heavy Glass
i 8 .     6   .15 9.06  700  ; Short Bell
i 8 .     32  .2  8.05  700  ; Deep Bell
</CsScore>
</CsoundSynthesizer>
