<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-rippin-elegy.csd: Elegy
; Greg Rippin. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Greg Rippin
; Elegy
; Premiered June 20, 2001
; Along with the freedom to control everything comes the
; obligation to control everything

; Header

garvbl    init      0                                           ; initialize global reverb sends
garvbr    init      0
ga1       init      0
ga2       init      0
gascan    init      0                                           ; send to scanned instrument

; 1=bell
; 2=drone
; 3=wash
; 4=low bell
; 5=refried wash
; 6=angry drone
; 7=scanned pad
; 98=reverb for angry drone
; 99=reverb for bell instruments

; Bell Instrument based on Risset bell
          instr     1
; Input Section
idur      =         p3
iamp      =         p4
ifrq      =         cpspch(p5)
ipan      =         p6

; LFO Section
klfoc     linseg    0, idur*.25, 0, idur*.25, iamp*.002, idur*.5, iamp*.001 ; lfo delay control
klfot     oscil     klfoc, 6, 1                                 ; tremelo lfo
klfov     oscil     klfoc*.1, ifrq*.01, 1                       ; vibrato lfo

; Sound Generation and Output
kenv      oscil     iamp, 1/idur, 3                             ; envelope taken from the Risset bell
asig      oscil     kenv+klfot, ifrq+klfov, 1                   ; generates sinewave
aoutl     =         asig*ipan                                   ; output with panning (0=hard right)
aoutr     =         asig*(1-ipan)
          outs      (aoutl/32768)*0.851, (aoutr/32768)*0.851
garvbl    =         garvbl+(.1*aoutl)                           ; global sends to dedicated reverb (instr 99)
garvbr    =         garvbr+(.1*aoutr)
          endin

; Drone Instrument
          instr     2
; Input Section
idur      =         p3
iamp      =         p4
ifrq      =         p5
igrndur   =         .1                                          ; grain duration

; Envelope and Frequency Modulation
kenv      oscil     1, 1/idur, 2
kfrq      linseg    ifrq, idur/3, ifrq, idur/6, 1.1*ifrq, idur/6, ifrq, idur/3, ifrq

; Left Channel
agrainl   grain     iamp*kenv, kfrq, 2000*kenv, 1000, 40*kenv, igrndur, 1, 2, igrndur*2 ; generates granular texture
anoisel   rand      2*iamp*kenv                                 ; generates noise
afiltl    butterbp  anoisel, kfrq, 200                          ; filters the noise
addl      =         (agrainl + afiltl)*(iamp*.2)                ; adds the granular texture to the filtered noise

; Right Channel
agrainr   grain     iamp*kenv, kfrq*1.01, 2000*kenv, 1000, 40*kenv, igrndur, 1, 2, igrndur*2 ; generates granular texture
anoiser   rand      iamp*kenv                                   ; generates noise
afiltr    butterbp  anoiser, kfrq, 200                          ; filters the noise
addr      =         (agrainr + afiltr)*(iamp*.2)                ; adds the granular texture to the filtered noise

; Output
          outs      (addl/32768)*0.851, (addr/32768)*0.851
gascan    =         gascan + (addl*.001)
          endin

; Wash Instrument
          instr     3
; Input Section
idur      =         p3
iamp      =         p4
ifrq      =         cpspch(p5)

; Control Section
; control signals that create the shifting frequency, panning,
; octavation, and envelope of the instrument
kenv      expseg    .001, .2*idur, 1, .05*idur, 1, .75*idur, .001
koct      linseg    0, idur*.1, 0, idur*.8, 6, idur*.1, 6
kfrq      expseg    .9*ifrq, .1*idur, ifrq, .8*idur, ifrq, .1*idur, .8*ifrq
kpan      line      0, idur, 1

; Sound Generation and Output
ain       fof       15000*kenv, 100, kfrq, koct, 20, .01, .02, .007, 5, 1, 4, idur
afilt     butterlp  ain, ifrq*.85
          outs ((afilt*kpan*iamp)/32768)*0.851, ((afilt*(1-kpan)*iamp)/32768)*0.851
          endin

