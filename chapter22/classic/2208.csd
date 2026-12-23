<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2208.csd: A Harmonizer
; Russell Pinkston. From The Csound Book, chapter 22. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

          instr     2208               ; SOUNDIN INSTRUMENT
gasend    init      0                  ; INIT THE GLOBAL VAR
idry      =         p4                 ; AMT OF SIGNAL TO OUT
iwet      =         p5                 ; AMT OF SIGNAL TO EFFECT
ainput    soundin   p6
          outall    ainput*idry
gasend    =         gasend+ainput*iwet
          endin

          instr     2209               ; HARMONIZER WITH FEEDBACK
igain     =         p4                 ; OVERALL GAIN
idelay    =         p5                 ; N SECONDS DELAY
insemis   =         p6                 ; N SEMITONES TO SHIFT
ifeed     =         p7                 ; FEEDBACK FACTOR
ilfohz    =         p8                 ; LFO FREQ
ifract    =         insemis/12         ; FRACTION OF AN OCT
ibasehz   =         cpsoct(8)          ; MIDDLE C AS BASIS
inewhz    =         cpsoct(8+ifract)   ; DESIRED REL PITCH
iratio    =         inewhz/ibasehz     ; RATIO NEW HZ TO OLD
irate     =         (iratio-1)/idelay  ; SUBTRACT 1/1 SPEED
krate     init      irate              ; COPY TO KVAR
          if (ilfohz==0) goto nolfo
krate     oscili    irate, ilfohz, 2   ; LFO SINE FN
nolfo:
kenv      linen     igain, .01, p3, .05 ; OVERALL ENV CONTROL
actl1     phasor    -krate             ; MOVING PHASE 1-0
agate1    tablei    actl1, 1, 1, 0, 1  ; TRIANGLE WINDOW FUNC
actl2     phasor    -krate, .5         ; PHASE OFFSET OF .5
agate2    tablei    actl2, 1, 1, 0, 1  ; TRIANGLE WINDOW FUNC
ajunk     delayr    idelay             ; ALLOC DELAY LINE
asig1     deltapi   actl1*idelay       ; 2 VARIABLE TAPS
asig2     deltapi   actl2*idelay       ; OFFSET 1/2 BUFF LEN
asig1     =         asig1*agate1       ; GATE TAP OUTPUTS
asig2     =         asig2*agate2       ; SEPARATELY
asum      =         asig1+asig2        ; AND SUM
ainput    =         gasend+asum*ifeed
          delayw    ainput
          outall    asum*kenv          ; OVERALL ENVELOPE
gasend    =         0                  ; ZERO GLOBAL VARIABLE
          endin
</CsInstruments>
<CsScore>
f1   0  513   20 3 ; triangle window, to fade the taps
f2   0  513   10 1 ; sine

; ins   strt  dur  dry  wet  file
i 2208  0     2    0    1    "cello.aif"
; ins   strt  dur  gain  delay  semis  ifeed  lfohz
i 2209  0     4    .36   .33    5      .9     0
; ins   strt  dur  dry  wet  file
i 2208  4     2    0    1    "timpani.aif"
; ins   strt  dur  gain  delay  semis  ifeed  lfohz
i 2209  4     4    .32   .0123  -.1    .99    0
; ins   strt  dur  dry  wet  file
i 2208  8     4    .4   .8   "bass.aif"
; ins   strt  dur  gain  delay  semis  ifeed  lfohz
i 2209  8     4.5  .6    .05    -.2    .7     .5
</CsScore>
</CsoundSynthesizer>
