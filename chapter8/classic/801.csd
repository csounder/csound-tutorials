<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 801.csd: A French Horn
; Andrew Horner and Lydia Ayers. From The Csound Book, chapter 8. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giseed    =         .5
garev     init      0

          instr     801                      ; WAVETABLE FRENCH HORN
iamp      =         p4                       ; OVERALL AMP SCALING FACTOR
ifreq     =         p5                       ; PITCH IN HERTZ
ivibd     =         p6*ifreq/100.0           ; VIB DEPTH RELATIVE TO FUND.
iatt      =         p7                       ; ATTACK TIME
idec      =         p8                       ; DECAY TIME
isus      =         p3-iatt-idec-.005        ; SUSTAIN TIME
ifcut     tablei    p9, 2                    ; LP FILTER CUTOFF FREQUENCY
kvibd     linseg    .1, .8*p3, 1, .2*p3, .7  ; VIBRATO
kvibd     =         kvibd*ivibd              ; VIBRATO DEPTH
ivibr1    =         2.5+giseed
giseed    =         frac(giseed*105.947)
ivibr2    =         4.5+giseed
giseed    =         frac(giseed*105.947)
kvrate    linseg    ivibr1, p3, ivibr2       ; TIME-VARYING VIBRATO RATE
kvib      oscil     kvibd, kvrate, 1
kfreq     =         ifreq+kvib
amp1      linseg    0, .001, 0, .5*iatt, .5, .5*iatt, .9, .5*isus, 1, .5*isus, .9, .5*idec, .3, .5*idec, 0, 1, 0
amp2      =         amp1*amp1                ; WAVETABLE ENVELOPES
amp3      =         amp2*amp1
amp4      =         amp3*amp1
irange    table     ifreq, 4
iwt1      =         1                        ; WAVETABLE NUMBERS
iwt2      table     (irange*4), 3
iwt3      table     (irange*4)+1, 3
iwt4      table     (irange*4)+2, 3
inorm     table     (irange*4)+3, 3          ; NORMALIZATION FACTOR
iphase    =         giseed                   ; SAME PHASE FOR ALL TABLES
giseed    =         frac(giseed*105.947)
awt1      oscil     amp1, kfreq, iwt1, iphase ; WAVETABLE LOOKUP
awt2      oscil     amp2, kfreq, iwt2, iphase
awt3      oscil     amp3, kfreq, iwt3, iphase
awt4      oscil     amp4, kfreq, iwt4, iphase
asig      =         (awt1+awt2+awt3+awt4)*iamp/inorm
afilt     tone      asig, ifcut              ; LP FILTER...
asig      balance   afilt, asig              ; ... TO CONTROL BRIGHTNESS
garev     =         garev+asig
          outall    asig
          endin

          instr     899                      ; SIMPLE REVERB
arev      reverb    garev, 1.2               ; OUTPUT REVERB SIGNAL
          outall    .1*arev                  ; SET garev TO 0 ...
garev     =         0                        ; ... TO PREVENT FEEDBACK
          endin