; Big bell--another variation on the original Risset bell
; Creates a bell sound with 11 non-harmonic overtones
          instr     4

; Input Section
idur      =         p3
iamp      =         p4
ifrq      =         cpspch(p5)

; relative amplitudes
iamp1     =         iamp
iamp3     =         iamp
iamp5     =         iamp*2.67
iamp6     =         iamp*1.67
iamp7     =         iamp*1.46
iamp8     =         iamp*1.33
iamp9     =         iamp*1.33
iamp11    =         iamp*1.33

; relative durations
idur1     =         idur
idur3     =         idur*.65
idur5     =         idur*.325
idur6     =         idur*.35
idur7     =         idur*.25
idur8     =         idur*.2
idur9     =         idur*.15
idur11    =         idur*.075

; relative frequencies
ifrq1     =         ifrq*.56
ifrq3     =         ifrq*.92
ifrq5     =         ifrq*1.19
ifrq6     =         ifrq*1.7
ifrq7     =         ifrq*2
ifrq8     =         ifrq*2.74
ifrq9     =         ifrq*3
ifrq11    =         ifrq*4.07

; envelopes
kamp1     oscil1    0, iamp1, idur1, 3
kamp3     oscil1    0, iamp3, idur3, 3
kamp5     oscil1    0, iamp5, idur5, 3
kamp6     oscil1    0, iamp6, idur6, 3
kamp7     oscil1    0, iamp7, idur7, 3
kamp8     oscil1    0, iamp8, idur8, 3
kamp9     oscil1    0, iamp9, idur9, 3
kamp11    oscil1    0, iamp11, idur11, 3

; signal generation

asig1     oscil     kamp1, ifrq1, 1
asig3     oscil     kamp3, ifrq3, 1
asig5     oscil     kamp5, ifrq5, 1
asig6     oscil     kamp6, ifrq6, 1
asig7     oscil     kamp7, ifrq7, 1
asig8     oscil     kamp8, ifrq8, 1
asig9     oscil     kamp9, ifrq9, 1
asig11    oscil     kamp11, ifrq11, 1

; Output
add1      =         asig1+asig3+asig5+asig6
add2      =         asig7+asig8+asig9+asig11
add       =         add1+add2
aout      =         add
          outs      (aout/32768)*0.851, (aout/32768)*0.851

garvbl    =         garvbl+(.1*aout)                            ; global sends to dedicated reverb (instr 99)
garvbr    =         garvbr+(.1*aout)
          endin

; Refried Wash Instrument
          instr     5
; Input Section
idur      =         p3
iamp      =         p4
ifrq      =         cpspch(p5)

; Control Section
; control signals that create the shifting frequency, panning,
; octavation, and envelope of the instrument
kenv      expseg    .001, .2*idur, 1, .05*idur, 1, .75*idur, .001
koct      linseg    0, idur*.1, 0, idur*.8, 6, idur*.1, 6
kfrq      expseg    .9*ifrq, .1*idur, ifrq, .8*idur, ifrq, .1*idur, .8*ifrq
kpan      line      0, idur, 1

; Sound Generation and Output
ain       fof       15000*kenv, 100, kfrq, koct, 20, .01, .02, .007, 5, 1, 4, idur
afilt     butterlp  ain, ifrq*.85
          outs ((afilt*kpan*iamp)/32768)*0.851, ((afilt*(1-kpan)*iamp)/32768)*0.851
          endin

; angry drone
          instr     6
