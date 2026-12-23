<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1606.csd: Three Encodings of a Sound
; Pedro A. G. Batista. From The Csound Book, CD-ROM chapter 16. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

          instr     1                 ; ENCODES A SOUND, ADDS THE ERROR OF THE NET, AND DECODES IT
icode     =         p4                ; ENCODING 1, 2 OR 3
ierng     =         .99/p5/2          ; ERROR FOR THIS NUMBER OF STEPS
a1        diskin2   "drum.wav", 1
a2        diskin2   "hat.wav", 1
k1        downsamp  a1*32768
k2        downsamp  a2*32768
kerr      rand      ierng
          if        icode==2 kgoto two
          if        icode==3 kgoto three
; 1: LINEAR
kval      =         (k1+32768)/65536
kval      =         kval+kerr
kout      =         kval*65536-32768
          kgoto     done
; 2: IN DECIBELS
two:
kval      =         dbamp(k1+32768)/96
kval      =         kval+kerr
kout      =         ampdb(kval*96)-32768
          kgoto     done
; 3: THE RANGE BETWEEN THE SMALLEST AND THE LARGEST PATTERN
three:
kmax      =         (k1>k2 ? k1 : k2)
kmin      =         (k1>k2 ? k2 : k1)
          if        kmax!=kmin kgoto next3
kmin      =         -32768
kmax      =         32768
next3:
kval      =         (k1-kmin)/(kmax-kmin)
kval      =         kval+kerr
kout      =         kval*(kmax-kmin)+kmin
done:
aout      =         a(kout)
          outall    aout/32768*p6
          endin
</CsInstruments>
<CsScore>
; LINEAR, WITH ALMOST NO ERROR
; ins  strt  dur  code  steps  amp
i 1    0     1.5  1     1000   .7

; LINEAR, TEN STEPS
; ins  strt  dur  code  steps  amp
i 1    2     1.5  1     10     .5

; IN DECIBELS, TEN STEPS. IT IS SO NOISY THAT THE LEVEL IS LOWER
; ins  strt  dur  code  steps  amp
i 1    4     1.5  2     10     .1

; WITH THE RANGE OF THE PATTERNS, TEN STEPS
; ins  strt  dur  code  steps  amp
i 1    6     1.5  3     10     .7
</CsScore>
</CsoundSynthesizer>
