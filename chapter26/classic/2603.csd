<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2603.csd: Echoes and Reverbs
; R. Erik Spjut. From The Csound Book, chapter 26. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2603              ; ECHO & REVERB DEMOS
iscale    =         p4
irespond  =         p6
aa        soundin   p5                ; SIGNAL A
ab        ftconv    aa, irespond, 1024 ; SIGNAL B IS IN A TABLE
          outall    ab*iscale
          endin
</CsInstruments>
<CsScore>
f1   0  0     -1 "oneEcho.aif" 0 0 0       ; the sound and one echo
f2   0  0     -1 "twoEchos.aif" 0 0 0      ; the sound and two echoes
f3   0  0     -1 "fiveEchos.aif" 0 0 0     ; the sound and five echoes
f4   0  0     -1 "gaussReverb.aif" 0 0 0   ; a reverb of Gaussian noise
f5   0  0     -1 "uniformReverb.aif" 0 0 0 ; a reverb of uniform noise
f6   0  0     -1 "whiteNoise.aif" 0 0 0    ; noise that does not decay

; The sound and one echo
; ins   strt   dur   scale  signal       response
i 2603  0      2.2   .75    "hello.aif"  1

; The sound and two echoes
; ins   strt   dur   scale  signal       response
i 2603  2.7    2.2   .75    "hello.aif"  2

; The sound and five echoes
; ins   strt   dur   scale  signal       response
i 2603  5.4    2.2   .75    "hello.aif"  3

; A reverb of Gaussian noise
; ins   strt   dur   scale  signal       response
i 2603  8.1    3.69  .03    "hello.aif"  4
i 2603  12.29  5.83  .056   "fox.aif"    4

; A reverb of uniform noise
; ins   strt   dur   scale  signal       response
i 2603  18.62  3.69  .024   "hello.aif"  5
i 2603  22.81  5.83  .042   "fox.aif"    5

; Noise that does not decay
; ins   strt   dur   scale  signal       response
i 2603  29.14  3.69  .012   "hello.aif"  6
i 2603  33.33  5.83  .013   "fox.aif"    6
</CsScore>
</CsoundSynthesizer>