; inputs
idur      =         p3
iamp      =         p4
ifrq      =         p5
iharmgain =         p6
kenv      oscil     1, 1/idur, 2
kampenv   expseg    .0001, .1*idur, iamp, .8*idur, iamp, .1*idur, .0001
kfrq      linseg    .9*ifrq, idur/3, .91*ifrq, idur/6, ifrq, idur/6, ifrq, idur/3, .9*ifrq
agrain    grain     1, kfrq, 2000*kenv, 1000, 40*kenv, .1, 1, 2, .2
anoise    rand      2
afilt     butterbp  anoise, kfrq, 200
add       =         (agrain + afilt)*kampenv
a2        reson     add*1.25, 0, 3000, 1
a4l       harmon    a2, kfrq, .1, 1.2, .8, 0, 110, .1
a4r       harmon    a2, kfrq, .1, 1.1, .9, 0, 110, .1
amixl     =         add + (a4l*iharmgain)
amixr     =         add + (a4r*iharmgain)
          outs      (amixl/32768)*0.851, (amixr/32768)*0.851
ga1       =         amixl*.8
ga2       =         amixr*.8
          endin

          instr     7
a0        =         gascan
idur      =         p3
ifrq      =         p5
; a0  =       0
; scanu   init, irate, ifnvel, ifnmass, ifnstif, ifncentr, ifndamp, kmass, kstif, kcentr, kdamp, ileft, iright, kpos, kstrngth, ain, idisp, id
          scanu     5, .01, 10, 6, 7, 8, 9, 2, .1, .1, -.01, .1, .5, .6, 0, a0, 1, 2
; ar  scans   kamp,      kfreq,      ifntraj, id
ascan     scans     ampdb(p4), ifrq, 11, 2
kenv      expseg    .001, idur*.2, 1, idur*.5, 1, idur*.3, .001
aout      =         ascan*kenv

          outs      (aout/32768)*0.851, (aout/32768)*0.851
gascan    =         0
          endin

          instr     98                                          ; Brandt's "Stanford" reverb
irevfactor =         p4
ilowpass  =         9000
ioutputscale =         p5

idel1     =         1237.000/sr
idel2     =         1381.000/sr
idel3     =         1607.000/sr
idel4     =         1777.000/sr
idel5     =         1949.000/sr
idel6     =         2063.000/sr
idel7     =         307.000/sr
idel8     =         97.000/sr
idel9     =         71.000/sr
idel10    =         53.000/sr
idel11    =         47.000/sr
idel12    =         37.000/sr
idel13    =         31.000/sr

icsc1     =         .822 * irevfactor
icsc2     =         .802 * irevfactor
icsc3     =         .773 * irevfactor
icsc4     =         .753 * irevfactor
icsc5     =         .753 * irevfactor
icsc6     =         .753 * irevfactor

icsc7     =         .7 * irevfactor

acomb1    comb      ga1, icsc1, idel1
acomb2    comb      ga1, icsc2, idel2
acomb3    comb      ga1, icsc3, idel3
acomb4    comb      ga1, icsc4, idel4
acomb5    comb      ga1, icsc5, idel5
acomb6    comb      ga1, icsc6, idel6

acomball  =         acomb1 + acomb2 + acomb3 + acomb4 + acomb5 + acomb6

allp1     alpass    acomball, icsc7, idel7
allp2     alpass    allp1, icsc7, idel8
allp3     alpass    allp2, icsc7, idel9
alow      tone      allp3, ilowpass
allp4     alpass    alow, icsc7, idel10
allp5     alpass    allp4, icsc7, idel12
arevout1  =         allp5 * ioutputscale

acomb1    comb      ga2, icsc1, idel1
acomb2    comb      ga2, icsc2, idel2
acomb3    comb      ga2, icsc3, idel3
acomb4    comb      ga2, icsc4, idel4
acomb5    comb      ga2, icsc5, idel5
acomb6    comb      ga2, icsc6, idel6

acomball  =         acomb1 + acomb2 + acomb3 + acomb4 + acomb5 + acomb6

allp1     alpass    acomball, icsc7, idel7
allp2     alpass    allp1, icsc7, idel8
allp3     alpass    allp2, icsc7, idel9
alow      tone      allp3, ilowpass
allp4     alpass    alow, icsc7, idel10
allp6     alpass    allp4, icsc7, idel13
arevout2  =         allp6 * ioutputscale

          outs      (arevout1/32768)*0.851, (arevout2/32768)*0.851

