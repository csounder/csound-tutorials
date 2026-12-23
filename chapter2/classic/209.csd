<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 209.csd: A Twelve-Tone Row Player
; Jon Christopher Nelson. From The Csound Book, chapter 2. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     209                      ; 12-TONE ROW PLAYER
idur      =         p3
iamp      =         p4
irow      =         12/idur                  ; 12 NOTES PER NOTE DURATION
irowrep   =         p5*irow                  ; NUMBER OF TIMES TO REPEAT THE ROW
iseed     =         p6                       ; SEED 0-1, SAME SEED = SAME RANDOM SEQ
kenv      oscil     iamp, irowrep, 10        ; F 10 = ENVELOPE FUNCTION
kcnt1     phasor    1/idur                   ; COUNTS 0-1 OVER NOTE DURATION
kcnt2     =         kcnt1*12                 ; COUNTS 0-12 OVER NOTE DURATION
kpc       table     kcnt2, 38                ; F 38 = ROW
krn       randh     6, irowrep, iseed        ; DETERMINES RANDOM VALUE
koct      =         (abs(int(krn)))+5        ; CONVERTS TO RANDOM OCTAVE
kpch      =         koct+(kpc*.01)           ; FORMATS PC + RANDOM OCT TO PCH
kcps      =         cpspch(kpch)             ; CONVERTS PCH TO CPS
asig      oscil     kenv, kcps, 4            ; F 4 = SQUARE WAVE
          outall    asig
          endin
</CsInstruments>
<CsScore>
f4   0  513   10 1 0 .333 0 .2 0 .143 0 .111 0 .0909 0 .077 0 .0666 ; square wave
f10  0  1024  -19 1 .5 270 .5                                       ; envelope
f38  0  16    -2 2 1 9 10 5 3 4 0 8 7 6 11                          ; the twelve-tone row

; one strike for each note of the row
; ins  strt  dur  amp   rep  seed
i 209  0     4    0.6   1    .1
s
f0 1
s
; the same seed, so the same octaves
; ins  strt  dur  amp   rep  seed
i 209  0     4    0.6   1    .1
s
f0 1
s
; a new seed
; ins  strt  dur  amp   rep  seed
i 209  0     4    0.6   1    .2
s
f0 1
s
; two strikes for each note
; ins  strt  dur  amp   rep  seed
i 209  0     4    0.3   2    .3
s
f0 1
s
; ins  strt  dur  amp   rep  seed
i 209  0     4    0.3   2    .4
s
f0 1
s
; four strikes for each note
; ins  strt  dur  amp   rep  seed
i 209  0     4    0.75  4    .5
s
f0 1
s
; ins  strt  dur  amp   rep  seed
i 209  0     4    0.75  4    .6
</CsScore>
</CsoundSynthesizer>
