<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-wavedrum.csd: A Square Drum and Two Sticks
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; PHYSICAL MODELS 1
; CODED:        1/22/97 HANS MIKELSON

          instr     8   ; DRUM STICK 1

gadrum    init      0

; FREQUENCY
ifqc      =         cpspch(p5)

; AMP ENVELOPE
; kampenv  linseg  0,.01,1,p3-.01,1

; INITIALIZE THE DELAY LINE WITH NOISE
ashape    linseg    0, 1/ifqc/8, -p4/2, 1/ifqc/4, p4/2, 1/ifqc/8, 0, p3-1/ifqc, 0
gadrum    tone      ashape, p6

          endin

          instr     9   ; A SQUARE DRUM

itube     init      p7
ifdbck1   init      p8
ifdbck2   init      p9
iwidth    init      p10
ilength   init      p11
idiagnl   =         sqrt(iwidth*iwidth+ilength*ilength)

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
alineab   delay     anodea+gadrum+afiltr, ilength/ifqc
alineba   delay     anodeb+gadrum+afiltr, ilength/ifqc
alinebc   delay     anodeb+gadrum+afiltr, iwidth/ifqc
alinecb   delay     anodec+gadrum+afiltr, iwidth/ifqc
alinecd   delay     anodec+gadrum+afiltr, ilength/ifqc
alinedc   delay     anoded+gadrum+afiltr, ilength/ifqc
alinead   delay     anodea+gadrum+afiltr, iwidth/ifqc
alineda   delay     anoded+gadrum+afiltr, iwidth/ifqc
alineac   delay     anodea+gadrum+afiltr, idiagnl/ifqc
alineca   delay     anodec+gadrum+afiltr, idiagnl/ifqc
alinebd   delay     anodeb+gadrum+afiltr, idiagnl/ifqc
alinedb   delay     anoded+gadrum+afiltr, idiagnl/ifqc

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
afiltr    tone      atube, 1000
afiltr    =         afiltr/ifdbck2

; SCALE AND OUTPUT
          outall    anodea*kampenv*.0305

          endin

          instr     10  ; DRUM STICK 2

gadrum    init      0

; FREQUENCY
ifqc      =         cpspch(p5)

; AMP ENVELOPE
; kampenv linseg  0,.01,1,p3-.01,1

; INITIALIZE THE DELAY LINE WITH NOISE
kshape    linseg    0, 1/ifqc/8, -p4/2, 1/ifqc/4, p4/2, 1/ifqc/8, 0, p3-1/ifqc, 0
ashape    rand      kshape
gadrum    =         ashape

          endin
</CsInstruments>
<CsScore>
; SINE
f 3 0 1024 10 1

t 0 600

; DRUM 1
;   Start  Dur  Amp    Pitch PreFilter  TubeLength  Feedback1  Feedback2  Length  Width
; WOOD BLOCK
; I9  0     1  500     9.00   1000           4          3.0       4.8       1       .5
; I9  +     1  500     9.00   1000           4          3.0       4.8       1       .5
; BELL
; I9  .     4  500     8.05   1500           4          3.1       4.1       1       .2
; I9  .     4  400     8.00   1500           4          3.1       4.1       1       .2
; HEAVY GLASS
; I9  .     2  450     8.05   700            4          3.2       4.5       1       .5
; RESONANT TONE
; I9  .     .  500     8.05  1500            4          3.1       4.0       1       .8
; I9  .     .  .       8.05  1500            4          3.1       4.0       1       .8
; LATIN DRUM
; I9  .     .  .       8.00  1000            4          3.2       4.3       1       .7

; DRUMSTICK
;   Start  Dur  Amp  Pitch  PreFilter
; WOOD BLOCK
; i8  0      1   2      9.00      400
; i8  +      1   1.5    9.00      400
; Bell
; i8  .      4    .7    9.06      700
; i8  .      4    .7    9.00      700
; HEAVY GLASS
; i8  .      2   1.7   10.00      600
; RESONANT TONE
; i8  .      2   1.2    9.06      600
; i8  .      2   1.1    8.06      700
; LATIN DRUM
; i8  .      2   .5     7.06      850

; BELL
;   Start Dur Amp Pitch PreFilter TubeLength Feedback1 Feedback2 Length Width
i 9 0     4.1 50  8.00  5000      4          3.3       3.0       1      .2
i 9 +     4   .   .     5000      4          3.2       3.0       1      .2
i 9 .     .   .   .     5000      4          3.1       3.5       1      .21
i 9 .     .   .   .     5000      4          3.0       3.5       1      .21

; BELL
i 10 0.1 1 .7 7.00
i 10 +   . .  .
i 10 .   . .  .
i 10 .   . .  .
i 10 .   . .  .
i 10 .   . .  .
i 10 .   . .  .
i 10 .   . .  .
i 10 .   . .  .
i 10 .   . .  .
i 10 .   . .  .
i 10 .   . .  .
i 10 .   . .  .
i 10 .   . .  .
i 10 .   . .  .
i 10 .   . .  .
</CsScore>
</CsoundSynthesizer>