ga1       =         0
ga2       =         0

          endin

; Dedicated Reverb for Bell Instrument
          instr     99
; get input from global reverb sends, create reverb with
; slightly different reverb time in each channel
arvbl     reverb    garvbl, 3
arvbr     reverb    garvbr, 3.1
; output the reverb
          outs      (arvbl/32768)*0.851, (arvbr/32768)*0.851
; reset the global reverb sends
garvbl    =         0
garvbr    =         0
          endin
</CsInstruments>
<CsScore>
; Greg Rippin
; Elegy
; Premiered June 20, 2001
; Along with the freedom to control everything comes the
; obligation to control everything

; ftables
f 1 0 4096 10 1  ; sinewave
f 2 0 4097 20 2 1  ; grain window
f 3 0 513 5 1 512 .00097  ; envelope from Risset's bell instrument
f 4 0 1024 19 .5 .5 270 .5  ; sigmoid for fof grain envelopes
f 5 0 128 7 0 64 1 64 0  ; scanned Initial condition
f 6 0 128 -7 1 128 10  ; scanned Masses
f 7 0 16384 -23 "string-128"  ; scanned Spring matrices
f 8 0 128 -7 0 128 2  ; scanned Centering force
f 9 0 128 -7 1 128 1  ; scanned Damping
f 10 0 128 -7 0 128 0  ; scanned Initial velocity
f 11 0 128 -5 .001 128 128  ; scanned Trajectories

; dedicated reverb for bell--runs throughout the piece
; start dur
i 99 0 240

; drone
; drone start dur amp frq
i 2     0     60  5   100
i 2     71    15  5   100
i .     73    13  5   200

; scanned pad
; scan start dur amp frq
i 7    6     13  .01 30
i 7    83    10  .01 30

; low bell
; l bell start  dur  amp  frq
i 4 15    20 250 7.11
i . 19    .  .   .
i . 23    .  .   .
i . 27    .  .   .
i . 31    .  .   .
i . 35    .  .   .
i . 39    .  .   .
i . 43    .  .   .
i . 47    .  .   .
i . 51    .  .   .
i . 82.25 .  .   .

; Wash
; wash start dur amp frq
i 3    24    8   1   7.08
i .    28.5  5   .   7.093
i .    29.5  5   .   7.06
i .    30    5   .   8.06
i .    37    8   .   7.08
i .    41    5   .   7.08
i .    42    5   .   7.093
i .    42.45 5   .   8.09
i .    43    5   .   7.06
i .    43.5  5   .   8.06
i 3    50    8   .   7.08
i .    54.5  5   .   7.093
i .    55.5  5   .   7.06
i .    56    5   .   8.06
i .    63    8   .   7.08
i .    67    5   .   7.08
i .    68    5   .   7.093
i .    68.45 5   .   8.09
i .    69    5   .   7.06
i .    69.5  5   .   8.06

i . 76    8  1 7.08
i . 76.25 8  . 7.12
i . 80    5  . 7.08
i . 81    5  . 7.093
i . 81.45 5  . 8.09
i . 82    5  . 7.06
i . 82.5  5  . 8.06
i . 82.55 5  . 9.064
i . 82.6  10 . 7.08
i . 82.75 10 . 8.09
i . 82.8  7  . 6.07

; Melodic Bell
; bell   start  dur  amp  frq pan beat voice
i 1 48    2.5  0    9.02 0  ; 3 B
i . 48.03 2.5  160  9.05 .5  ; C
i . 48.5  2.5  320  9.07 .5  ; C
i . 48.06 2.5  480  8.02 1  ; D
i . 49    2.5  640  8.12 0  ; 4 B
i . 49.03 2.5  800  9.03 .5  ; C
i . 49.5  2.5  960  9.07 .5
i . 49    3.06 1020 7.12 1  ; D
i . 50    2.5  1180 9.02 0  ; 5 B
i . 50.03 2.5  1340 9.05 .5  ; C
i . 50.5  2.5  1500 9.07 .5  ; C
i . 50.06 2.5  1660 8.07 1  ; D
i . 51    2.5  1820 6.06 .25  ; 6 A
i . 51.03 2.5  1980 7.06 .75  ; A
i . 51.06 2.5  2140 9.03 0  ; B
i . 51.09 2.5  2300 9.06 .5  ; C
i . 51.12 2.5  2460 8.03 1  ; D
i . 51.5  2.5  2620 9.08 .5  ; C

