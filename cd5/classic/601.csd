<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 601.csd: Seven Bits, Fourteen Bits
; Gabriel Maldonado. From The Csound Book, CD-ROM chapter 5. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    mymidic7, k, kiio ; THE SAME STEPS AS SOURCES 3 AND 4
kctl, imin, imax, ifn xin             ; kctl IS THE CONTROLLER, FROM 0 TO 127
kval      =         int(kctl)/127     ; NORMALIZED, FROM 0 TO 1
          if        ifn > 0 then
kval      table     kval, ifn, 1      ; NO INTERPOLATION
          endif
          xout      kval*(imax-imin)+imin ; SCALES THE OUTPUT
          endop

          opcode    mymidic14, k, kkiio ; THE SAME STEPS AS SOURCES 7 AND 8
kmsb, klsb, imin, imax, ifn xin
kval      =         (int(kmsb)*128+int(klsb))/16383 ; JOINS TWO CONTROLLERS
          if        ifn > 0 then
kval      tablei    kval, ifn, 1      ; LINEAR INTERPOLATION
          endif
          xout      kval*(imax-imin)+imin
          endop

          instr     601
kslider   linseg    0, p3*.45, 1, p3*.1, 1, p3*.45, 0 ; THE HAND THAT MOVES THE SLIDER
kraw      =         kslider*16383
kmsb      =         int(kraw/128)     ; MOST SIGNIFICANT SEVEN BITS
klsb      =         kraw-kmsb*128     ; LEAST SIGNIFICANT SEVEN BITS
          if        p4 == 7 then
koct      mymidic7  kmsb, 7, 11, p5
          else
koct      mymidic14 kmsb, klsb, 7, 11, p5
          endif
kenv      linseg    0, .05, .3, p3-.1, .3, .05, 0
a1        oscili    kenv, cpsoct(koct), 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1                      ; sine wave
f2   0  17    -7 0 4 .5 4 .25 4 1 4 .75 ; a rough curve of 16 points

; THE SAME SLIDER, WITH 7 AND THEN WITH 14 BITS
; ins  strt  dur  bits  table
i 601  0     8    7     0
i 601  8.5   8    14    0

; THROUGH A SMALL TABLE, WITHOUT AND WITH INTERPOLATION
; ins  strt  dur  bits  table
i 601  17    4    7     2
i 601  21.5  4    14    2
</CsScore>
</CsoundSynthesizer>
