<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-19physmod1.csd: Physical Models: Bass, Flute, Clarinet and Drum
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; PHYSICAL MODELS 1
; CODED:        1/22/97 HANS MIKELSON

; BASS PHYSICAL MODEL
          instr     2

; INITIALIZATIONS
ifqc      =         cpspch(p5)
ipluck    =         1/ifqc*p6
kcount    init      0
adline    init      0
ablock2   init      0
ablock3   init      0
afiltr    init      0
afeedbk   init      0

koutenv   linseg    0, .01, 1, p3-.11, 1, .1, 0  ; Output envelope
kfltenv   linseg    0, 1.5, 1, 1.5, 0

; THIS ENVELOPE LOADS THE STRING WITH A TRIANGLE WAVE
kenvstr   linseg    0, ipluck/4, -p4/2, ipluck/2, p4/2, ipluck/4, 0, p3-ipluck, 0

aenvstr   =         kenvstr
ainput    tone      aenvstr, 200

; DC BLOCKER
ablock2   =         afeedbk-ablock3+.99*ablock2
ablock3   =         afeedbk
ablock    =         ablock2

; DELAY LINE WITH FILTERED FEEDBACK
adline    delay     ablock+ainput, 1/ifqc-15/sr
afiltr    tone      adline, 400

; RESONANCE OF THE BODY
abody1    reson     afiltr, 110, 40
abody1    =         abody1/5000
abody2    reson     afiltr, 70, 20
abody2    =         abody2/50000

afeedbk   =         afiltr

aout      =         afeedbk
          outall    50*koutenv*(aout + kfltenv*(abody1 + abody2))

          endin

; FLUTE INSTRUMENT BASED ON PERRY COOK'S SLIDE FLUTE

          instr     3

aflute1   init      0
ifqc      =         cpspch(p5)
ipress    =         p6
ibreath   =         p7
ifeedbk1  =         p8
ifeedbk2  =         p9

; FLOW SETUP
kenv1     linseg    0, .06, 1.1*ipress, .2, ipress, p3-.16, ipress, .02, 0
kenv2     linseg    0, .01, 1, p3-.02, 1, .01, 0
kenvibr   linseg    0, .5, 0, .5, 1, p3-1, 1     ; Vibrato envelope

; THE VALUES MUST BE APPROXIMATELY -1 TO 1 OR THE CUBIC WILL BLOW UP
aflow1    rand      kenv1
kvibr     oscil     .1*kenvibr, 5, 3

; ibreath CAN BE USED TO ADJUST THE NOISE LEVEL
asum1     =         ibreath*aflow1 + kenv1 + kvibr
asum2     =         asum1 + aflute1*ifeedbk1

afqc      =         1/ifqc - asum1/20000 -9/sr + ifqc/12000000

; EMBOUCHURE DELAY SHOULD BE 1/2 THE BORE DELAY
; ax    delay   asum2, (1/ifqc-10/sr)/2
atemp1    delayr    1/ifqc/2
ax        deltapi   afqc/2                       ; - asum1/ifqc/10 + 1/1000
          delayw    asum2

apoly     =         ax - ax*ax*ax
asum3     =         apoly + aflute1*ifeedbk2

avalue    tone      asum3, 2000

; BORE, THE BORE LENGTH DETERMINES PITCH.  SHORTER IS HIGHER PITCH
atemp2    delayr    1/ifqc
aflute1   deltapi   afqc
          delayw    avalue

          outall    avalue*p4*kenv2

          endin

; CLARINET INSTRUMENT BASED ON PERRY COOK'S CLARINET

          instr     4
areedbell init      0
ifqc      =         cpspch(p5)
ifco      =         p7
ibore     =         1/ifqc-15/sr

; I GOT THE ENVELOPE FROM PERRY COOKE'S CLARINET
kenv1     linseg    0, .005, .55 + .3*p6, p3 - .015, .55 + .3*p6, .01, 0
kenvibr   linseg    0, .1, 0, .9, 1, p3-1, 1     ; VIBRATO ENVELOPE

; SUPPOSEDLY HAS SOMETHING TO DO WITH REED STIFFNESS?
kemboff   =         p8

