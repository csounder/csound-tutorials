<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3804.csd: Hairpins without End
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
f2   0  131072 1 "pluck.flac" 0 0 0 ; PLUCKED C6 (2.49 SECONDS)
f4   0  262144 1 "grand.flac" 0 0 0 ; PIANO, A3 (3.17 SECONDS)

; FIVE VOICES. EVERY NOTE STARTS IN THE MIDDLE OF THE ONE BEFORE
; ins  strt   dur   glsbeg  glsend  incr  vol   env  panbeg  panend  table  rev
i 1    0      2.49  0       0       12    13    3    0.5     0.5     2      0
i 1    0      2.49  -5      -5      12    13    3    0.2     0.2     2      -1
i 1    0      2.49  -9      -9      12    13    3    0.8     0.8     2      0
i 1    0      3.17  -21     -21     12    19    3    0.35    0.35    4      -1
i 1    0      3.17  -24     -24     12    19    3    0.65    0.65    4      -1
i 1    1.277  2.49  0       0       12    13    3    0.5     0.5     2      0
i 1    1.705  2.49  -5      -5      12    13    3    0.2     0.2     2      0
i 1    2.112  2.49  -9      -9      12    13    3    0.8     0.8     2      -1
i 1    2.527  2.49  0       0       12    13    3    0.5     0.5     2      0
i 1    3.383  2.49  -5      -5      12    13    3    0.2     0.2     2      -1
i 1    3.8    2.49  0       0       12    13    3    0.5     0.5     2      0
i 1    4.271  2.49  -9      -9      12    13    3    0.8     0.8     2      0
i 1    5.058  2.49  0       0       12    13    3    0.5     0.5     2      -1
i 1    5.069  2.49  -5      -5      12    13    3    0.2     0.2     2      0
i 1    5.553  3.17  -21     -21     12    19    3    0.35    0.35    4      0
i 1    6.323  2.49  0       0       12    13    3    0.5     0.5     2      -1
i 1    6.439  2.49  -9      -9      12    13    3    0.8     0.8     2      0
i 1    6.493  3.17  -24     -24     12    19    3    0.65    0.65    4      0
i 1    6.756  2.49  -5      -5      12    13    3    0.2     0.2     2      0
i 1    7.622  2.49  0       0       12    13    3    0.5     0.5     2      -1
i 1    8.42   2.49  -5      -5      12    13    3    0.2     0.2     2      0
i 1    8.566  2.49  -9      -9      12    13    3    0.8     0.8     2      -1
i 1    8.939  2.49  0       0       12    13    3    0.5     0.5     2      0
i 1    10.12  2.49  -5      -5      12    13    3    0.2     0.2     2      0
i 1    10.2   2.49  0       0       12    13    3    0.5     0.5     2      0
i 1    10.75  2.49  -9      -9      12    13    3    0.8     0.8     2      0
i 1    10.98  3.17  -21     -21     12    19    3    0.35    0.35    4      0
i 1    11.48  2.49  0       0       12    13    3    0.5     0.5     2      -1
i 1    11.87  2.49  -5      -5      12    13    3    0.2     0.2     2      0
i 1    12.77  2.49  0       0       12    13    3    0.5     0.5     2      -1
i 1    12.84  2.49  -9      -9      12    13    3    0.8     0.8     2      -1
i 1    13.06  3.17  -24     -24     12    19    3    0.65    0.65    4      -1
i 1    13.53  2.49  -5      -5      12    13    3    0.2     0.2     2      0
i 1    14.04  2.49  0       0       12    13    3    0.5     0.5     2      0
i 1    15.02  2.49  -9      -9      12    13    3    0.8     0.8     2      0
i 1    15.25  2.49  -5      -5      12    13    3    0.2     0.2     2      0
i 1    15.34  2.49  0       0       12    13    3    0.5     0.5     2      0
i 1    16.55  3.17  -21     -21     12    19    3    0.35    0.35    4      -1
i 1    16.63  2.49  0       0       12    13    3    0.5     0.5     2      -1
i 1    16.96  2.49  -5      -5      12    13    3    0.2     0.2     2      -1
i 1    17.14  2.49  -9      -9      12    13    3    0.8     0.8     2      -1
i 1    17.91  2.49  0       0       12    13    3    0.5     0.5     2      -1
i 1    18.72  2.49  -5      -5      12    13    3    0.2     0.2     2      0
i 1    19.21  2.49  0       0       12    13    3    0.5     0.5     2      0
i 1    19.29  2.49  -9      -9      12    13    3    0.8     0.8     2      -1
i 1    19.5   3.17  -24     -24     12    19    3    0.65    0.65    4      -1
i 1    20.4   2.49  -5      -5      12    11.7  3    0.2     0.2     2      -1
i 1    20.46  2.49  0       0       12    11.6  3    0.5     0.5     2      0
i 1    21.42  2.49  -9      -9      12    9.48  3    0.8     0.8     2      -1
i 1    21.73  2.49  0       0       12    8.82  3    0.5     0.5     2      -1
i 1    22.02  3.17  -21     -21     12    12    3    0.35    0.35    4      0
i 1    22.11  2.49  -5      -5      12    8     3    0.2     0.2     2      0
i 1    23.01  2.49  0       0       12    6.05  3    0.5     0.5     2      -1
i 1    23.52  2.49  -9      -9      12    4.94  3    0.8     0.8     2      0
i 1    23.78  2.49  -5      -5      12    4.37  3    0.2     0.2     2      0
</CsScore>
</CsoundSynthesizer>
