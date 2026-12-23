<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2604.csd: A Convolution Reverb
; R. Erik Spjut. From The Csound Book, chapter 26. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2604              ; MIX REVERB, DELAY & DARKEN
iscale    =         p4
irespond  =         p6
idelay    =         .02               ; REVERB STARTS 20 MS AFTER SOUND
irat      =         .3                ; RATIO OF REVERB TO DIRECT SOUND
aa        soundin   p5
ad        delay     aa, 1024/sr       ; FTCONV ANSWERS 1024 SAMPLES LATER
ab        ftconv    aa, irespond, 1024
ab        delay     ab, idelay
ab        tone      ab, 1000          ; DARKEN (LPF) THE REVERB
          outall    (ad+ab*iscale*irat)*.7
          endin
</CsInstruments>
<CsScore>
f1   0  0     -1 "gaussReverb.aif" 0 0 0 ; a reverb of Gaussian noise

; ins   strt  dur  scale  signal     response
i 2604  0     6    .1     "fox.aif"  1
</CsScore>
</CsoundSynthesizer>