</CsInstruments>
<CsScore>
f1   0  4097  -9 1 1.0 0                                                                 ; group 1 for every range: harmonic 1
f2   0  16    -2 40 40 80 160 320 640 1280 2560 5120 10240 10240                         ; filter cutoffs for p9
f3   0  64    -2 11 12 13 52.476 14 15 16 18.006 17 18 19 11.274 20 21 22 6.955 23 24 25 2.260 26 27 10 1.171 28 29 10 1.106 30 10 10 1.019 ; for each range: tables for groups 2, 3 and 4, and the normalizer
f4   0  2048  -17 0 0 85 1 114 2 153 3 204 4 272 5 364 6 486 7                           ; which range a frequency is in
f10  0  5     -9 1 0.0 0                                                                 ; an empty group
f11  0  4097  -9 2 6.236 0 3 12.827 0                                                    ; below 85 Hz, group 2
f12  0  4097  -9 4 21.591 0 5 11.401 0 6 3.570 0 7 2.833 0                               ; below 85 Hz, group 3
f13  0  4097  -9 8 3.070 0 9 1.053 0 10 0.773 0 11 1.349 0 12 0.819 0 13 0.369 0 14 0.362 0 15 0.165 0 16 0.124 0 18 0.026 0 19 0.042 0 ; below 85 Hz, group 4
f14  0  4097  -9 2 3.236 0 3 6.827 0                                                     ; 85 to 114 Hz, group 2
f15  0  4097  -9 4 5.591 0 5 2.401 0 6 1.870 0 7 0.733 0                                 ; 85 to 114 Hz, group 3
f16  0  4097  -9 8 0.970 0 9 0.553 0 10 0.373 0 11 0.549 0 12 0.319 0 13 0.119 0 14 0.092 0 15 0.045 0 16 0.034 0 ; 85 to 114 Hz, group 4
f17  0  4097  -9 2 5.019 0 3 4.281 0                                                     ; 114 to 153 Hz, group 2
f18  0  4097  -9 4 2.091 0 5 1.001 0 6 0.670 0 7 0.233 0                                 ; 114 to 153 Hz, group 3
f19  0  4097  -9 8 0.200 0 9 0.103 0 10 0.073 0 11 0.089 0 12 0.059 0 13 0.029 0         ; 114 to 153 Hz, group 4
f20  0  4097  -9 2 4.712 0 3 1.847 0                                                     ; 153 to 204 Hz, group 2
f21  0  4097  -9 4 0.591 0 5 0.401 0 6 0.270 0 7 0.113 0                                 ; 153 to 204 Hz, group 3
f22  0  4097  -9 8 0.060 0 9 0.053 0 10 0.023 0                                          ; 153 to 204 Hz, group 4
f23  0  4097  -9 2 1.512 0 3 0.247 0                                                     ; 204 to 272 Hz, group 2
f24  0  4097  -9 4 0.121 0 5 0.101 0 6 0.030 0 7 0.053 0                                 ; 204 to 272 Hz, group 3
f25  0  4097  -9 8 0.030 0                                                               ; 204 to 272 Hz, group 4
f26  0  4097  -9 2 0.412 0 3 0.087 0                                                     ; 272 to 364 Hz, group 2
f27  0  4097  -9 4 0.071 0 5 0.021 0                                                     ; 272 to 364 Hz, group 3
f28  0  4097  -9 2 0.309 0 3 0.067 0                                                     ; 364 to 486 Hz, group 2
f29  0  4097  -9 4 0.031 0                                                               ; 364 to 486 Hz, group 3
f30  0  4097  -9 2 0.161 0 3 0.047 0                                                     ; above 486 Hz, group 2

t 0 324
; ins  strt  dur  amp    frq    vib  att  dec  brt
i 801  1     0.7  0.495  261.6  .5   .04  .04  9              ; C4
i 801  2     0.7  0.54   348.8  .5   .04  .04  9              ; F4
i 801  3     0.7  0.516  392.4  .5   .04  .04  9              ; G4
i 801  4     3.1  0.495  418.5  .5   .04  .04  9              ; G#4
i 801  7     .65  0.54   436.0  .5   .04  .04  9              ; A4
i 801  8     0.7  0.48   261.6  .5   .04  .04  9              ; C4
i 801  9     0.7  0.516  348.8  .5   .04  .04  9              ; F4
i 801  10    .7   0.54   392.4  .5   .04  .04  9              ; G4
i 801  11    3.1  0.525  418.5  .5   .04  .04  9              ; G#4
i 801  14    .65  0.57   436.0  .5   .04  .04  9              ; A4
i 801  15    0.7  0.465  261.6  .5   .04  .04  9              ; C4
i 801  16    0.7  0.495  348.8  .5   .04  .04  9              ; F4
i 801  17    0.7  0.525  392.4  .5   .04  .04  9              ; G4
i 801  18    1.7  0.6    418.5  .5   .06  .1   9              ; G#4
i 801  20    1.7  0.6    436.0  .5   .06  .1   9              ; A4
i 801  22    0.7  0.495  470.9  .5   .04  .04  9              ; A#4
i 801  23    0.7  0.525  490.5  .5   .04  .04  9              ; B4
i 801  24    0.7  0.6    588.6  .5   .04  .04  9              ; D5
i 801  25    0.7  0.495  523.2  .5   .04  .04  9              ; C5
i 801  26    0.7  0.525  436.0  .5   .04  .04  9              ; A4
i 801  27    0.7  0.54   348.8  .5   .04  .04  9              ; F4
i 801  28    0.7  0.495  261.6  .5   .04  .04  9              ; C4
i 801  29    0.7  0.525  218.0  .5   .04  .04  9              ; A3
i 801  30    3.0  0.6    174.4  0    .06  .25  9              ; F3
i 801  33    3.0  0.45   130.8  0    .04  .25  9              ; C3
i 801  36    3.1  0.36   87.2   0    .04  .25  9              ; F2
; ins  strt  dur
i 899  0     46
</CsScore>
</CsoundSynthesizer>
