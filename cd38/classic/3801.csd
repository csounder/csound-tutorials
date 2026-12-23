<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3801.csd: piano1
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
f1   0  32768 1 "lowc.flac" 0 0 0  ; SHORT C1 (.64 SECONDS)
f2   0  131072 1 "pluck.flac" 0 0 0 ; PLUCKED C6 (2.49 SECONDS)
f3   0  16384 1 "tap.flac" 0 0 0   ; TAP (.21 SECONDS)

; A TAP, TWO OCTAVES LOWER
; ins  strt  dur   glsbeg  glsend  incr  vol  env  panbeg  panend  table  rev
i 1    0     .21   -24     -24     12    1    3    .5      .5      3      0

; REVERSED PLUCKS, CLOSER AND LOUDER, FARTHER FROM THE PITCH AND FROM THE CENTER
; ins  strt  dur   glsbeg  glsend  incr  vol  env  panbeg  panend  table  rev
i 1    0     2.49  0       .2      12    .9   6    .5      1       2      -1
i 1    .5    2.49  0       -.2     12    1.2  6    .5      .01     2      -1
i 1    .9    2.49  0       .3      12    1.6  6    .5      1       2      -1
i 1    1.2   2.49  0       -.3     12    2.2  6    .5      .01     2      -1
i 1    1.4   2.49  0       .5      12    3    6    .5      1       2      -1
i 1    1.5   2.49  0       -.5     12    4    6    .5      .01     2      -1

; A STACCATO C, NEARLY FIVE OCTAVES HIGHER, .02 SECONDS LONG
; ins  strt  dur   glsbeg  glsend  incr  vol  env  panbeg  panend  table  rev
i 1    4     .64   59.5    59.5    12    6    2    .01     .01     1      0
</CsScore>
</CsoundSynthesizer>