; BREATH PRESSURE
avibr     oscil     .1*kenvibr, 5, 3
apressm   =         kenv1 + avibr

; REFLECTION FILTER FROM THE BELL IS LOWPASS
arefilt   tone      areedbell, ifco

; THE DELAY FROM BELL TO REED
abellreed delay     arefilt, ibore

; BACK PRESSURE AND REED TABLE LOOK UP
asum2     =         - apressm -.95*arefilt - kemboff
areedtab  tablei    asum2/4+.34, p9, 1, .5
amult1    =         asum2 * areedtab

; FORWARD PRESSURE
asum1     =         apressm + amult1

areedbell delay     asum1, ibore

aofilt    atone     areedbell, ifco

          outall    aofilt*p4

          endin

          instr     8                            ; DRUM STICK 1

gadrum    init      0

; FREQUENCY
ifqc      =         cpspch(p5)

; INITIALIZE THE DELAY LINE WITH NOISE
ashape    linseg    0, 1/ifqc/8, -1/2, 1/ifqc/4, 1/2, 1/ifqc/8, 0, p3-1/ifqc, 0
gadrum    tone      ashape, p6

          endin

          instr     9                            ; A SQUARE DRUM

irt2      init      sqrt(2)
itube     init      p7
ifdbck1   init      p8
ifdbck2   init      p9
anodea    init      0
anodeb    init      0
anodec    init      0
anoded    init      0
afiltr    init      0
ablocka2  init      0
ablocka3  init      0
ablockb2  init      0
ablockb3  init      0
ablockc2  init      0
ablockc3  init      0
ablockd2  init      0
ablockd3  init      0

; FREQUENCY
ifqc      =         cpspch(p5)
ipfilt    =         p6

; AMPLITUDE ENVELOPE
kampenv   linseg    0, .01, p4, p3-.02, p4, .01, 0

; DELAY LINES
alineab   delay     anodea+gadrum+afiltr, 1/ifqc
alineba   delay     anodeb+gadrum+afiltr, 1/ifqc
alinebc   delay     anodeb+gadrum+afiltr, 1/ifqc
alinecb   delay     anodec+gadrum+afiltr, 1/ifqc
alinecd   delay     anodec+gadrum+afiltr, 1/ifqc
alinedc   delay     anoded+gadrum+afiltr, 1/ifqc
alinead   delay     anodea+gadrum+afiltr, 1/ifqc
alineda   delay     anoded+gadrum+afiltr, 1/ifqc
alineac   delay     anodea+gadrum+afiltr, 1/ifqc*irt2
alineca   delay     anodec+gadrum+afiltr, 1/ifqc*irt2
alinebd   delay     anodeb+gadrum+afiltr, 1/ifqc*irt2
alinedb   delay     anoded+gadrum+afiltr, 1/ifqc*irt2

; FILTER THE DELAYED SIGNAL AND FEEDBACK INTO THE DELAY
; IMPLEMENTS DC BLOCKING.
ablocka1  =         -(alineba + alineca + alineda)/ifdbck1
ablocka2  =         ablocka1 - ablocka3 + .99*ablocka2
ablocka3  =         ablocka1
anodea    =         ablocka2

; NODE B
ablockb1  =         -(alineba + alineca + alineda)/ifdbck1
ablockb2  =         ablockb1 - ablockb3 + .99*ablockb2
ablockb3  =         ablockb1
anodeb    =         ablockb2

; NODE C
ablockc1  =         -(alineba + alineca + alineda)/ifdbck1
ablockc2  =         ablockc1 - ablockc3 + .99*ablockc2
ablockc3  =         ablockc1
anodec    =         ablockc2

; NODE D
ablockd1  =         -(alineba + alineca + alineda)/ifdbck1
ablockd2  =         ablockd1 - ablockd3 + .99*ablockd2
ablockd3  =         ablockd1
anoded    =         ablockd2

; BODY RESONANCE
atube     delay     anodea, itube/ifqc
afiltr    tone      atube, 1000
afiltr    =         afiltr/ifdbck2

