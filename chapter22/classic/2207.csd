<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2207.csd: A Pitch Shifter
; Russell Pinkston. From The Csound Book, chapter 22. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2207               ; PITCH SHIFTER
          setksmps  1                 ; THE TAPS COME VERY CLOSE TO THE INPUT
igain     =         p4                 ; OVERALL GAIN
idelay    =         p5                 ; N SECONDS DELAY
insemis   =         p6                 ; N SEMITONES TO SHIFT
ifract    =         insemis/12         ; FRACTION OF AN OCTAVE
ibasehz   =         cpsoct(8)          ; USE MIDDLE C AS BASIS
inewhz    =         cpsoct(8+ifract)   ; REL FREQ OF NEW PITCH
iratio    =         inewhz/ibasehz     ; RATIO NEW HZ TO OLD
irate     =         (iratio-1)/idelay  ; SUBTRACT 1/1 SPEED
kenv      linen     igain, .01, p3, .05 ; OVERALL ENV CONTROL
ainput    soundin   p7                 ; P7 IS THE SOUNDFILE
actl1     phasor    -irate             ; MOVING PHASE 1-0
agate1    tablei    actl1, 1, 1, 0, 1  ; WINDOW FUNC =TRIANGLE
actl2     phasor    -irate, .5         ; PHASE OFFSET OF .5
agate2    tablei    actl2, 1, 1, 0, 1  ; TRIANGLE WINDOW FUNC
afixed    delayr    idelay             ; ALLOC DELAY LINE
asig1     deltapi   actl1*idelay       ; 2 VARIABLE TAPS
asig2     deltapi   actl2*idelay       ; OFFSET 1/2 BUFFER LEN
          delayw    ainput
asig1     =         asig1*agate1       ; GATE TAP OUTPUTS
asig2     =         asig2*agate2       ; SEPARATELY
asum      =         asig1+asig2        ; AND SUM
          outall    asum*kenv          ; OVERALL ENVELOPE
          endin
</CsInstruments>
<CsScore>
f1   0  513   20 3 ; triangle window, to fade the taps

; ins   strt  dur  gain  maxdel  semis  file
i 2207  0     2    .45   .1      -12    "cello.aif"
i 2207  .     .    .     .       -5
i 2207  .     .    .     .       4
i 2207  .     .    .     .       12
</CsScore>
</CsoundSynthesizer>