i 1 52    5   2780 6.07 .25  ; 1 A
i . 52.03 5   2940 7.07 .75  ; A
i . 52.06 2.5 3100 8.07 1  ; D
i . 52.09 2.5 3260 9.03 0  ; B
i . 52.12 2.5 3420 9.07 .5  ; C

i . 53    2.5  3580 8.11 0  ; 2 B
i . 53.5  2.5  3740 9.07 .5  ; C
i . 53.03 2.5  4000 7.11 1  ; D
i . 54    2.5  .    9.02 0  ; 3 B
i . 54.03 2.5  .    9.05 .5  ; C
i . 54.5  2.5  .    9.07 .5  ; C
i . 54.06 2.5  .    8.02 1  ; D
i . 55    2.5  .    8.12 0  ; 4 B
i . 55.03 2.5  .    9.03 .5  ; C
i . 55.5  2.5  .    9.07 .5
i . 55    3.06 .    7.12 1  ; D
i . 56    2.5  .    9.02 0  ; 5 B
i . 56.03 2.5  .    9.05 .5  ; C
i . 56.5  2.5  .    9.07 .5  ; C
i . 56.06 2.5  .    8.07 1  ; D
i . 57    2.5  .    6.06 .25  ; 6 A
i . 57.03 2.5  .    7.06 .75  ; A
i . 57.06 2.5  .    9.03 0  ; B
i . 57.09 2.5  .    9.06 .5  ; C
i . 57.12 2.5  .    8.03 1  ; D
i . 57.5  2.5  .    9.08 .5  ; C

i 1 58    5    5000 6.07 .25  ; 1 A
i . 58.03 5    .    7.07 .75  ; A
i . 58.06 2.5  .    8.07 1  ; D
i . 58.09 2.5  .    9.03 0  ; B
i . 58.12 2.5  .    9.07 .5  ; C
i . 59    2.5  .    8.11 0  ; 2 B
i . 59.5  2.5  .    9.07 .5  ; C
i . 59.03 2.5  .    7.11 1  ; D
i . 60    2.5  .    9.02 0  ; 3 B
i . 60.03 2.5  .    9.05 .5  ; C
i . 60.5  2.5  .    9.07 .5  ; C
i . 60.06 2.5  .    8.02 1  ; D
i . 61    2.5  .    8.12 0  ; 4 B
i . 61.03 2.5  .    9.03 .5  ; C
i . 61.5  2.5  .    9.07 .5
i . 61    3.06 .    7.12 1  ; D
i . 62    2.5  .    9.02 0  ; 5 B
i . 62.03 2.5  .    9.05 .5  ; C
i . 62.5  2.5  .    9.07 .5  ; C
i . 62.06 2.5  .    8.07 1  ; D
i . 63    2.5  .    6.06 .25  ; 6 A
i . 63.03 2.5  5000 7.06 .75  ; A
i . 63.06 2.5  >    9.03 0  ; B
i . 63.09 2.5  >    9.06 .5  ; C
i . 63.12 2.5  >    8.03 1  ; D
i . 63.5  2.5  >    9.08 .5  ; C

i 1 64    2.5 > 6.07 .25  ; 1 A
i . 64.03 2.5 > 7.07 .75  ; A
i . 64.06 2.5 > 8.07 1  ; D
i . 64.09 2.5 > 9.03 0  ; B
i . 64.12 2.5 > 9.07 .5  ; C