; SCALE AND OUTPUT
          outall    anodea*kampenv*.0305

          endin

          instr     10                           ; DRUM STICK 2

gadrum2   init      0

; FREQUENCY
ifqc      =         cpspch(p5)

; INITIALIZE THE DELAY LINE WITH NOISE
ashape    linseg    0, 1/ifqc/8, -1/2, 1/ifqc/4, 1/2, 1/ifqc/8, 0, p3-1/ifqc, 0
gadrum2   tone      ashape, p6

          endin

          instr     11                           ; A SQUARE DRUM

irt2      init      sqrt(2)
itube     init      p7
ifdbck1   init      p8
ifdbck2   init      p9
anodea    init      0
anodeb    init      0
anodec    init      0
anoded    init      0
afiltr    init      0
ablocka2  init      0
ablocka3  init      0
ablockb2  init      0
ablockb3  init      0
ablockc2  init      0
ablockc3  init      0
ablockd2  init      0
ablockd3  init      0

; FREQUENCY
ifqc      =         cpspch(p5)
ipfilt    =         p6

; AMPLITUDE ENVELOPE
kampenv   linseg    0, .01, p4, p3-.02, p4, .01, 0

; DELAY LINES
alineab   delay     anodea+gadrum2+afiltr, 1/ifqc
alineba   delay     anodeb+gadrum2+afiltr, 1/ifqc
alinebc   delay     anodeb+gadrum2+afiltr, 1/ifqc
alinecb   delay     anodec+gadrum2+afiltr, 1/ifqc
alinecd   delay     anodec+gadrum2+afiltr, 1/ifqc
alinedc   delay     anoded+gadrum2+afiltr, 1/ifqc
alinead   delay     anodea+gadrum2+afiltr, 1/ifqc
alineda   delay     anoded+gadrum2+afiltr, 1/ifqc
alineac   delay     anodea+gadrum2+afiltr, 1/ifqc*irt2
alineca   delay     anodec+gadrum2+afiltr, 1/ifqc*irt2
alinebd   delay     anodeb+gadrum2+afiltr, 1/ifqc*irt2
alinedb   delay     anoded+gadrum2+afiltr, 1/ifqc*irt2

; FILTER THE DELAYED SIGNAL AND FEEDBACK INTO THE DELAY.
; IMPLEMENTS DC BLOCKING.
ablocka1  =         -(alineba + alineca + alineda)/ifdbck1
ablocka2  =         ablocka1 - ablocka3 + .99*ablocka2
ablocka3  =         ablocka1
anodea    =         ablocka2

; NODE B
ablockb1  =         -(alineba + alineca + alineda)/ifdbck1
ablockb2  =         ablockb1 - ablockb3 + .99*ablockb2
ablockb3  =         ablockb1
anodeb    =         ablockb2

; NODE C
ablockc1  =         -(alineba + alineca + alineda)/ifdbck1
ablockc2  =         ablockc1 - ablockc3 + .99*ablockc2
ablockc3  =         ablockc1
anodec    =         ablockc2

; NODE D
ablockd1  =         -(alineba + alineca + alineda)/ifdbck1
ablockd2  =         ablockd1 - ablockd3 + .99*ablockd2
ablockd3  =         ablockd1
anoded    =         ablockd2

; BODY RESONANCE
atube     delay     anodea, itube/ifqc
afiltr    tone      atube, 1500
afiltr    =         afiltr/ifdbck2

; SCALE AND OUTPUT
          outall    anodea*kampenv*.0305

          endin
</CsInstruments>
<CsScore>
; TABLE FOR REED PHYSICAL MODEL
f 1 0 256 7 1 80 1 156 -1 40 -1

; SINE
f 3 0 1024 10 1

t 0 600

; PLUCKED BASS
;   START DUR AMP   PITCH PLUCKDUR
i 2 128   4   .0427 6.00  .25
i 2 +     2   .0366 6.01  .25
i 2 .     4   .0305 6.05  .5
i 2 .     2   .0153 6.04  1
i 2 .     4   .0305 6.03  .5
i 2 .     16  .0305 6.00  .5

