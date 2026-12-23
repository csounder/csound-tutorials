<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3802.csd: A Piano That Can Glissando
; James Mobberley. From The Csound Book, CD-ROM chapter 38. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; SAMPENV: SAMPLES IN A TABLE, WITH PITCH, VOLUME, ENVELOPE AND PAN
i1        =         p3                ; KEEP THE DURATION OF THE ORIGINAL SOUND FILE
i2        =         1/p3
i3        =         exp(log(2)*p4/p6) ; STARTING PITCH, AS A MULTIPLIER
i4        =         exp(log(2)*p5/p6) ; ENDING PITCH, AS A MULTIPLIER
; WITHOUT A GLISSANDO, THE LOG BELOW WOULD BE A DIVISION BY ZERO
if        p4 == p5  goto nondiv
          goto      rest
nondiv:
i5        =         (p4+p5)/2
i6        =         1/(exp(log(2)*i5/p6))
          goto      dur
rest:
i6        =         log(i4/i3)/(i4-i3)
dur:
; THE DURATION OF THE RESULT
p3        =         i1*i6
iamp      =         p7*.12            ; .12 IS THE BASIC VOLUME (IT WAS 3000)
kenv1     linseg    0, .01, iamp, p3-.02, iamp, .01, 0 ; NO CLICK
kenv2     linseg    0, .01, iamp, (p3*.75)-.01, iamp, p3*.25, 0 ; TAPER
kenv3     linseg    0, p3*.5, iamp, p3*.5, 0 ; HAIRPIN
kenv4     linseg    0, p3-.01, iamp, .01, 0 ; CRESC
kenv5     linseg    0, .01, iamp, p3-.01, 0 ; DIM
kenv6     linseg    0, p3*.95, iamp, p3*.05, 0 ; CRESC TAPER
kenv7     linseg    0, p3*.05, iamp, p3*.95, 0 ; RAMP DIM
; A LINE FROM 0 TO 1, BENT BY THE GLISSANDO
a1        expseg    i2*i3, p3, i2*i4
a1        phasor    a1
if        p12 == -1 goto revrse
          goto      read
revrse:
a1        =         1-a1              ; FROM THE LAST SAMPLE TO THE FIRST
read:
a2        tablei    a1*(sr*i1), p11
if        p8 == 1 goto noclick
if        p8 == 2 goto taper
if        p8 == 3 goto hairpin
if        p8 == 4 goto cresc
if        p8 == 5 goto dim
if        p8 == 6 goto cresctaper
if        p8 == 7 goto rampdim
noclick:
a2        =         a2*kenv1
          goto      place
taper:
a2        =         a2*kenv2
          goto      place
hairpin:
a2        =         a2*kenv3
          goto      place
cresc:
a2        =         a2*kenv4
          goto      place
dim:
a2        =         a2*kenv5
          goto      place
cresctaper:
a2        =         a2*kenv6
          goto      place
rampdim:
a2        =         a2*kenv7
place:
kpan      linseg    p9, p3, p10
          outch     1, a2*(1-kpan), 2, a2*kpan
          endin
</CsInstruments>
<CsScore>
f4   0  262144 1 "grand.flac" 0 0 0 ; PIANO, A3 (3.17 SECONDS)

; ORIGINAL PITCH
; ins  strt  dur   glsbeg  glsend  incr  vol  env  panbeg  panend  table  rev
i 1    0     3.17  0       0       12    8    2    .5      .5      4      0

; FROM ONE OCTAVE BELOW TO ONE OCTAVE ABOVE
; ins  strt  dur   glsbeg  glsend  incr  vol  env  panbeg  panend  table  rev
i 1    3.5   3.17  -12     12      12    8    1    .5      .5      4      0

; FROM A SEMITONE ABOVE TO A SEMITONE BELOW
; ins  strt  dur   glsbeg  glsend  incr  vol  env  panbeg  panend  table  rev
i 1    8.5   3.17  1       -1      12    8    2    .5      .5      4      0

; 31 STEPS IN THE OCTAVE: FROM 5 TO 9 STEPS ABOVE
; ins  strt  dur   glsbeg  glsend  incr  vol  env  panbeg  panend  table  rev
i 1    12    3.17  5       9       31    8    2    .5      .5      4      0

; ONE STEP IN THE OCTAVE: FROM 8 OCTAVES BELOW TO 8 ABOVE
; ins  strt  dur   glsbeg  glsend  incr  vol  env  panbeg  panend  table  rev
i 1    15.5  3.17  -8      8       1     8    1    .5      .5      4      0
</CsScore>
</CsoundSynthesizer>
