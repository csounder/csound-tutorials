<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1703.csd: Beeps that Slow Down
; Russell Pinkston. From The Csound Book, chapter 17. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1703
kphrase   linen     1, p3*.5, p3, p3*.5       ; GRADUAL RISE&FALL IN AMP OVER p3
kdur      line      .1, p3, 1                 ; kdur CHANGES FROM .1 TO 1 OVER p3
start:
          timout    0, i(kdur), sound         ; BRANCH TO CONTINUE FOR kdur SECS,
          reinit    start                     ; THEN REINIT ALL, BEGINNING WITH
sound:                                        ; ... THE TIMOUT
kgate     oscil1    0, p4, .1, 2              ; f2 HAS ENVSHAPE; DUR FIXED AT .1
asig      oscili    kgate, 1000, 1            ; MAKE a1 KHz BEEP TONE, USING f1
          outall    asig*kphrase              ; APPLY THE OVERALL PHRASE DYNAMIC
          endin                               ; REINITIALIZATION STOPS HERE
</CsInstruments>
<CsScore>
f1   0  8192  10 1                 ; sine
f2   0  512   7 0 41 1 266 1 205 0 ; linear envelope shape

; ins   strt  dur  amp
i 1703  0     4    0.3
</CsScore>
</CsoundSynthesizer>
