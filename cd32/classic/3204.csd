<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3204.csd: A Glissando of Exact Length
; Robert L. Cooper. From The Csound Book, CD-ROM chapter 32. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
i1        =         p3                ; SECONDS OF THE SAMPLE TO READ
i2        =         1/p3
i3        =         exp(log(2)*p4/p6) ; THE FIRST TRANSPOSITION
i4        =         exp(log(2)*p5/p6) ; THE LAST
if        p4 == p5  goto nondiv
          goto      rest
nondiv:
i5        =         (p4+p5)/2
i6        =         1/(exp(log(2)*i5/p6))
          goto      dur
rest:
i6        =         log(i4/i3)/(i4-i3)
dur:
; THE NEW DURATION, SO THAT WE READ ALL OF IT ONCE
p3        =         i1*i6
a1        expseg    i2*i3, p3, i2*i4
a1        phasor    a1
if        p8 == -1  goto reverse
          goto      table
reverse:
a1        =         1-a1
table:
a2        table     a1*(sr*i1), 1
a3        =         a2*p7
          outall    a3
          endin
</CsInstruments>
<CsScore>
f1   0  262144 1 "cym.flac" 0 0 1 ; ONE OF THE TWO CYMBALS

; ins  strt  dur  from  to   steps  amp  dir
i 1    0     5    -12   12   9      .5   0

; FROM 12 STEPS BELOW TO 9 ABOVE, 12 STEPS TO THE OCTAVE
; ins  strt  dur  from  to   steps  amp  dir
i 1    7     5    -12   9    12     .5   0

; DOWN, AND THE CYMBAL IS REVERSED
; ins  strt  dur  from  to   steps  amp  dir
i 1    14    5    9     -24  12     .5   -1
</CsScore>
</CsoundSynthesizer>
