<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-tuning-in.csd: Tuning In 01
; Kari Väkevä. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; TuningIn__01.orc
; By Kari Vakeva, 2002 (c)

          zakinit   33, 1

; The instr 1 - SUBTRACTIVE SYNTHESIS
; There is a random number generator (rand) which send output to
; multiple resonators (reson). Envelopes and bandwidth are also
; randomized to color the sound.
; Output is sent to a sound output device instr 99 via zak system
; (zawm instruction).
          instr     1
ia1       =         p4                                      ; amplitude at start
ia2       =         p5                                      ; end
if1       =         p6                                      ; frequency
if2       =         p7
ifdr      =         p8                                      ; frequency difference (of "partials")
isc1      =         p9                                      ; amplitude scaling ( -"- )
isc2      =         p10
ibw1      =         p11                                     ; bandwidth
ibw2      =         p12
ibwvar1   =         p13                                     ; BW variability
ibwvar2   =         p14
ibassdr   =         p15                                     ; starting partial (from imagined bass)
iba1      =         p16                                     ; base amplification
iba2      =         p17
iprs      =         p18                                     ; presence (direct signal out amps)
iach      =         p19                                     ; output ch no. (start)
ibch      =         (p19 + 1)

kbw       expseg    100, p3*.1, ibw1, p3*.8, ibw2, p3*.1, 100
kf1       expseg    if1, p3, if2
kf2       =         kf1 + (1*ifdr*kf1)
kf3       =         kf1 + (2*ifdr*kf1)
kf4       =         kf1 + (3*ifdr*kf1)
kf5       =         kf1 + (4*ifdr*kf1)
kf6       =         kf1 + (5*ifdr*kf1)
kf7       =         kf1 + (6*ifdr*kf1)
kf8       =         kf1 + (7*ifdr*kf1)
kf9       =         kf1 + (8*ifdr*kf1)
kf10      =         kf1 + (9*ifdr*kf1)
kf11      =         kf1 + (10*ifdr*kf1)
kf12      =         kf1 + (11*ifdr*kf1)
kf13      =         kf1 + (12*ifdr*kf1)
kf14      =         kf1 + (13*ifdr*kf1)
kf15      =         kf1 + (14*ifdr*kf1)
kf16      =         kf1 + (15*ifdr*kf1)
kf17      =         kf1 + (16*ifdr*kf1)
kf18      =         kf1 + (17*ifdr*kf1)
kf19      =         kf1 + (18*ifdr*kf1)
kf20      =         kf1 + (19*ifdr*kf1)
kf21      =         kf1 + (20*ifdr*kf1)
kf22      =         kf1 + (21*ifdr*kf1)
kf23      =         kf1 + (22*ifdr*kf1)
kf24      =         kf1 + (23*ifdr*kf1)
kf25      =         kf1 + (24*ifdr*kf1)
kf26      =         kf1 + (25*ifdr*kf1)
kf27      =         kf1 + (26*ifdr*kf1)
kf28      =         kf1 + (27*ifdr*kf1)
kf29      =         kf1 + (28*ifdr*kf1)
kf30      =         kf1 + (29*ifdr*kf1)
ka1_      linseg    0, p3*.2, ia1, p3*.5, ia2, p3*.3, 0
kae       expseg    .1, p3*.1, 1, p3*.8, 1, p3*.1, .1
ka1       =         ka1_*kae
ksc       expseg    isc1, p3, isc2
ka2       =         (ka1/2)*(2*ksc/(1 + ksc) + (ksc/(abs(2 - ksc) + 1)))
ka3       =         (ka1/3)*(2*ksc/(1 + ksc) + (ksc/(abs(3 - ksc) + 1)))
ka4       =         (ka1/4)*(2*ksc/(1 + ksc) + (ksc/(abs(4 - ksc) + 1)))
ka5       =         (ka1/5)*(2*ksc/(1 + ksc) + (ksc/(abs(5 - ksc) + 1)))
ka6       =         (ka1/6)*(2*ksc/(1 + ksc) + (ksc/(abs(6 - ksc) + 1)))
ka7       =         (ka1/7)*(2*ksc/(1 + ksc) + (ksc/(abs(7 - ksc) + 1)))
ka8       =         (ka1/8)*(2*ksc/(1 + ksc) + (ksc/(abs(8 - ksc) + 1)))
ka9       =         (ka1/9)*(2*ksc/(1 + ksc) + (ksc/(abs(9 - ksc) + 1)))
ka10      =         (ka1/10)*(2*ksc/(1 + ksc) + (ksc/(abs(10 - ksc) + 1)))
ka11      =         (ka1/11)*(2*ksc/(1 + ksc) + (ksc/(abs(11 - ksc) + 1)))
ka12      =         (ka1/12)*(2*ksc/(1 + ksc) + (ksc/(abs(12 - ksc) + 1)))
ka13      =         (ka1/13)*(2*ksc/(1 + ksc) + (ksc/(abs(13 - ksc) + 1)))
ka14      =         (ka1/14)*(2*ksc/(1 + ksc) + (ksc/(abs(14 - ksc) + 1)))
ka15      =         (ka1/15)*(2*ksc/(1 + ksc) + (ksc/(abs(15 - ksc) + 1)))
ka16      =         (ka1/16)*(2*ksc/(1 + ksc) + (ksc/(abs(16 - ksc) + 1)))
ka17      =         (ka1/17)*(2*ksc/(1 + ksc) + (ksc/(abs(17 - ksc) + 1)))
ka18      =         (ka1/18)*(2*ksc/(1 + ksc) + (ksc/(abs(18 - ksc) + 1)))
ka19      =         (ka1/19)*(2*ksc/(1 + ksc) + (ksc/(abs(19 - ksc) + 1)))
ka20      =         (ka1/20)*(2*ksc/(1 + ksc) + (ksc/(abs(20 - ksc) + 1)))
ka21      =         (ka1/21)*(2*ksc/(1 + ksc) + (ksc/(abs(21 - ksc) + 1)))
ka22      =         (ka1/22)*(2*ksc/(1 + ksc) + (ksc/(abs(22 - ksc) + 1)))
ka23      =         (ka1/23)*(2*ksc/(1 + ksc) + (ksc/(abs(23 - ksc) + 1)))
ka24      =         (ka1/24)*(2*ksc/(1 + ksc) + (ksc/(abs(24 - ksc) + 1)))
ka25      =         (ka1/25)*(2*ksc/(1 + ksc) + (ksc/(abs(25 - ksc) + 1)))
ka26      =         (ka1/26)*(2*ksc/(1 + ksc) + (ksc/(abs(26 - ksc) + 1)))
ka27      =         (ka1/27)*(2*ksc/(1 + ksc) + (ksc/(abs(27 - ksc) + 1)))
ka28      =         (ka1/28)*(2*ksc/(1 + ksc) + (ksc/(abs(28 - ksc) + 1)))
ka29      =         (ka1/29)*(2*ksc/(1 + ksc) + (ksc/(abs(29 - ksc) + 1)))
ka30      =         (ka1/30)*(2*ksc/(1 + ksc) + (ksc/(abs(30 - ksc) + 1)))
kvar      expseg    ibwvar1, p3, ibwvar2
kr1       randi     kvar, 79.0, .5, 1
kr2       randi     kvar, 18.1, .5, 1
kr3       randi     kvar, 27.2, .5, 1
kr4       randi     kvar, 36.3, .5, 1
kr5       randi     kvar, 45.4, .5, 1
kr6       randi     kvar, 54.5, .5, 1
kr7       randi     kvar, 63.6, .5, 1
kr8       randi     kvar, 72.7, .5, 1
kr9       randi     kvar, 81.8, .5, 1
kr10      randi     kvar, 90.9, .5, 1
kr11      randi     kvar, 19.0, .5, 1
kr12      randi     kvar, 28.1, .5, 1
kr13      randi     kvar, 37.2, .5, 1
kr14      randi     kvar, 46.3, .5, 1
kr15      randi     kvar, 55.4, .5, 1
kr16      randi     kvar, 64.5, .5, 1
kr17      randi     kvar, 73.6, .5, 1
kr18      randi     kvar, 82.7, .5, 1
kr19      randi     kvar, 91.8, .5, 1
kr20      randi     kvar, 89.9, .5, 1
kr21      randi     kvar, 55.0, .5, 1
kr22      randi     kvar, 34.1, .5, 1
kr23      randi     kvar, 21.2, .5, 1
kr24      randi     kvar, 13.3, .5, 1
kr25      randi     kvar, 8.4, .5, 1
kr26      randi     kvar, 5.5, .5, 1
kr27      randi     kvar, 3.6, .5, 1
kr28      randi     kvar, 2.7, .5, 1
kr29      randi     kvar, 1.8, .5, 1
kr30      randi     kvar, 0.9, .5, 1

a0        rand      32000, .5, 1
a1        reson     a0*ka1, kf1, (kbw + abs(kr1)), 1
a2        reson     a0*ka2, kf2, (kbw + abs(kr2)), 1
a3        reson     a0*ka3, kf3, (kbw + abs(kr3)), 1
a4        reson     a0*ka4, kf4, (kbw + abs(kr4)), 1
a5        reson     a0*ka5, kf5, (kbw + abs(kr5)), 1
a6        reson     a0*ka6, kf6, (kbw + abs(kr6)), 1
a7        reson     a0*ka7, kf7, (kbw + abs(kr7)), 1
a8        reson     a0*ka8, kf8, (kbw + abs(kr8)), 1
a9        reson     a0*ka9, kf9, (kbw + abs(kr9)), 1
a10       reson     a0*ka10, kf10, (kbw + abs(kr10)), 1
a11       reson     a0*ka11, kf11, (kbw + abs(kr11)), 1
a12       reson     a0*ka12, kf12, (kbw + abs(kr12)), 1
a13       reson     a0*ka13, kf13, (kbw + abs(kr13)), 1
a14       reson     a0*ka14, kf14, (kbw + abs(kr14)), 1
a15       reson     a0*ka15, kf15, (kbw + abs(kr15)), 1
a16       reson     a0*ka16, kf16, (kbw + abs(kr16)), 1
a17       reson     a0*ka17, kf17, (kbw + abs(kr17)), 1
a18       reson     a0*ka18, kf18, (kbw + abs(kr18)), 1
a19       reson     a0*ka19, kf19, (kbw + abs(kr19)), 1
a20       reson     a0*ka20, kf20, (kbw + abs(kr20)), 1
a21       reson     a0*ka21, kf21, (kbw + abs(kr21)), 1
a22       reson     a0*ka22, kf22, (kbw + abs(kr22)), 1
a23       reson     a0*ka23, kf23, (kbw + abs(kr23)), 1
a24       reson     a0*ka24, kf24, (kbw + abs(kr24)), 1
a25       reson     a0*ka25, kf25, (kbw + abs(kr25)), 1
a26       reson     a0*ka26, kf26, (kbw + abs(kr26)), 1
a27       reson     a0*ka27, kf27, (kbw + abs(kr27)), 1
a28       reson     a0*ka28, kf28, (kbw + abs(kr28)), 1
a29       reson     a0*ka29, kf29, (kbw + abs(kr29)), 1
a30       reson     a0*ka30, kf30, (kbw + abs(kr30)), 1
aSum      dcblock   (a1+a2+a3+a4+a5+a6+a7+a8+a9+a10+a11+a12+a13+a14+a15+a16+a17+a18+a19+a20+a21+a22+a23+a24+a25+a26+a27+a28+a29+a30)

kba       expseg    iba1, p3, iba2
a101      reson     aSum, (kf1*ibassdr), (1 + kbw/9.5), 1
a102      reson     aSum, (kf1*ibassdr + 1*ifdr*kf1), (1 + kbw/11), 1
a103      reson     aSum, (kf1*ibassdr + 2*ifdr*kf1), (1 + kbw/13), 1
a104      reson     aSum, (kf1*ibassdr + 3*ifdr*kf1), (1 + kbw/16), 1
a105      reson     aSum, (kf1*ibassdr + 4*ifdr*kf1), (1 + kbw/21), 1

ke        linseg    0, .005, 5.0, (p3 - .02), 5.0, .015, 0  ; (just to prevent possible "clicks")

kte       =         (.065 + ka1/(7.3 + ka1))                ; (add some tremolo)
ktoff     =         (1.01 - kte)
krtr      randi     3.14, 0.9, .5, 1
ktr_      oscil     kte, (4200/(600 + kf1) + krtr), 1
ktr       =         (ktoff + ktr_)
ktrb      =         (ktoff - ktr_)

aout      dcblock   (aSum*ktr + (a101 + a102 + a103 + a104 + a105)*kba*ktrb)*ke

          zawm      (aout*iprs), iach                       ; direct (presence) output channel
          zawm      aout, ibch                              ; background (reverb) output

          endin

; The instr 99 - REVERBERATOR/SPATIALIZER
; Receives input from instr 1 (zar instruction) (32 fixed channels).
; Reverberates the sound (delay and nreverb instructions).
; HRTF spatializes the sound (hrtfstat instruction; also phasor
; and table instructions used to rotate the sound slightly
; NOTE: the inherent rotate feature of hrtfer is not used
; because of clicks experienced on its performance [like reported
; by Cheng and Wakefield in Computer Music Journal, 2001/4]).
; Finally the sound is sent out to a file (outs instructions).
          instr     99

asrc1     zar       1                                       ; ******* the foreground section ***********
asrc2     zar       2
asrc3     zar       3
asrc4     zar       4
asrc5     zar       5
asrc6     zar       6
asrc7     zar       7
asrc8     zar       8
asrc9     zar       9
asrc10    zar       10
asrc11    zar       11
asrc12    zar       12
asrc13    zar       13
asrc14    zar       14
asrc15    zar       15
asrc16    zar       16

kph1f     expseg    .005, .6*p3, .05, .4*p3, .001
kph3f     expseg    .004, .62*p3, .047, .38*p3, .002
kph5f     expseg    .006, .64*p3, .047, .36*p3, .001
kph7f     expseg    .003, .66*p3, .042, .34*p3, .002
kph9f     expseg    .007, .68*p3, .04, .32*p3, .001
kph11f    expseg    .002, .7*p3, .038, .3*p3, .002
kph13f    expseg    .008, .72*p3, .036, .28*p3, .003
kph15f    expseg    .001, .74*p3, .034, .26*p3, .001
kph1      phasor    kph1f, .7
kph3      phasor    kph3f, .6
kph5      phasor    kph5f, .5
kph7      phasor    kph7f, .4
kph9      phasor    kph9f, .3
kph11     phasor    kph11f, .2
kph13     phasor    kph13f, .1
kph15     phasor    kph15f
km1a      table     kph1, 2, 1                              ; (use normalized indexing into f2)
km1b      table     (kph1+.33), 2, 1, 0, 1                  ; (zero offset, wrap mode)
km1c      table     (kph1+.67), 2, 1, 0, 1
km3a      table     kph3, 2, 1
km3b      table     (kph3+.33), 2, 1, 0, 1
km3c      table     (kph3+.67), 2, 1, 0, 1
km5a      table     kph5, 2, 1
km5b      table     (kph5+.33), 2, 1, 0, 1
km5c      table     (kph5+.67), 2, 1, 0, 1
km7a      table     kph7, 2, 1
km7b      table     (kph7+.33), 2, 1, 0, 1
km7c      table     (kph7+.67), 2, 1, 0, 1
km9a      table     kph9, 2, 1
km9b      table     (kph9+.33), 2, 1, 0, 1
km9c      table     (kph9+.67), 2, 1, 0, 1
km11a     table     kph11, 2, 1
km11b     table     (kph11+.33), 2, 1, 0, 1
km11c     table     (kph11+.67), 2, 1, 0, 1
km13a     table     kph13, 2, 1
km13b     table     (kph13+.33), 2, 1, 0, 1
km13c     table     (kph13+.67), 2, 1, 0, 1
km15a     table     kph15, 2, 1
km15b     table     (kph15+.33), 2, 1, 0, 1
km15c     table     (kph15+.67), 2, 1, 0, 1

ah1       =         (asrc1*km1a + asrc3*km3c + asrc7*km7b + asrc9*km9a + asrc11*km11c + asrc15*km15b)
ah2       =         (asrc1*km1b + asrc3*km3a + asrc5*km5c + asrc9*km9b + asrc11*km11a + asrc13*km13c)
ah3       =         (asrc3*km3b + asrc5*km5a + asrc7*km7c + asrc11*km11b + asrc13*km13a + asrc15*km15c)
ah4       =         (asrc1*km1c + asrc5*km5b + asrc7*km7a + asrc9*km9c + asrc13*km13b + asrc15*km15a)

a10       =         (asrc2*km1b + asrc4*km3a + asrc6*km5c + asrc10*km9b + asrc12*km11a + asrc14*km13c  + .6*(asrc2*km1a  + asrc4*km3c + asrc8*km7b + asrc10*km9a + asrc12*km11c + asrc16*km15b)  + .4*(asrc2*km1c + asrc6*km5b + asrc8*km7a + asrc10*km9c + asrc14*km13b + asrc16*km15a))
a20       =         (asrc4*km3b + asrc6*km5a + asrc8*km7c + asrc12*km11b + asrc14*km13a + asrc16*km15c  + .4*(asrc2*km1a  + asrc4*km3c + asrc8*km7b + asrc10*km9a + asrc12*km11c + asrc16*km15b)  + .6*(asrc2*km1c + asrc6*km5b + asrc8*km7a + asrc10*km9c + asrc14*km13b + asrc16*km15a))
a11       delay     a10, .008
a21       delay     a20, .007
a12       nreverb   (a10*.5), 2.0, .8
a22       nreverb   (a20*.5), 2.0, .8
          outs      ((a11 + a12)*.7209)/51200, ((a21 + a22))/51200 ; (output fore/middleground reverb)

asrc17    zar       17                                      ; ******* the (backmost) background section ***********
asrc18    zar       18
asrc19    zar       19
asrc20    zar       20
asrc21    zar       21
asrc22    zar       22
asrc23    zar       23
asrc24    zar       24
asrc25    zar       25
asrc26    zar       26
asrc27    zar       27
asrc28    zar       28
asrc29    zar       29
asrc30    zar       30
asrc31    zar       31
asrc32    zar       32

kph17f    linseg    .05, p3, -.015
kph19f    linseg    .045, p3, -.02
kph21f    linseg    .04, p3, -.025
kph23f    linseg    .035, p3, -.03
kph25f    linseg    .03, p3, -.035
kph27f    linseg    .025, p3, -.04
kph29f    linseg    .02, p3, -.045
kph31f    linseg    .015, p3, -.05
kph17     phasor    kph17f
kph19     phasor    kph19f, .1
kph21     phasor    kph21f, .2
kph23     phasor    kph23f, .3
kph25     phasor    kph25f, .4
kph27     phasor    kph27f, .5
kph29     phasor    kph29f, .6
kph31     phasor    kph31f, .7
km17a     table     kph17, 2, 1                             ; (use normalized indexing into f2)
km17b     table     (kph17+.33), 2, 1, 0, 1                 ; (zero offset, wrap mode)
km17c     table     (kph17+.67), 2, 1, 0, 1
km19a     table     kph19, 2, 1
km19b     table     (kph19+.33), 2, 1, 0, 1
km19c     table     (kph19+.67), 2, 1, 0, 1
km21a     table     kph21, 2, 1
km21b     table     (kph21+.33), 2, 1, 0, 1
km21c     table     (kph21+.67), 2, 1, 0, 1
km23a     table     kph23, 2, 1
km23b     table     (kph23+.33), 2, 1, 0, 1
km23c     table     (kph23+.67), 2, 1, 0, 1
km25a     table     kph25, 2, 1
km25b     table     (kph25+.33), 2, 1, 0, 1
km25c     table     (kph25+.67), 2, 1, 0, 1
km27a     table     kph27, 2, 1
km27b     table     (kph27+.33), 2, 1, 0, 1
km27c     table     (kph27+.67), 2, 1, 0, 1
km29a     table     kph29, 2, 1
km29b     table     (kph29+.33), 2, 1, 0, 1
km29c     table     (kph29+.67), 2, 1, 0, 1
km31a     table     kph31, 2, 1
km31b     table     (kph31+.33), 2, 1, 0, 1
km31c     table     (kph31+.67), 2, 1, 0, 1

ah5       =         (asrc17*km17a + asrc19*km19c + asrc23*km23b + asrc25*km25a + asrc27*km27c + asrc31*km31b)
ah6       =         (asrc17*km17b + asrc19*km19a + asrc21*km21c + asrc25*km25b + asrc27*km27a + asrc29*km29c)
ah7       =         (asrc19*km19b + asrc21*km21a + asrc23*km23c + asrc27*km27b + asrc29*km29a + asrc31*km31c)
ah8       =         (asrc17*km17c + asrc21*km21b + asrc23*km23a + asrc25*km25c + asrc29*km29b + asrc31*km31a)

aleft, aright hrtfstat  ah1 + ah5, -170, -20, "hrtf-44100-left.dat", "hrtf-44100-right.dat"
aleftscale =         aleft *  .3*.7209
arightscale =         aright * .2
          outs      aleftscale/51200, arightscale/51200     ; (output combined hrtf)

aleft, aright hrtfstat  ah2 + ah6, -50, -30, "hrtf-44100-left.dat", "hrtf-44100-right.dat"
aleftscale =         aleft *  .5*.7209
arightscale =         aright * .05
          outs      aleftscale/51200, arightscale/51200

aleft, aright hrtfstat  ah3 + ah7, 70, -10, "hrtf-44100-left.dat", "hrtf-44100-right.dat"
aleftscale =         aleft *  .2*.7209
arightscale =         aright * .12
          outs      aleftscale/51200, arightscale/51200

aleft, aright hrtfstat  ah4 + ah8, 60, 45, "hrtf-44100-left.dat", "hrtf-44100-right.dat"
aleftscale =         aleft *  .2*.7209
arightscale =         aright * .2
          outs      aleftscale/51200, arightscale/51200

kbe       expseg    .05, (.2*p3), 1.1, (.2*p3), .15, (.3*p3), .1, (.2*p3), 1.8, (.1*p3), .03
a30       =         (asrc18*km17b + asrc20*km19a + asrc22*km21c + asrc26*km25b + asrc28*km27a + asrc30*km29c  + .6*(asrc18*km17a + asrc20*km19c + asrc24*km23b + asrc26*km25a + asrc28*km27c + asrc32*km31b)  + .4*(asrc18*km17c + asrc22*km21b + asrc24*km23a + asrc26*km25c + asrc30*km29b + asrc32*km31a))*kbe
a40       =         (asrc20*km19b + asrc22*km21a + asrc24*km23c + asrc28*km27b + asrc30*km29a + asrc32*km31c  + .4*(asrc18*km17a + asrc20*km19c + asrc24*km23b + asrc26*km25a + asrc28*km27c + asrc32*km31b)  + .6*(asrc18*km17c + asrc22*km21b + asrc24*km23a + asrc26*km25c + asrc30*km29b + asrc32*km31a))*kbe
a31       delay     (a30*.8), .015
a41       delay     (a40*.8), .016
a32       nreverb   (a30*1.2), 4.0, .95
a42       nreverb   (a40*1.2), 4.0, .95
          outs      ((a31 + a32)*.7209)/51200, ((a41 + a42))/51200 ; (output backmost reverb)

          zacl      1, 32
          endin
</CsInstruments>
<CsScore>
; TuningIn__01.sco
; By Kari Vakeva, 2002 (c)

f 1 0 32768 10 1  ; (sine for tremolo)
f 2 0 32768 20 5 1  ; (blackman-harris for loc rotate)

; (bass ) (hrtf )
; P1 p2   p3  p4   p5    p6                  p7                  p8      p9     p10      p11  p12   p13    p14    p15 p16 p17 p18 p19
;             a1   a2    f1                  f2                  fdr     asc1   asc2     bw1  bw2   bwvar1 bwvar2 bdr ba1 ba2 prs ch

i 1 16.4 11.6 1.19 .09 477.667638 477.667638 0.035714 1.0 13.6 16.0 3 38 12 0.178571 64 .1 .2 9

i 1 20 9 .5 .3 836.261591 836.261591 0.045455 0.3 3.6 4.0 9 38 12 0.136364 1 .1 .05 13

i 1 10.4 5.6 .5 .3 1167.238927 1167.238927 0.055556 10.0 0.1 16.0 13 58 12 0.166667 16 .1 .1 5

i 1 38.8 3.2 .3 .1 1548.756283 1548.756283 0.071429 1.0 3.6 256 17 98 12 0.071429 1 .1 .3 13

i 1 1 5 .2 .1 1733.884585 1733.884585 0.083333 11.0 0.01 64.0 19 178 12 0.25 64 .1 .1 9

i 1 5.4 7.8 .3 .1 1887.221317 1887.221317 0.1 0.1 1.6 16.0 21 158 12 0.5 16 .1 .1 5

i 1 11.2 33   .005 .01 320         320         0.03125  1.0  0.4  0.4  9   40  109 0.125    2  4
    .01 19
i 1 22.3 23   .005 .01 354.285714  354.285714  0.032258 1.0  0.6  2.0  0.3 78  12  0.225806 2  .1
    .01 25
i 1 1.8  36   .04  .01 354.285714  354.285714  0.032258 31.0 0.6  2.0  0.3 88  120 0.193548 2  16
    .01 27
i 1 31.1 8.9  .005 .01 391.836735  391.836735  0.033333 1.0  31.6 4.0  0.3 108 128 0.133333 2  32
    .01 31
i 1 32.7 7.3  .04  .02 391.836735  391.836735  0.033333 1.0  1.6  4.0  0.3 98  127 0.1      2  .1
    .01 17
i 1 18.1 21.9 .01  .04 698.468488  698.468488  0.041667 1.0  31.6 16.0 7   258 22  0.125    2  4
    .01 21
i 1 23.6 16.4 .03  .01 1078.074843 1078.074843 0.052632 1.0  0.6  8.0  12  148 52  0.210526 2  .1
    .01 19
i 1 15.4 30   .04  .01 1259.876937 1259.876937 0.058824 1.0  2.6  32.0 14  368 112 0.235294 62 .1
    .01 31
i 1 19   21   .02  .02 1643.578096 1643.578096 0.076923 1.0  2.6  128  18  188 32  0.153846 12 .1
    .01 23
i 1 31.8 9    .01  .03 1816.450518 1816.450518 0.090909 31.0 0.6  32.0 20  568 92  0.363636 2  4
    .01 19
i 1 6.3  2    .02  .01 1931.70975  1931.70975  0.166667 1.0  1.5  16.6 9.2 206 44  .7       2  8
    .01 17
i 1 37.2 2    .03  .01 1839.723571 1839.723571 0.2      1.0  0.5  32.6 9.2 556 74  .4       2  .1
    .01 23

i 99 0 36

e
</CsScore>
</CsoundSynthesizer>
