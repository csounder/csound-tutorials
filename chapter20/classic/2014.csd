<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2014.csd: A Voice Scrambler and Descrambler
; R. Erik Spjut. From The Csound Book, chapter 20. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gascram   init      0

          instr     2013              ; PHONE VOICE SCRAMBLER
acarr     oscil     1, 8000, 1        ; GENERATE CARRIER
amod      soundin   "Hamlet.aif"      ; THE FILE TO SCRAMBLE
a1        tone      amod, 10000       ; GENTLE PREFILTER
a2        ftconv    a1, 2, 128        ; SHARP PREFILTER
asig      =         a2*acarr          ; MODULATE
a3        tone      asig, 10000       ; GENTLE FILTER
ascram    ftconv    a3, 2, 128        ; SHARP FILTER
gascram   =         ascram*.27        ; SEND IT DOWN THE PHONE LINE
          endin

          instr     2014              ; PHONE VOICE DESCRAMBLER
acarr     oscil     1, 8000, 1        ; GENERATE CARRIER
asig      =         gascram*acarr     ; MODULATE
a3        tone      asig, 10000       ; GENTLE FILTER
adescr    ftconv    a3, 2, 128        ; SHARP FILTER
          outall    adescr*.72
          endin
</CsInstruments>
<CsScore>
f1   0  16384 10 1                           ; sine
f2   0  128   1 "sharp_8k_lowpass.aif" 0 0 0 ; impulse response of a sharp 8 kHz lowpass

; ins   strt  dur
i 2013  0     24
; ins   strt  dur
i 2014  0     24
</CsScore>
</CsoundSynthesizer>