; CLARINET
;    start  dur    amp      pitch   press  filter     embouchure  reed table
; (20000) (8.00-9.00) (0-2) (500-1200) (0-1)
i 4 32 16 .183 8.00 1.5 1000 .2 1
i 4 +  4  .    8.01 1.8 1000 .2 1
i 4 .  2  .    8.03 1.6 1000 .2 1
i 4 .  2  .    8.04 1.7 1000 .2 1
i 4 .  2  .    8.05 1.7 1000 .2 1
i 4 .  2  .    9.03 1.7 1000 .2 1
i 4 .  4  .    8.00 1.7 1000 .2 1
i 4 +  16 .    9.00 1.8 1000 .2 1

; SLIDE FLUTE
;   START DUR AMPLITUDE PITCH PRESSURE BREATH FEEDBK1 FEEDBK2
i 3 80    16  .183      8.00  .9       .036   .4      .4
i 3 +     4   .         8.01  .95      .      .       .
i 3 .     4   .         8.03  .97      .      .       .
i 3 .     4   .         8.04  .98      .      .       .
i 3 .     4   .         8.05  .99      .      .       .
i 3 .     16  .         9.00  1.0      .      .       .

; DRUM 1
;   START DUR AMP PITCH PREFILTER TUBELENGTH FEEDBACK1 FEEDBACK2
i 9 0     128 160 5.11  100       4          4.4       4.3

; DRUMSTICK
;   START DUR AMP  PITCH PREFILTER
i 8 0     4   200  7.05  100
i 8 +     2   500  7.00  120
i 8 .     6   1000 7.05  160
i 8 .     2   1000 7.00  120
i 8 .     2   500  6.09  100
i 8 .     4   200  7.05  100
i 8 .     2   500  7.00  120
i 8 .     6   1000 7.05  160
i 8 .     2   1000 7.00  120
i 8 .     2   500  6.09  100
i 8 .     4   200  7.05  100
i 8 .     2   500  7.00  120
i 8 .     6   1000 7.05  160
i 8 .     2   1000 7.00  120
i 8 .     2   500  6.09  100
i 8 .     4   200  7.05  100
i 8 .     2   500  7.00  120
i 8 .     6   1000 7.05  160
i 8 .     2   1000 7.00  120
i 8 .     2   500  6.09  100
i 8 .     4   200  7.05  100
i 8 .     2   500  7.00  120
i 8 .     6   1000 7.05  160
i 8 .     2   1000 7.00  120
i 8 .     2   500  6.09  100
i 8 .     4   200  7.05  100
i 8 .     2   500  7.00  120
i 8 .     6   1000 7.05  160
i 8 .     2   1000 7.00  120
i 8 .     2   500  6.09  100
i 8 .     4   200  7.05  100
i 8 .     2   500  7.00  120
i 8 .     6   1000 7.05  160
i 8 .     2   1000 7.00  120
i 8 .     2   500  6.09  100
i 8 .     4   200  7.05  100
i 8 .     2   500  7.00  120
i 8 .     6   1000 7.05  160
i 8 .     2   1000 7.00  120
i 8 .     2   500  6.09  100

; DRUM 2
;    START DUR AMP PITCH PREFILTER TUBELENGTH FEEDBACK1 FEEDBACK2
i 11 0     128 100 5.05  100       4          4.2       5

; DRUMSTICK
;    START DUR AMP PITCH PREFILTER
i 10 2     8   400 5.09  300
i 10 +     6   500 5.02  200
i 10 .     8   400 5.09  300
i 10 .     6   500 5.02  200
i 10 34    8   400 5.09  300
i 10 +     6   500 5.02  200
i 10 .     8   400 5.09  300
i 10 .     6   500 5.02  200
i 10 66    8   400 5.09  300
i 10 +     8   500 5.02  200
i 10 .     8   400 5.09  300
i 10 .     8   500 5.02  200
i 10 96    8   400 5.09  300
i 10 +     8   500 5.02  200
i 10 .     8   400 5.09  300
i 10 .     8   500 5.02  200
</CsScore>
</CsoundSynthesizer>