i . 65    2.5  >    8.11 0  ; 2 B
i . 65.5  2.5  >    9.07 .5  ; C
i . 65.03 2.5  >    7.11 1  ; D
i . 66    2.5  >    9.02 0  ; 3 B
i . 66.03 2.5  >    9.05 .5  ; C
i . 66.5  2.5  >    9.07 .5  ; C
i . 66.06 2.5  >    8.02 1  ; D
i . 67    2.5  >    8.12 0  ; 4 B
i . 67.03 2.5  >    9.03 .5  ; C
i . 67.5  2.5  >    9.07 .5
i . 67    3.06 >    7.12 1  ; D
i . 68    2.5  >    9.02 0  ; 5 B
i . 68.03 2.5  >    9.05 .5  ; C
i . 68.5  2.5  4000 9.07 .5  ; C
i . 68.06 2.5  .    8.07 1  ; D
i . 69    2.5  .    6.06 .25  ; 6 A
i . 69.03 2.5  .    7.06 .75  ; A
i . 69.06 2.5  .    9.03 0  ; B
i . 69.09 2.5  .    9.06 .5  ; C
i . 69.12 2.5  .    8.03 1  ; D
i . 69.5  2.5  .    9.08 .5  ; C

i 1 70    5    4000 6.07 .25  ; 1 A
i . 70.03 5    .    7.07 .75  ; A
i . 70.06 2.5  .    8.07 1  ; D
i . 70.09 2.5  .    9.03 0  ; B
i . 70.12 2.5  .    9.07 .5  ; C
i . 71    2.5  .    8.11 0  ; 2 B
i . 71.5  2.5  .    9.07 .5  ; C
i . 71.03 2.5  .    7.11 1  ; D
i . 72    2.5  .    9.02 0  ; 3 B
i . 72.03 2.5  .    9.05 .5  ; C
i . 72.5  2.5  .    9.07 .5  ; C
i . 72.06 2.5  .    8.02 1  ; D
i . 73    2.5  .    8.12 0  ; 4 B
i . 73.03 2.5  .    9.03 .5  ; C
i . 73.5  2.5  .    9.07 .5
i . 73    3.06 .    7.12 1  ; D
i . 74    2.5  .    9.02 0  ; 5 B
i . 74.03 2.5  .    9.05 .5  ; C
i . 74.5  2.5  .    9.07 .5  ; C
i . 74.06 2.5  .    8.07 1  ; D
i . 75    2.5  .    6.06 .25  ; 6 A
i . 75.03 2.5  .    7.06 .75  ; A
i . 75.06 2.5  .    9.03 0  ; B
i . 75.09 2.5  .    9.06 .5  ; C
i . 75.12 2.5  .    8.03 1  ; D
i . 75.5  2.5  .    9.08 .5  ; C

i 1 76    2.5 . 6.07 .25  ; 1 A
i . 76.03 2.5 . 7.07 .75  ; A
i . 76.06 2.5 . 8.07 1  ; D
i . 76.09 2.5 . 9.03 0  ; B
i . 76.12 2.5 . 9.07 .5  ; C

i . 77    2.5  . 8.11 0  ; 2 B
i . 77.5  2.5  > 9.07 .5  ; C
i . 77.03 2.5  . 7.11 1  ; D
i . 78    2.5  . 9.02 0  ; 3 B
i . 78.03 2.5  . 9.05 .5  ; C
i . 78.5  2.5  . 9.07 .5  ; C
i . 78.06 2.5  . 8.02 1  ; D
i . 79    2.5  . 8.12 0  ; 4 B
i . 79.03 2.5  . 9.03 .5  ; C
i . 79.5  2.5  . 9.07 .5
i . 79    3.06 . 7.12 1  ; D
i . 80    2.5  . 9.02 0  ; 5 B
i . 80.03 2.5  . 9.05 .5  ; C
i . 80.5  2.5  . 9.07 .5  ; C
i . 80.06 2.5  . 8.07 1  ; D
i . 81    2.5  . 6.06 .25  ; 6 A
i . 81.03 2.5  . 7.06 .75  ; A
i . 81.06 2.5  . 9.03 0  ; B
i . 81.09 2.5  . 9.06 .5  ; C
i . 81.12 2.5  . 8.03 1  ; D
i . 81.5  2.5  . 9.08 .5  ; C

