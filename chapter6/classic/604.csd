<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 604.csd: A Brighter Wave for a Louder Note
; Stephen David Beck. From The Csound Book, chapter 6. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     604                      ; AMPLITUDE CONTROLLED TIMBRE MAPPING
index     =         p4                       ; LOOKUP INDEX FOR F-TABLE
ift       table     index, 99                ; ift HOLDS F-TABLE 99 FOR AMP
kenv      linen     ampdbfs(p4-96), p3*.1, p3, p3*.1
asig      oscil     kenv, cpspch(p5), ift    ; OSCIL USES INDEXED VALUE...
          outall    asig                     ; ... TO SELECT F-TABLE 1-10
          endin
</CsInstruments>
<CsScore>
f1   0  512   10 1 .5 .25                                           ; 3 partials
f2   0  512   10 1 .5 .25 .125                                      ; 4 partials
f3   0  512   10 1 .6 .3 .15 .075                                   ; 5 partials
f4   0  512   10 1 .7 .35 .165 .0825 .04125                         ; 6 partials
f5   0  512   10 1 .8 .5 .3 .2 .1 .05                               ; 7 partials
f6   0  512   10 1 .8 .6 .4 .3 .2 .1 .05 .025                       ; 9 partials
f7   0  512   10 1 .8 .8 .6 .6 .4 .4 .2 .2 .1 .1                    ; 11 partials
f8   0  512   10 1 .9 1 .9 .7 .6 .5 .4 .3 .2 .1 .05                 ; 12 partials
f9   0  512   10 1 .9 1 .9 1 .9 .8 .7 .6 .7 .6 .5 .4                ; 13 partials
f10  0  512   10 1 1 1 .9 1 1 .8 1 .6 .7 .6 .5 .4 .3                ; 14 partials
f99  0  128   -17 0 1 45 2 60 3 70 4 75 5 80 6 83 7 86 8 89 9 91 10 ; which table to use at each level

; ins  strt  dur  dB  pch
i 604  0     1    50  8.00
i 604  +     .    55  .
i 604  +     .    65  .
i 604  +     .    72  .
i 604  +     .    77  .
i 604  +     .    81  .
i 604  +     .    84  .
i 604  +     .    88  .
i 604  +     .    90  .
i 604  +     .    89  .
</CsScore>
</CsoundSynthesizer>
