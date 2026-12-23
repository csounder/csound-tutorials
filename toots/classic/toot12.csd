<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; toot12.csd - Tables and Labels
; from An Instrument Design TOOTorial by Dr. Richard Boulanger
; CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr 12
iseed     =         p8
iamp      =         ampdbfs(p4)
kdirect   =         p5
imeth     =         p6
ilforate  =         p7                       ; rate for lfo and random index
itab      =         2
itabsize  =         8

if (imeth == 1)     kgoto     direct
if (imeth == 2)     kgoto     lfo
if (imeth == 3)     kgoto     random

direct:   kpitch    table     kdirect, itab  ; index f2 via p5
                    kgoto     contin

lfo:      kindex    phasor    ilforate
          kpitch    table     kindex * itabsize, itab
                    kgoto     contin

random:   kindex    randh     int(7), ilforate, iseed
          kpitch    table     abs(kindex), itab

contin:   kamp      linseg    0, p3 * .1, iamp, p3 * .9, 0  ; amp envelope
          asig      oscil     kamp, cpspch(kpitch), 1       ; audio oscillator
                    outall    asig
          endin

</CsInstruments>
<CsScore>
f1   0    4096 10   1                                       ; Sine
f2   0    8    -2   8.00 8.02 8.04 8.05 8.07 8.09 8.11 9.00 ; cpspch C major scale

; method 1 - direct index of table values
;  ins   start dur dB   index     method    rate      seed
  i12     0    0.5  -4   7         1         0         0
  i12     0.5  0.5  -4   6         1         0         0
  i12     1    0.5  -4   5         1         0         0
  i12     1.5  0.5  -4   4         1         0         0
  i12     2    0.5  -4   3         1         0         0
  i12     2.5  0.5  -4   2         1         0         0
  i12     3    0.5  -4   1         1         0         0
  i12     3.5  0.5  -4   0         1         0         0
  i12     4    0.5  -4   0         1         0         0
  i12     4.5  0.5  -4   2         1         0         0
  i12     5    0.5  -4   4         1         0         0
  i12     5.5  2.5  -4   7         1         0         0
  f0      10
s
; method 2 - lfo index of table values
;  ins   start dur dB   index     method    rate      seed
  i12     0    2    -4   0         2         1         0
  i12     3    2    -4   0         2         2         0
  i12     6    2    -4   0         2         4         0
  i12     9    2    -4   0         2         8         0
  i12     12   2    -4   0         2         16        0
  f0      16
s
; method 3 - random index of table values
;  ins   start dur dB   index     method    rate      seed
  i12     0    2    -4   0         3         2         0.1
  i12     3    2    -4   0         3         3         0.2
  i12     6    2    -4   0         3         4         0.3
  i12     9    2    -4   0         3         7         0.4
  i12     12   2    -4   0         3         11        0.5
  i12     15   2    -4   0         3         18        0.6
  i12     18   2    -4   0         3         29        0.7
  i12     21   2    -4   0         3         47        0.8
  i12     24   2    -4   0         3         76        0.9
  i12     27   2    -4   0         3         123       0.9
  i12     30   5    -4   0         3         199       0.1

</CsScore>
</CsoundSynthesizer>