i 1 82    2.5 500 6.07 .25  ; 1 A
i . 82.03 2.5 .   7.07 .75  ; A
i . 82.06 2.5 .   8.07 1  ; D
i . 82.09 2.5 .   9.03 0  ; B
i . 82.12 2.5 .   9.07 .5  ; C

; Section 2

; drone
; drone start dur amp frq
i 2     85    40  3   100

; scanned pad
; scan start dur amp frq
i 7    115   15  5   15

b 95  ; resets clock (makes math easier)

;  ins   strt    dur     rvbtime  rvbreturn reverb for angry drone
i 98 0 55 1.5 .3

; Wash
; wash start dur amp frq
i 3    0     8   .2  7.08
i .    .3    .   .   8.08
i .    .7    6   .   9.075

i . 5   16 .1 7.025
i . 5.4 .  .  8.03
i . 5.7 12 .  9.07

i . 16    8 .2 7.08
i . 16.05 . .  8.08
i . 16.06 . .  9.04

i . 17.5  8 .2 7.10
i . 17.54 . .  8.10
i . 17.56 . .  10.03

i . 19    8 .2 7.11
i . 19.05 . .  8.11
i . 19.07 . .  9.02

i . 34 8 .5 7.08

i . 36.5 5 . 7.093
i . 37.5 5 . 7.06
i . 38   5 . 8.06

b 96  ; resets clock (minor adjustment)

i . 44    5 . 7.08
i . 45    5 . 7.093
i . 45.45 5 . 8.09
i . 46    5 . 7.06
i . 46.5  5 . 8.06

i . 48.5 5  . 7.093
i . 49.5 5  . 7.06
i . 50   5  . 8.06
i . 52   16 . 7.06

b 98  ; resets clock (minor adjustment)

; low bell
; l bell start  dur  amp  frq
i 4 60 20 500 7.11
i . 65 20 500 7.11
i . 70 .  >   .
i . 75 .  .   .
i . 80 .  .   .
i . 85 20 200 .

b 95  ; resets clock (minor adjustment)

; Melodic Bell
; bell start dur amp  frq  pan
i 1    4.9   5   3000 8.07 1
i .    4.95  .   .    7.07 0
i .    6     .   .    8.05 1
i .    6.01  .   .    7.08 0

i . 12.5  . . 8.09   0
i . 12.55 . . 7.09   1
i . 13.5  . . 8.08   0
i . 13.54 . . 7.10   1
i . 14.5  . . 8.077  0
i . 14.45 . . 7.102  1
i . 15.55 . . 8.075  0
i . 15.5  . . 7.105  1
i . 16.54 . . 8.0748 0
i . 16.5  . . 7.1053 1

i . 26    . 3000 8.09  0
i . 26.05 . >    7.09  1
i . 27    . .    8.08  0
i . 27.04 . .    7.10  1
i . 28.01 . .    8.077 0
i . 28.06 . .    7.102 1
i . 29    . .    8.075 0
i . 29.04 . .    7.105 1
i . 30    . .    8.07  0
i . 30.05 . .    7.11  1
i . 30.5  . 5000 9.07  0
i . 30.5  . .    9.11  1
i . 31    . >    8.065 0
i . 31.05 . .    7.115 1
i . 32    . .    8.08  0
i . 32.02 . 3000 7.10  1
i . 33    . .    8.09  0
i . 33.01 . .    7.09  1
i . 34    . .    8.10  0
i . 34.05 . .    7.08  1
i . 35    . .    8.11  0
i . 35    . .    7.07  1

b 96  ; resets clock (minor adjustment)

