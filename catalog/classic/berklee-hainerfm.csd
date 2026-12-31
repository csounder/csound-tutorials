<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-hainerfm.csd: FM Beyond All Limits
; Greg Hainer. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

; P-FIELD VALUES
; P1 = INSTRUMENT #
; P2 = START TIME
; P3 = DURATION
; P4 = BASE FREQUENCY IN OCTAVE POINT PITCH CLASS
; P5 = CARRIER AMPLITUDE FUNCTION #
; P6 = MAXIMUM CARRIER AMPLITUDE
; P7 = CARRIER FREQUENCY FUNCTION #
; P8 = AMOUNT OF CARRIER FREQUENCY DEVIATION (.??? TO 1)
; P9 = MODULATOR FREQUENCY FUNCTION #
; P10 = AMOUNT OF MODULATOR FREQUENCY DEVIATION (.??? TO 1)
; P11 = MODULATION INDEX FUNCTION #
; P12 = AMOUNT OF MODULATION INDEX DEVIATION (.??? TO 1)

ibasefreq =         cpspch(p4)                 ; DESIRED PITCH IN HZ
icaramp   =         ampdb(p6)                  ; CONVERTS DB TO LINEAR AMP
idur      =         1/p3                       ; ONE CYCLE PER DURATION OF NOTE

kcarampenv oscil     icaramp, idur, p5         ; AMP ENVELOPE FOR THE CARRIER
kcarfreqenv oscil     (p8*icaramp), idur, p7   ; ENVELOPE FOR CARRIER FREQUENCY
kmodfreqenv oscil     (p10*icaramp), idur, p9  ; ENVELOPE FOR MODULATOR FREQUENCY
kindexenv oscil     (p12*icaramp), idur, p11   ; ENVELOPE FOR MODULATION INDEX

afmleft   foscili   icaramp, ibasefreq*.995, kcarfreqenv, kmodfreqenv, kindexenv, 1
afmright  foscili   icaramp, ibasefreq*1.005, kcarfreqenv, kmodfreqenv, kindexenv, 1

          outs ((afmleft*.7)/14895)*0.168, ((afmright*.7)/14895)*0.168

          endin
</CsInstruments>
<CsScore>
; SINE WAVE
f 1 0 8192 10 1
; SAWTOOTH
f 2 0 512 10 1 .5 .3 .25 .2 .167 .14 .125 .111
; SQUARE
f 3 0 512 10 1 0 .3 0 .2 0 .14 0 .111
; PULSE
f 4 0 512 10 1 1 1 1 .7 .5 .3 .1
; EVERYTHING
f 5 0.0 512 7 1 512 1
; ADSR Trumpet Envelope - fig 1.11
f 6 0 513 7 0 85.33 1 85.33 .75 85.33 .65 170.66 .50 85.33 0
; AR Woodwind Envelope for Carrier - fig 1.12
f 7 0 513 7 0 100 1 392 .9 20 0
; Gated woodwind envelope for modulator - fig 1.13
f 8 0 513 7 0 100 1 412 1
; Exponential decaying envelope for bell-like timbres.
f 9 0 513 5 1 512 .001
; Modification of exponential envelope for drumlike sounds
f 10 0 513 5 .7 16 .8 48 1 64 .8 128 .2 256 .001
; MODULATOR ENVELOPE FOR WOOD-DRUM SOUNDS
f 11 0 513 7 0 12 1 52 0 460 0
; LINEAR RISE
f 12 0.0 513 7 0 513 1
; LINEAR FALL
f 13 0.0 513 7 1 513 0
; RISE THEN FALL
f 14 0.0 513 7 0 256 1 256 0 1 0
; FALL THEN RISE
f 15 0.0 513 7 1 256 0 256 1 1 1
; EXPONENTIAL RISE
f 16 0.0 513 5 .001 513 1
; EXPONENTIAL RISE AND DECAY
f 17 0 2049 5 .1 32 1 480 .01
; Quarter sine wave in 128 locs + extended guard point
f 18 0 1025 9 .25 1 0
; QUARTER COSINE
f 19 0 1025 9 .25 1 90
; ALL OVER THE PLACE #1
f 20 0.0 513 5 .001 52 .85 51 .43 51 .36 51 .88 52 .12 51 .53 51 .38 52 .97 51 .04 51 1
; ALL OVER THE PLACE #2
f 21 0.0 513 7 .5 63 .95 50 0 50 .3 50 .85 50 .80 50 .03 50 1 50 .12 50 .10 50 .5
; ALL OVER THE PLACE #3
f 22 0.0 513 7 .5 63 .95 50 .02 50 .3 50 .85 50 .80 50 .06 50 .98 50 .03 50 .10 50 .5

; P-FIELD VALUES
; P1 = INSTRUMENT #
; P2 = START TIME
; P3 = DURATION
; P4 = base frequency in octave point pitch class
; P5 = CARRIER AMPLITUDE FUNCTION #
; P6 = MAXIMUM CARRIER AMPLITUDE
; P7 = CARRIER FREQUENCY FUNCTION #
; P8 = amount of carrier frequency deviation (.??? to 1)
; P9 = MODULATOR FREQUENCY FUNCTION #
; P10 = amount of modulator frequency deviation (.??? to 1)
; P11 = MODULATION INDEX FUNCTION #
; P12 = amount of modulation index deviation (.??? to 1)

; P1   p2      p3  p4      p5  p6    p7       p8       p9    p10   p11   p12

; 1/4 SINE RISE RAW
i 1 0 10 6.00 5 85 5 .00005 18 .0001 16 .001  ; 1
s
i 1 0 2.5 11.00 9 85 7 .0007 5 .0007 19 .0002  ; 2&6
s
i 1 0 5 9.00 9 85 7 .0007 5 .002 19 .00001  ; 3
s
i 1 0 16 11.00 9 85 7 .0007 5 .0007 19 .00001  ; 4
s
; R2-D2
i 1 0 11 7.00 5 85 20 .7 18 .0007 4 .0006  ; 5
s
i 1 0 2.5 11.00 9 85 7 .0007 5 .0007 19 .0002  ; 2&6
s

; BLEEPS
i 1 0 .25 7.00 9 85 7 .0007 5 .0007 19 .00001  ; 7
f 0 .6 1
s
i 1 0 .25 10.00 9 85 7 .0007 5 .0007 19 .000012  ; 7
f 0 .6 1
s
i 1 0 .25 11.00 9 85 7 .0007 5 .0007 19 .000015  ; 7
f 0 .6 1
s
i 1 0 .25 9.00 9 85 7 .0007 5 .0007 19 .000017  ; 7
f 0 .62 1
s
i 1 0 .25 7.00 9 85 7 .0007 5 .0007 19 .00002  ; 7
f 0 .59 1
s
i 1 0 .25 10.00 9 85 7 .0007 5 .0007 19 .000024  ; 7
f 0 .60 1
s
i 1 0 .25 11.00 9 85 7 .0007 5 .0007 19 .000027  ; 7
f 0 .61 1
s

i 1 0 5 10.00 9 85 7 .0007 5 .005 19 .00001  ; 8
s
i 1 0 6 8.00 19 85 5 .00005 9 .0008 9 .001  ; 9
; DETUNE AND FALL
i 1 6 28 2.00 12 85 7 .0007 5 .0007 19 .0007  ; 10
s

e
</CsScore>
</CsoundSynthesizer>
