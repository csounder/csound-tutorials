<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1701.csd: Four Beeps a Second
; Russell Pinkston. From The Csound Book, chapter 17. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1701
start:
          timout    0, .25, sound             ; BRANCH TO CONTINUE FOR .25secs, THEN...
          reinit    start                     ; REINIT ALL, BEGINNING WITH THE TIMOUT
sound:
kgate     linen     p4, .02, .25, .1          ; MAKE A .25-SECOND LINEAR ENVELOPE
asig      oscili    kgate, 1000, 1            ; MAKE A 1 kHz BEEP TONE, USING f1
          outall    asig
          endin                               ; REINIT WILL END HERE, IF NO RIRETURN
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine

; ins   strt  dur  amp
i 1701  0     4    0.6
</CsScore>
</CsoundSynthesizer>