i . 39    . .    8.07  0
i . 39.05 . .    7.11  1
i . 39.5  . 5000 9.07  0
i . 39.5  . .    9.11  1
i . 40    . 3000 8.065 0
i . 40.05 . .    7.115 1
i . 41    . .    8.08  0
i . 41.02 . .    7.10  1
i . 42    . .    8.09  0
i . 42.01 . .    7.09  1
i . 43    . .    8.07  0
i . 43.05 . .    7.11  1
i . 43.5  . 5000 9.07  0
i . 43.51 . .    9.11  1
i . 44    . 3000 8.07  0
i . 44.05 . .    7.11  1
i . 45    . .    8.08  0
i . 45.02 . .    7.10  1
i . 45.5  . 5000 9.07  0
i . 45.51 . .    9.11  1
i . 46    . 3000 8.065 0
i . 46.05 . .    7.115 1
i . 47    . .    8.08  0
i . 47.02 . .    7.10  1
i . 48    . .    8.09  0
i . 48.01 . .    7.09  1
i . 48.5  . 5000 9.069 0
i . 48.51 . .    9.109 1

i . 51    . 3000 8.08 0
i . 51.02 . .    7.10 1
i . 51.5  . 5000 9.07 0
i . 51.51 . .    9.11 1

i . 52     2.5 1000 8.07   1
i . 52.015 2.5 1000 8.072  0
i . 52.03  2.5 4000 9.05   .5
i . 52.99  2.5 1000 8.07   1
i . 53     2.5 1000 8.069  0
i . 53.02  2.5 4000 9.03   .5
i . 53.5   2.5 8000 9.07   .5
i . 53.98  2.5 1000 8.07   1
i . 53.99  2.5 1000 8.0699 0
i . 54     2.5 4000 9.05   .5
i . 55     2.5 1000 8.07   1
i . 49.99  2.5 1000 8.07   0
i . 55.01  2.5 4000 9.06   .5
i . 55.5   2.5 4000 9.08   .5
i . 56.12  4   4000 9.07   .5
i . 56.17  4   4000 9.03   1
i . 56.21  4   4000 8.07   0

b 95  ; resets clock (minor adjustment)

; Angry Drone
; drone start dur amp frq harmgain
i 6     23    .25 .8  350 1
i 6     35    .5  .8  350 1
i .     35.5  .3  .7  300 1
i .     38    .4  .6  290 1
i .     38.2  .2  .6  240 1

b 96  ; resets clock (minor adjustment)

i . 50 .4 .9 350 1

; Section 3

b 155.7  ; resets clock

;  ins   strt    dur     rvbtime  rvbreturn reverb for angry drone
i 98 24 40 3 .3

; Angry Drone
; drone start dur amp frq  harmgain
i 6     27    5   .5  350  1  ; 182.7
i .     28.1  5   .5  350  1
i .     29    5   .4  450  1
i .     29.9  5   .3  450  1
i .     30    5   .3  500  1
i .     31    5   .4  600  1
i 6     32    5   .4  350  1
i .     33.1  5   .   350  1
i .     34    5   .5  450  1
i .     34.9  5   .5  450  1
i .     35    5   .5  500  1
i .     36    5   .4  600  1
i 6     37    5   .4  350  1
i .     38.1  5   .4  350  1
i .     39    5   .5  450  1
i .     39.9  5   .5  450  1
i .     40    5   .4  500  1
i .     41    5   .35 600  1
i 6     42    5   .4  650  1
i .     43.1  5   .5  350  1
i .     44    5   .4  750  1
i .     44.9  5   .5  400  1
i .     45    5   .4  850  1
i .     46    5   .4  450  1
i 6     47    5   .5  950  1
i .     48.1  5   .5  450  1
i .     49    5   .4  1000 1
i .     49.9  5   .4  350  1
i .     50    5   .45 1200 1
i .     51    5   .4  250  1

; scanned pad
; scan start dur amp frq
i 7    32    29  87  30

; Wash
; wash start dur amp frq
i 3    52    15  .4  7.08

; low bell
; l bell start  dur  amp  frq
i 4 60 15 350 7.11
</CsScore>
</CsoundSynthesizer>
