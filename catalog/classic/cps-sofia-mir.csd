<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-sofia-mir.csd: Echoes from Mir
; Sal Sofia. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Echoes from Mir.orc
; "Echoes from Mir" (the Space Station) by Sal Sofia (c.) 1998
; FM Instrument by John M. Chowning
; FM Orchestra Coded and Compiled by Dr. Richard Boulanger
; HEADER

; INITIALIZATION

ga1       init      0
ga2       init      0
garvb     init      0
gadel     init      0
gaout     init      0
; < INSTR 1 >

          instr     1
; p4  =  AMPLITUDE OF OUTPUT WAVE
; p5  =  CARRIER FREQUENCY IN Hz
; p6  =  MODULATING FREQUENCY IN Hz
; p7  =  MODULATION INDEX 1
; p8  =   MODULATION INDEX 2
; p9  =   CARRIER ENVELOPE FUNCTION
; p10 =   MODULATOR ENVELOPE FUNCTION
; p11  =   ATTACK
; p12  =   ibalance

i1        =         1/p3                ; ONE CYCLE PER DURATION OF NOTE
i2        =         p7*p6               ; CALCULATES DEVIATION FOR INDEX 1
i3        =         (p8-p7)*p6          ; CALCULATES DEVIATION FOR INDEX 2

ibalance  =         p12                 ; PANNING:1=LEFT,0.5=CENTER,0=RIGHT.
adetun    oscili    1, p5*1.0068, 1     ; DETUNED FREQ. CENTS (11.7641)

ampcar    oscili    p4/1.7, i1, p9      ; AMPLITUDE ENVELOPE FOR THE CARRIER
ampmod    oscili    i3, i1, p10         ; AMPLITUDE ENVELOPE FOR THE MODULATOR

amod      oscili    ampmod+i2, p6, 1    ; MODULATING OSCILLATOR
asig      oscili    ampcar, p5+amod, 1  ; CARRIER OSCILLATOR

attack    linen     1, p11, p3, 0
anoclick  expseg    0.00001, 0.05, 1, p3-0.1, 1, 0.05, 0.00001

aout      =         anoclick+adetun
          outs      (asig*aout*attack*anoclick*ibalance)/38551, (asig*aout*attack*anoclick*(1-ibalance))/38551
ga1       =         ga1+(aout+asig+anoclick+attack)
gadel     =         (aout+asig+anoclick+attack)
garvb     =         (aout+asig+anoclick+attack)
          endin

; < INSTR 2 >

          instr     2
; p4  =   AMPLITUDE OF OUTPUT WAVE
; p5  =   CARRIER FREQUENCY IN Hz
; p6  =   MODULATING FREQUENCY IN Hz
; p7  =  MODULATION INDEX 1
; p8  =   MODULATION INDEX 2
; p9  =   CARRIER ENVELOPE FUNCTION   l
; p10  =   MODULATOR ENVELOPE FUNCTION
; p11  =   ATTACK
; p12  =   ibalance

i1        =         10/p3               ; ONE CYCLE PER DURATION OF NOTE
i2        =         p7*p6               ; CALCULATES DEVIATION FOR INDEX 1
i3        =         (p8-p7)*p6          ; CALCULATES DEVIATION FOR INDEX 2

ibalance  =         p12

adetun    oscili    1, p5*1.0068, 1     ; DETUNE
ahum2     oscili    1, p5/1.34, 1       ; PERFECT 5TH. BELOW p5
aprime    oscili    1, p5*2, 1
apart1    oscili    1, p5*2.7, 1
apart2    oscili    1, p5*5.2, 1
apart3    oscili    1, p5*8.4, 1
apart4    oscili    1, p5*12.2, 1

ampcar    oscili    p4/1.7, i1, p9      ; AMPLITUDE ENVELOPE FOR THE CARRIER
ampmod    oscili    i3, i1, p10         ; AMPLITUDE ENVELOPE FOR THE MODULATOR

amod      oscili    ampmod+i2, p6, 1    ; MODULATING OSCILLATOR
asig      oscili    ampcar, p5+amod, 1  ; CARRIER OSCILLATOR

attack    linen     1, p11, p3, 0
anoclick  expseg    0.00001, 0.05, 1, p3-0.1, 1, 0.05, 0.00001

aout      =         anoclick+adetun+ahum2+aprime+apart1+apart2+apart3+apart4
          outs      (asig*attack*anoclick*aout*ibalance)/38551, (asig*attack*anoclick*aout*(1-ibalance))/38551
gadel     =         (asig+attack+aout+anoclick)
garvb     =         (asig+attack+aout+anoclick)
          endin

; < INSTR 3 >

          instr     3
; p4   =   AMPLITUDE OF OUTPUT WAVE
; p5   =   CARRIER FREQUENCY IN Hz
; p6   =   MODULATING FREQUENCY IN Hz
; p7   =   MODULATION INDEX 1
; p8  =   MODULATION INDEX 2
; p9   =   CARRIER ENVELOPE FUNCTION   l
; p10  =   MODULATOR ENVELOPE FUNCTION
; p11  =   ATTACK
; p12  =   ibalance

i1        =         1/p3                ; ONE CYCLE PER DURATION OF NOTE
i2        =         p7*p6               ; CALCULATES DEVIATION FOR INDEX 1
i3        =         (p8-p7)*p6          ; CALCULATES DEVIATION FOR INDEX 2

adetun    oscili    1, p5*1.0068, 1     ; DETUNE
ahum2     oscili    1, p5/1.34, 1       ; PERFECT 5TH. BELOW p5
aprime    oscili    1, p5*2, 1
apart1    oscili    1, p5*2.7, 1
apart2    oscili    1, p5*5.2, 1
apart3    oscili    1, p5*8.4, 1
apart4    oscili    1, p5*12.2, 1

ampcar    oscili    p4/1.9, i1, p9      ; AMPLITUDE ENVELOPE FOR THE CARRIER
ampmod    oscili    i3, i1, p10         ; AMPLITUDE ENVELOPE FOR THE MODULATOR

amod      oscili    ampmod+i2, p6, 1    ; MODULATING OSCILLATOR
asig      oscili    ampcar, p5+amod, 1  ; CARRIER OSCILLATOR

ahum3     oscili    ampcar, p5/1.34+amod, 1
a5        oscili    ahum3, p5+amod, 1
a6        oscili    a5, p5+ahum3, 1

ibalance  =         p12
attack    linen     1, p11, p3, 0
anoclick  expseg    0.00001, 0.05, 1, p3-0.1, 1, 0.05, 0.00001

aout      =         anoclick+a6+adetun+ahum2+aprime+apart1+apart2+apart3+apart4
          outs      (attack*aout*anoclick*ibalance)/38551, (attack*aout*anoclick*(1-ibalance))/38551
ga1       =         (asig+attack+aout+anoclick)/1.5
ga2       =         ga2+(asig+attack+aout+anoclick)
gadel     =         gadel+(asig+attack+aout+anoclick)*p13
garvb     =         garvb+(asig+attack+aout+anoclick)*p14
          endin

; < INSTR 4 >

          instr     4
; p4   =   AMPLITUDE OF OUTPUT WAVE
; p5   =   CARRIER FREQUENCY IN Hz
; p6   =   MODULATING FREQUENCY IN Hz
; p7   =   MODULATION INDEX 1
; p8   =   MODULATION INDEX 2
; p9   =   CARRIER ENVELOPE FUNCTION
; p10  =   MODULATOR ENVELOPE FUNCTION
; p11  =   ATTACK
; p12  =   ibalance
; p13  =   DELAY SEND FACTOR
; p14  =   REVERB SEND FACTOR

i1        =         1/p3                ; ONE CYCLE PER DURATION OF NOTE
i2        =         p7*p6               ; CALCULATES DEVIATION FOR INDEX 1
i3        =         (p8-p7)*p6          ; CALCULATES DEVIATION FOR INDEX 2

ibalance  =         p12                 ; PANNING:1=LEFT,0.5=CENTER,0=RIGHT.
adetun    oscili    1, p5*1.0068, 1     ; DETUNED FREQ. CENTS (11.7641)

ampcar    oscili    p4*2, i1, p9        ; AMPLITUDE ENVELOPE FOR THE CARRIER
ampmod    oscili    i3, i1, p10         ; AMPLITUDE ENVELOPE FOR THE MODULATOR

amod      oscili    ampmod+i2, p6, 1    ; MODULATING OSCILLATOR
asig      oscili    ampcar, p5+amod, 1  ; CARRIER OSCILLATOR

attack    linen     1, p11, p3, 0
anoclick  expseg    0.00001, 0.05, 1, p3-0.1, 1, 0.05, 0.00001

amix      =         adetun+attack+anoclick
          outs      (asig*adetun*attack*anoclick*ibalance)/38551, (asig*adetun*attack*anoclick*(1-ibalance))/38551
gadel     =         (gadel/2)+(asig*p13)
garvb     =         (garvb/2)+(asig*p14)
          endin

; < INSTR 5 >

          instr     5
; p4   =   AMPLITUDE OF OUTPUT WAVE
; p5   =   CARRIER FREQUENCY IN Hz
; p6   =   MODULATING FREQUENCY IN Hz
; p7   =   MODULATION INDEX 1
; p8   =   MODULATION INDEX 2
; p9   =   CARRIER ENVELOPE FUNCTION
; p10  =   MODULATOR ENVELOPE FUNCTION
; p11  =   ATTACK
; p12  =   ibalance
; p13  =   DELAY SEND FACTOR
; p14  =   REVERB SEND FACTOR

i1        =         1/p3                ; ONE CYCLE PER DURATION OF NOTE
i2        =         p7*p6               ; CALCULATES DEVIATION FOR INDEX 1
i3        =         (p8-p7)*p6          ; CALCULATES DEVIATION FOR INDEX 2

ibalance  =         p12                 ; PANNING:1=LEFT,0.5=CENTER,0=RIGHT.
ahum      oscili    1, .34*p5, 1        ; ONE OCTAVE AND PERFECT 5TH BELOW p5.
aprime    oscili    1, p5, 1
aperf5    oscili    1, p5*1.49, 1       ; PERFECT 5TH. UP FROM p5 (IN MICROT.)

ampcar    oscili    p4*2, i1, p9        ; AMPLITUDE ENVELOPE FOR THE CARRIER
ampmod    oscili    i3, i1, p10         ; AMPLITUDE ENVELOPE FOR THE MODULATOR

amod      oscili    ampmod+i2, p6, 1    ; MODULATING OSCILLATOR
asig      oscili    ampcar, p5+amod, 1  ; CARRIER OSCILLATOR

attack    linen     1, p11, p3, 0
anoclick  expseg    0.00001, 0.05, 1, p3-0.1, 1, 0.05, 0.00001

amix      =         anoclick+attack+ahum+aprime+aperf5
          outs      (asig*amix*anoclick*attack*ibalance)/38551, (asig*amix*anoclick*attack*(1-ibalance))/38551
gadel     =         gadel+((amix+asig+ahum+aperf5+anoclick+attack)*p13)
garvb     =         garvb+((amix+asig+ahum+aperf5+anoclick+attack)*p14)
          endin

; < INSTR 6 >

          instr     6
; p4   =   AMPLITUDE OF OUTPUT WAVE
; p5   =   CARRIER FREQUENCY IN Hz
; p6   =   MODULATING FREQUENCY IN Hz
; p7   =   MODULATION INDEX 1
; p8   =   MODULATION INDEX 2
; p9   =   CARRIER ENVELOPE FUNCTION
; p10  =   MODULATOR ENVELOPE FUNCTION
; p11  =   ATTACK
; p12  =   ibalance

i1        =         1 / p3              ; ONE CYCLE PER DURATION OF NOTE
i2        =         p7 * p6             ; CALCULATES DEVIATION FOR INDEX 1
i3        =         (p8 - p7) * p6      ; CALCULATES DEVIATION FOR INDEX 2

ibalance  =         p12

adetun    oscili    1, p5 * 1.0068, 1   ; DETUNE(~11.7641 CENTS)
ahum2     oscili    1, p5 / 1.34, 1     ; PERFECT 5th. BELOW p5
aprime    oscili    1, p5 * 2, 1

ampcar    oscili    p4 * 2, i1, p9      ; AMPLITUDE ENVELOPE FOR THE CARRIER
ampmod    oscili    i3, i1, p10         ; AMPLITUDE ENVELOPE FOR THE MODULATOR

amod      oscili    ampmod + i2, p6, 1  ; MODULATING OSCILLATOR
asig      oscili    ampcar, p5 + amod, 1 ; CARRIER OSCILLATOR

attack    linen     1, p11, p3, 0
anoclick  expseg    0.00001, 0.05, 1, p3 - 0.1, 1, 0.05, 0.00001
amix      =         adetun + ahum2 + aprime + attack + anoclick
          outs      (amix * attack * anoclick * ibalance)/38551, (amix * attack * anoclick * (1-ibalance))/38551
gadel     =         gadel + (amix + asig + anoclick + attack) * p13
garvb     =         garvb + (amix + asig + anoclick + attack) * p14
          endin

; < INSTR 7 >

          instr     7
; p4   =  AMPLITUDE OF OUTPUT WAVE
; p5   =   CARRIER FREQUENCY IN Hz
; p6  =  MODULATING FREQUENCY IN Hz
; p7   =   MODULATION INDEX 1
; p8   =   MODULATION INDEX 2
; p9   =   CARRIER ENVELOPE FUNCTION
; p10  =   MODULATOR ENVELOPE FUNCTION
; p11  =   ATTACK
; p12  =   ibalance
; p13  =  IRELEASE

i1        =         1 / p3              ; ONE CYCLE PER DURATION OF NOTE
i2        =         p7 * p6             ; CALCULATES DEVIATION FOR INDEX 1
i3        =         (p8 - p7) * p6      ; CALCULATES DEVIATION FOR INDEX 2

ibalance  =         p12
irelease  =         p13

adetun    oscili    1, p5 * 1.0068, 1   ; DETUNED FREQ. CENTS (11.7641)

ampcar    oscili    p4 / 1.8, i1, p9    ; AMPLITUDE ENVELOPE FOR THE CARRIER
ampmod    oscili    i3, i1, p10         ; AMPLITUDE ENVELOPE FOR THE MODULATOR
amod      oscili    ampmod + i2, p6, 1  ; MODULATING OSCILLATOR
asig1     oscili    ampcar, p5 + amod, 1 ; CARRIER OSCILLATOR

attack    linen     1, p11, p3, 0
anoclick  expseg    0.00001, 0.05, 1, p3 - 0.1, 1, 0.05, 0.00001

a1        linseg    0.01, p3 / 2, 50, p3 / 2, 0.01
k1        line      100, p3, 10000
asig2     grain     k1, 3000, a1, 4000, 2013, .01, 10, 5, .01

amix      =         (asig1 + adetun) / 2
          outs      (amix * anoclick * ibalance)/38551, (amix * anoclick * (1-ibalance))/38551
; gadel  =  (amix + attack + irelease + anoclick) * p14
; garvb  =  (amix + attack + irelease + anoclick) * p15
; gaout  =   asig2 * 2

ga1       =         ga1 + (amix + attack + irelease + anoclick)
gadel     =         gadel +  (amix + attack + irelease + anoclick)
gaout     =         gaout + (asig2 * 2)
          endin

; < INSTR 8 >

          instr     8
; p4   =   AMPLITUDE OF OUTPUT WAVE
; p5   =   CARRIER FREQUENCY IN Hz
; p6   =   MODULATING FREQUENCY IN Hz
; p7   =   MODULATION INDEX 1
; p8   =   MODULATION INDEX 2
; p9   =   CARRIER ENVELOPE FUNCTION   l
; p10  =   MODULATOR ENVELOPE FUNCTION
; p11  =   ATTACK
; p12  =   ibalance
; p13  =   arelease

i1        =         10 / p3             ; ONE CYCLE PER DURATION OF NOTE
i2        =         p7 * p6             ; CALCULATES DEVIATION FOR INDEX 1
i3        =         (p8 - p7) * p6      ; CALCULATES DEVIATION FOR INDEX 2

ibalance  =         p12
arelease  =         p13

adetun    oscili    1, p5 * 1.0068, 1   ; DETUNE
ahum2     oscili    1, p5 / 1.34, 1     ; PERFECT 5th. BELOW p5
aprime    oscili    1, p5 * 2, 1
apart1    oscili    1, p5 * 2.7, 1
apart2    oscili    1, p5 * 5.2, 1
apart3    oscili    1, p5 * 8.4, 1
apart4    oscili    1, p5 * 12.2, 1

ampcar    oscili    p4 / 2, i1, p9      ; AMPLITUDE ENVELOPE FOR THE CARRIER
ampmod    oscili    i3, i1, p10         ; AMPLITUDE ENVELOPE FOR THE MODULATOR

amod      oscili    ampmod + i2, p6, 1  ; MODULATING OSCILLATOR
asig      oscili    ampcar, p5 + amod, 1 ; CARRIER OSCILLATOR

attack    linen     1, p11, p3, 0
anoclick  expseg    0.00001, 0.05, 1, p3 - 0.1, 1, 0.05, 0.00001

; amix  =    adetun + ahum2 + aprime + apart1 + apart2 + apart3 + apart4
; outs   asig * attack * anoclick * amix * ibalance, asig * attack * anoclick * amix * (1-ibalance)
; gadel   =   (asig + attack + amix + anoclick) * p14
; garvb   =   (asig + attack + amix + anoclick) * p15

amix      =         adetun + ahum2 + aprime + apart1 + apart2 + apart3 + apart4
          outs      (asig * attack * anoclick * amix * ibalance)/38551, (asig * attack * anoclick * amix * (1-ibalance))/38551
ga1       =         ga1 + (asig + attack + amix + anoclick)
gadel     =         gadel + (asig + attack + amix + anoclick)
          endin

; < INSTR 9 >

          instr     9
; p4   =   AMPLITUDE OF OUTPUT WAVE
; p5   =   CARRIER FREQUENCY IN Hz
; p6   =   MODULATING FREQUENCY IN Hz
; p7   =   MODULATION INDEX 1
; p8   =   MODULATION INDEX 2
; p9   =   CARRIER ENVELOPE FUNCTION l
; p10  =   MODULATOR ENVELOPE FUNCTION
; p11  =   ATTACK
; p12  =   ibalance

i1        =         1 / p3              ; ONE CYCLE PER DURATION OF NOTE
i2        =         p7 * p6             ; CALCULATES DEVIATION FOR INDEX 1
i3        =         (p8 - p7) * p6      ; CALCULATES DEVIATION FOR INDEX 2

ibalance  =         p12
irelease  =         p13

adetun    oscili    1, p5 *  1.0068, 1  ; DETUNE
ahum2     oscili    1, p5 /  1.34, 1    ; PERFECT 5th. BELOW p5
aprime    oscili    1, p5 *  2, 1
apart1    oscili    1, p5 *  2.7, 1
apart2    oscili    1, p5 *  5.2, 1
apart3    oscili    1, p5 *  8.4, 1
apart4    oscili    1, p5 * 12.2, 1

ampcar    oscili    p4 / 2, i1, p9      ; AMPLITUDE ENVELOPE FOR THE CARRIER
ampmod    oscili    i3, i1, p10         ; AMPLITUDE ENVELOPE FOR THE MODULATOR
amod      oscili    ampmod + i2, p6, 1  ; MODULATING OSCILLATOR
asig      oscili    ampcar, p5 + amod, 1 ; CARRIER OSCILLATOR

ahum3     oscili    ampcar, p5 / 1.34 + amod, 1
a5        oscili    ahum3, p5 + amod, 1
a6        oscili    a5, p5 + ahum3, 1

attack    linen     1, p11, p3, 0
anoclick  expseg    0.00001, 0.05, 1, p3 - 0.1, 1, 0.05, 0.00001
; amix  =  anoclick + irelease + a6 + adetun + ahum2 + aprime + apart1 + apart2 + apart3 + apart4
; outs  asig * attack * amix * anoclick * ibalance, asig * attack * amix * anoclick * (1-ibalance)
; gadel  =   (asig + attack + anoclick) * p14
; garvb  =   (asig + attack + anoclick) * p15

aout      =         anoclick + a6 + adetun + ahum2 + aprime + apart1 + apart2 + apart3 + apart4
          outs      (asig + attack * aout * anoclick * ibalance)/38551, (attack * aout * anoclick * (1-ibalance))/38551
ga1       =         asig + attack + aout + anoclick
gadel     =         gadel + (asig + attack + anoclick)
          endin

; < INSTR 15 >

          instr     15
; p4   =   AMPLITUDE OF OUTPUT WAVE
; p5   =   CARRIER FREQUENCY IN Hz
; p6   =   MODULATING FREQUENCY IN Hz
; p7   =   MODULATION INDEX 1
; p8   =   MODULATION INDEX 2
; p9   =   CARRIER ENVELOPE FUNCTION
; p10  =   MODULATOR ENVELOPE FUNCTION
; p11  =   ATTACK
; p12  =   ibalance
; p13  =   DELAY SEND FACTOR
; p14  =   REVERB SEND FACTOR

i1        =         1 / p3              ; ONE CYCLE PER DURATION OF NOTE
i2        =         p7 * p6             ; CALCULATES DEVIATION FOR INDEX 1
i3        =         (p8 - p7) * p6      ; CALCULATES DEVIATION FOR INDEX 2

ibalance  =         p12
ahum      oscili    1, .34 * p5, 1      ; ONE OCTAVE AND PERFECT 5th BELOW p5.
aprime    oscili    1, p5, 1
aperf5    oscili    1, p5 * 1.49, 1     ; PERFECT 5th. UP FROM p5 (IN MICROT.)

ampcar    oscili    p4 * 2, i1, p9      ; AMPLITUDE ENVELOPE FOR THE CARRIER
ampmod    oscili    i3, i1, p10         ; AMPLITUDE ENVELOPE FOR THE MODULATOR

amod      oscili    ampmod + i2, p6, 1  ; MODULATING OSCILLATOR
asig      oscili    ampcar, p5 + amod, 1 ; CARRIER OSCILLATOR

attack    linen     1, p11, p3, 0
anoclick  expseg    0.00001, 0.05, 1, p3 - 0.1, 1, 0.05, 0.00001

amix      =         anoclick + attack + ahum + aprime + aperf5
          outs      (amix * anoclick * attack * ibalance)/38551, (amix * anoclick * attack * (1-ibalance))/38551
gadel     =         gadel + ((asig + ahum + aperf5 + anoclick + attack) * p13)
garvb     =         garvb + ((asig + ahum + aperf5 + anoclick + attack) * p14)
          endin

; < INSTR 16 >
; SOURCE CODE FROM: Professor Tom Erbe
; INSTRUMENT 16, STEREO REVERB TO INSTRUMENT 7 (asig2 grain)

          instr     16
kdist     linseg    1, p3/2, 16, p3/2, 1 ; GO >FROM 1 FOOT TO 16 FEET AWAY AND BACK
kang      phasor    8/p3                ; PAN 8 TIMES
kradang   =         kang * 6.28318      ; ANGLE (0 IS STRAIGHT AHEAD, 90 IS
; STRAIGHT TO THE RIGHT)
kdistg    =         1/kdist             ; DISTANCE DOUBLES, GAIN HALVES
kangg     =         sin(kradang)        ; GOES FROM -1 TO 1, WE NEED 0dB TO -12dB GAIN
; OR GAIN FROM 1 TO 0.25
kfbg      =         cos(kradang)        ; -1 IS REAR, 1 IS FRONT
kfront    =         kfbg * 0.75
kback     =         kfbg * 0.5

afront    reson     (gaout * kdistg), 5000, 2000, 1
aback     reson     (gaout * kdistg), 8000, 2000, 1

amix      =         (afront * kfront) + (aback * kback) + (gaout * kdistg)
kanggl    =         (1 - kangg) * 0.5   ; 1: FULL LEFT, 0: FULL RIGHT
kanggr    =         (1 + kangg) * 0.5   ; 0: FULL LEFT, 1: FULL RIGHT
alft1     =         ((kanggl * 0.75) + .25) * amix
arght1    =         ((kanggr * 0.75) + .25) * amix

alpl1     tone      alft1, 1500         ; 2 POLE FILTER FOR 12dB DROP AT 3K
alpl2     tone      alpl1, 1500
alpr1     tone      arght1, 1500        ; 2 POLE FILTER FOR 12dB DROP AT 3K
alpr2     tone      alpr1, 1500

alft2     =         (alpl2 * kanggr) + (alft1 * kanggl)
arght2    =         (alpr2 * kanggl) + (arght1 * kanggr)

anull     delayr    1
alft3     deltapi   (0.0003 + (kanggr*0.0012)) ; UP TO 1.2 MSEC DELAY +
; 3 MSEC > CONTROL RATE OF 4410
          delayw    alft2
anulr     delayr    1
arght3    deltapi   (0.0003 + (kanggl*0.0012)) ; UP TO 1.2 MSEC DELAY
          delayw    arght2

arvbl     reverb    (gaout * .125), 1   ; 1 SECOND LEFT REVERB
arvbr     reverb    (gaout * .125), .7  ; .7 SECOND RIGHT REVERB

alft4     =         alft3 + (arvbl * 0.05)
arght4    =         arght3 + (arvbr * 0.05)
          outs      alft4/38551, arght4/38551
gaout     =         0
          endin

; < INSTR 60 >
          instr     60                  ; FEMALE A FOF (FONCTIONS d'ONDE FORMANTIQUE) COMPUTER MUSIC
; DODGE AND JERSE
k1        oscili    p5 / 200, 4, 1
k2        linen     1, .1, p3, .1

a1        fof       p4, p5 + k1, 650, 0, 120, .003, .02, .007, 100, p6, p7, p3, 0, 0
a2        fof       p4 / 2.5, p5 + k1, 1100, 0, 120, .003, .02, .007, 100, p6, p7, p3, 0, 0
a3        fof       p4 / 4.4, p5 + k1, 2860, 0, 120, .003, .02, .007, 100, p6, p7, p3, 0, 0
a4        fof       p4 / 4.0, p5 + k1, 3300, 0, 120, .003, .02, .007, 100, p6, p7, p3, 0, 0
a5        fof       p4 / 8.8, p5 + k1, 4500, 0, 120, .003, .02, .007, 100, p6, p7, p3, 0, 0
a6        =         k2 * (a1 + a2 + a3 + a4 + a5)
          outs      (a6 / 2.8)/38551, (a6 / 2.8)/38551
gadel     =         gadel + (a6 / 2.3) * p8
garvb     =         garvb + (a6 / 2.3) * p9
          endin

; <  Global Reverb Instruments  >
; < INSTR 91 >

          instr     91                  ; (HIGHEST INSTR NUMBER EXECUTED LAST)
a2        reverb    ga2, 2.1            ; REVERBERATE WHATEVER IS IN ga1
          outs      a2/38551, a2/38551  ; AND OUTPUT THE RESULT
ga2       =         0                   ; EMPTY THE RECEIVER FOR THE NEXT PASS
          endin

          instr     99                  ; (HIGHEST INSTR NUMBER EXECUTED LAST)
a2        reverb    ga1, 2.1            ; REVERBERATE WHATEVER IS IN ga1
          outs      a2/38551, a2/38551  ; AND OUTPUT THE RESULT
ga1       =         0                   ; EMPTY THE RECEIVER FOR THE NEXT PASS
          endin

; FROM: TRAPPED IN CONVERT ORCHESTRA / Dr. Richard Boulanger/
; < INSTR 198 >
          instr     198
asig      delay     gadel, 0.08
          outs      asig/38551, asig/38551
gadel     =         0
          endin

; < INSTR 199 >
          instr     199                 ; p4 = PANRATE
k1        oscil     .5, p4, 1
k2        =         .5 + k1
k3        =         1 - k2
asig      reverb    garvb, 2.1
          outs      (asig * k2)/38551, ((asig * k3) * (-1))/38551
garvb     =         0
          endin
</CsInstruments>
<CsScore>
; Echoes from Mir.sco
; "Echoes from Mir" (the Space Station) by Sal Sofia (c.) 1998
; < FUNCTIONS >

f 1 0 1024 9 1 1 0 1 1 .05
f 2 0 513 7 0 85.33 1 85.33 .75 85.33 .65 170.66 .50 85.33 0
f 3 0 1024 5 110 1024 880
f 4 0 513 5 1 12 1024 500 1
f 5 0 8192 7 0 192 1 8000 0
f 6 0 513 5 .7 16 .8 48 1 64 .8 128 .2 256 .001
f 7 0 513 7 0 12 1 52 0 460
f 8 0 4096 9 1 1 0
f 9 0 1024 19 .5 .5 270 .5
f 10 0 8192 10 1

; < PARAMETERS >
; p4amp,p5carFreq,p6modFreq,p7Index1,p8Index2,p9CarEG,p10ModEg,p11Attack,p12Balance

; < SECTION 1 >

t0 36 9.9 18 10 36 11.4 30 11.5 27 12.9 27 13 36 18 18

i 99  0  13
i 198 13 5.09
i 199 13 5.09 5

i 1 0    10.000 5500 5.42   10.71  200 0 2 2 0.009 .5
i 2 10   1.500  5000 285.00 352.00 2   2 2 2 0.009 .5
i 2 +    1.500  5000 285.00 352.00 2   2 2 2 0.009 .5
i 3 10   1.500  5000 285.00 352.00 2   2 4 4 0.009 .5  03.4 0.6
i 3 +    1.500  5000 282.00 352.00 2   2 4 4 0.009 .5
i 1 13   2.500  5500 5.42   10.71  200 2 2 2 0.009 .5
i 1 15.5 2.500  5500 4.42   9.71   200 2 2 2 0.009 .85
i 1 15.5 2.500  5500 4.42   9.71   200 2 2 2 0.009 .25

s

; < SECTION 2 >
; Percussive sounds "Brass Pipes and all kinds of
; Homogeneous (solid solutions) Mixture.

t0 36

i 198 0 11.4
i 199 0 11.4 0.5

i 3 0.2  .0555 6000 5000.00 28.00   0 10 4 4 0.9 .5 0.4 0.4
i 3 0.28 .0555 6500 28.00   5000.00 0 10 4 4 0.9 .5 0.4 0.4
i 3 0.25 .0555 5000 200.00  280.00  0 10 4 4 0.9 .5 0.4 0.4
i 3 0.19 .0555 5000 268.00  375.20  0 10 4 4 0.9 .5 0.4 0.4
i 3 0.5  .555  6000 5000.00 28.00   0 10 4 4 0.9 .5 0.4 0.4
i 3 0.58 .555  6500 28.00   5000.00 0 10 4 4 0.9 .5 0.4 0.4
i 3 0.29 .555  5000 200.00  280.00  0 10 4 4 0.9 .5 0.4 0.4
i 3 0.3  .555  5000 268.00  375.20  0 10 4 4 0.9 .5 0.4 0.4
i 3 0.38 .77   7000 280.00  2000.00 0 10 4 4 0.9 .5 0.4 0.4

i 3 1.2 0.0555 6000 5000.00 28.00   0 10 4 4 0.9 .5 0.4 0.4
i 3 +   0.0555 6500 28.00   5000.00 0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.0555 5000 200.00  280.00  0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.0555 5000 268.00  375.20  0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.555  6000 5000.00 28.00   0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.555  6500 28.00   5000.00 0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.555  5000 200.00  280.00  0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.555  5000 268.00  375.20  0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.770  7000 280.00  2000.00 0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.550  6900 280.00  2000.00 0 10 4 4 0.9 .5 0.4 0.4

i 3 3    0.550 3000 80.00   55.00   0 10 4 7 0.9 .5 0.4 0.4
i . +    0.250 <    180.00  55.00   0 10 4 7 0.9 .5 0.4 0.4
i . .    0.250 <    84.80   53.00   0 10 4 7 0.9 .5 0.4 0.4
i . .    0.125 <    80.00   50.00   0 10 4 7 0.9 .5 0.4 0.4
i . .    0.125 <    84.80   53.00   0 10 4 7 0.9 .5 0.4 0.4
i . .    0.250 <    80.00   50.00   0 10 4 7 0.9 .5 0.4 0.4
i . .    0.500 <    84.80   53.00   0 10 4 7 0.9 .5 0.4 0.4
i . .    0.250 <    80.00   50.00   0 10 4 7 0.9 .5 0.4 0.4
i . .    0.250 <    84.80   53.00   0 10 4 7 0.9 .5 0.4 0.4
i . .    0.125 <    80.00   50.00   0 10 4 7 0.9 .5 0.4 0.4
i . .    0.125 <    84.80   53.00   0 10 4 7 0.9 .5 0.4 0.4
i . .    0.250 <    80.00   50.00   0 10 4 7 0.9 .5 0.4 0.4
i . .    0.500 4000 84.80   53.00   0 10 4 7 0.9 .5 0.4 0.4
i 1 10   1.250 5000 5.00    50.00   0 10 4 7 0.9 0
i 1 10   1.250 5000 8.00    50.00   0 10 4 7 0.9 1
i 3 8.60 .0555 6000 5000.00 280.00  0 10 4 4 0.9 0  0.4 0.4
i 3 8.78 .0555 6500 280.00  5000.00 0 10 4 4 0.9 0  0.4 0.4
i 3 8.90 1.555 5000 2000.00 200.00  0 10 4 4 0.9 0  0.4 0.4
i 3 8.60 .0555 6000 5000.00 200.00  0 10 4 4 0.9 1  0.4 0.4
i 3 8.78 .0555 6500 280.00  5000.00 0 10 4 4 0.9 1  0.4 0.4
i 3 8.90 1.555 5000 280.00  6800.00 0 10 4 4 0.9 1  0.4 0.4

i 3 5.2  .77   7000 280.00  2000.00 0 10 4 4 0.9 .5 0.4 0.4
i 3 5.28 .555  5000 268.00  375.20  0 10 4 4 0.9 .5 0.4 0.4
i 3 5.25 .555  5000 200.00  280.00  0 10 4 4 0.9 .5 0.4 0.4
i 3 5.5  .555  6500 28.00   5000.00 0 10 4 4 0.9 .5 0.4 0.4
i 3 5.58 .555  6000 5000.00 28.00   0 10 4 4 0.9 .5 0.4 0.4
i 3 5.19 .0555 5000 268.00  375.20  0 10 4 4 0.9 .5 0.4 0.4
i 3 5.29 .0555 5000 200.00  280.00  0 10 4 4 0.9 .5 0.4 0.4
i 3 5.3  .0555 6500 28.00   5000.00 0 10 4 4 0.9 .5 0.4 0.4
i 3 5.38 .0555 6000 5000.00 28.00   0 10 4 4 0.9 .5 0.4 0.4

i 3 5.3 0.550  6900 280.00  2000.00 0 10 4 4 0.9 .5 0.4 0.4
i 3 +   0.770  7000 280.00  2000.00 0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.555  5000 268.00  375.20  0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.555  5000 200.00  280.00  0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.555  6500 28.00   5000.00 0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.555  6000 5000.00 28.00   0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.0555 5000 268.00  375.20  0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.0555 5000 200.00  280.00  0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.0555 6500 28.00   5000.00 0 10 4 4 0.9 .5 0.4 0.4
i 3 .   0.0555 6000 5000.00 28.00   0 10 4 4 0.9 .5 0.4 0.4

s

; < SECTION 3 >

t0 36

i 198 0 11
i 199 0 11 2

i 4 0 6 1000 4300.00 5220.00 0   2 5 2 0.09 .5 0.4 0.4
i 4 0 6 1300 176.80  288.40  1   2 2 2 0.09 .5
i 4 0 6 1300 100.00  105.00  2   2 2 5 0.09 .5
i 4 0 6 1300 95.00   100.00  100 2 5 2 0.09 0
i 4 0 6 1400 48.82   49.15   100 2 5 2 0.09 0
i 4 2 6 1400 97.00   102.00  40  2 5 2 0.09 0  0.5 0.5
i 4 4 6 1400 97.00   102.00  40  2 5 5 0.09 0
i 4 4 6 1800 97.00   102.00  90  2 5 5 0.09 1

i 4 0 6 1000 4329.24 5225.50 0   2 5 2 0.09 .5 0.4 0.4
i 4 0 6 1300 178.00  290.36  1   2 2 2 0.09 .5
i 4 0 6 1300 100.68  105.71  2   2 2 5 0.09 .5
i 4 0 6 1300 95.65   100.68  100 2 5 2 0.09 1
i 4 0 6 1400 48.82   49.15   100 2 5 2 0.09 1
i 4 2 6 1500 97.65   102.68  50  2 5 2 0.09 1  0.4 0.4
i 4 3 6 1600 99.65   104.68  40  2 5 5 0.09 1  0.4 0.4
i 4 5 6 1900 98.00   102.00  90  2 5 5 0.09 0  0.5 0.5

s

; < SECTION 4 >

t0 60

i 198 0 37.9
i 199 0 37.9 1

i 6 3.997  .999  420 680.00 2000.00 0 10 5 5 0.9 .5 03.4 0.8
i 6 9.997  1.222 420 680.00 2000.00 0 10 5 5 0.9 .5 03.4 0.8
i 6 16.997 1.223 420 680.00 2000.00 0 10 5 5 0.9 .5 03.4 0.8
i 6 24.997 1.999 420 680.00 2000.00 0 10 5 5 0.9 .5 03.4 0.8
i 6 31.664 2.955 420 680.00 2000.00 0 10 5 5 0.9 .5 03.4 0.8

i 5 0 1.3333 1000 130.81 261.63 0 2 2 2 0.09 .5 0.4 0.5
i 5 + 1.3333 <    147.10 294.20 0 2 2 2 0.09 .5
i 5 . 1.3333 <    147.10 294.20 0 2 2 2 0.09 .5
i 5 . 2.0000 1400 472.58 236.29 1 2 2 5 0.09 .5

i 5 6 1.3333 1000 155.66 311.32 0 2 2 2 0.09 .5 0.4 0.6
i 5 + 1.3333 <    197.11 394.22 0 2 2 2 0.09 .5
i 5 . 1.3333 <    155.66 311.32 0 2 2 2 0.09 .5
i 5 . 3.0000 1500 633.25 316.62 1 2 2 5 0.09 .5

i 5 13 1.3333 1200 233.49 466.99 0 2 2 2 0.09 .5 0.4 0.7
i 5 +  1.3333 <    261.63 523.26 0 2 2 2 0.09 .5
i 5 .  1.3333 <    415.30 830.60 0 2 2 2 0.09 .5
i 5 .  4.0000 1550 556.50 189.21 1 2 2 5 0.09 .5

i 5 21 1.3333 1250 294.20 588.40 0 2 2 2 0.09 .5 0.4 0.6
i 5 +  1.3333 <    368.89 737.79 0 2 2 2 0.09 .5
i 5 .  1.3333 <    466.16 932.32 0 2 2 2 0.09 .5
i 5 .  3.0000 1480 284.26 568.53 1 2 2 5 0.09 .5

i 5 28 1.3333 1400 394.23 788.46 0 2 2 2 0.09 .5 0.4 0.6
i 5 +  2.3333 <    438.98 877.97 0 2 2 2 0.09 .5
i 5 .  5.0000 1550 568.53 284.26 1 2 2 5 0.09 .5

i 15 0 1.3333 1300 134.73 269.47 0 2 2 2 0.09 .5 0.4 0.4
i 15 + 1.3333 <    151.51 303.02 0 2 2 2 0.09 .5
i 15 . 1.3333 <    151.51 303.02 0 2 2 2 0.09 .5
i 15 . 2.0000 1700 486.75 243.37 0 2 2 2 0.09 .5

i 15 6 1.3333 1400 160.32 320.65 0 2 2 2 0.09 .5 0.4 0.4
i 15 + 1.3333 <    203.02 406.04 0 2 2 2 0.09 .5
i 15 . 1.3333 <    160.32 320.65 0 2 2 2 0.09 .5
i 15 . 3.0000 1800 652.24 326.12 0 2 2 2 0.09 .5

i 15 13 1.3333 1500 240.49 480.98 0 2 2 2 0.09 .5 0.4 0.4
i 15 +  1.3333 <    269.47 538.95 0 2 2 2 0.09 .5
i 15 .  1.3333 <    427.75 855.51 0 2 2 2 0.09 .5
i 15 .  4.0000 1850 573.19 286.59 0 2 2 2 0.09 .5

i 15 21 1.3333 1500 303.02 606.05 0 2 2 2 0.09 .5 0.4 0.4
i 15 +  1.3333 <    379.95 759.91 0 2 2 2 0.09 .5
i 15 .  1.3333 <    480.14 960.28 0 2 2 2 0.09 .5
i 15 .  3.0000 1880 292.78 585.57 0 2 2 2 0.09 .5

i 15 28 1.3333 1500 406.05 812.11 0 2 2 2 0.09 .5 0.4 0.4
i 15 +  2.3333 <    452.14 904.29 0 2 2 2 0.09 .5
i 15 .  5.0000 1550 585.58 292.79 0 2 2 2 0.09 .5

s

; < SECTION 5 >
t0 60

i 198 0 37.9
i 199 0 37.9 1

i 3 0 1.0555 700  5000.00 28.00   0 10 5 5 0.9 .5 03.4 0.5
i 3 0 .0555  750  5000.00 28.00   0 10 5 5 0.9 .5
i 3 0 1.777  400  280.00  2000.00 0 10 5 5 0.9 .5
i 3 0 .777   1000 140.00  2000.00 0 10 5 5 0.9 .5

i 3 6 1.0555 700  5000.00 28.00   0 10 5 5 0.9 .5 03.4 0.5
i 3 . .0555  750  5000.00 28.00   0 10 5 5 0.9 .5
i 3 . 1.777  400  280.00  2000.00 0 10 5 5 0.9 .5
i 3 . .777   1000 140.00  2000.00 0 10 5 5 0.9 .5

i 3 13 1.0555 700  5000.00 28.00   0 10 5 5 0.9 .5 03.4 0.5
i 3 .  .0555  750  5000.00 28.00   0 10 5 5 0.9 .5
i 3 .  1.777  400  280.00  2000.00 0 10 5 5 0.9 .5
i 3 .  .777   1000 140.00  2000.00 0 10 5 5 0.9 .5

i 3 21 1.0555 700  5000.00 28.00   0 10 5 5 0.9 .5 03.4 0.5
i 3 .  .0555  750  5000.00 28.00   0 10 5 5 0.9 .5
i 3 .  1.777  400  280.00  2000.00 0 10 5 5 0.9 .5
i 3 .  .777   1000 140.00  2000.00 0 10 5 5 0.9 .5

i 3 28 1.0555 700  5000.00 28.00   0 10 5 5 0.9 .5 03.4 0.5
i 3 .  .0555  750  5000.00 28.00   0 10 5 5 0.9 .5
i 3 .  1.777  400  280.00  2000.00 0 10 5 5 0.9 .5
i 3 .  .777   1000 140.00  2000.00 0 10 5 5 0.9 .5

i 5 0 1.3333 1000 130.81 261.63 0 2 2 2 0.09 .5 0.4 0.5
i 5 + 1.3333 <    147.10 294.20 0 2 2 2 0.09 .5
i 5 . 1.3333 <    147.10 294.20 0 2 2 2 0.09 .5
i 5 . 2.0000 1400 472.58 236.29 1 2 2 5 0.09 .5

i 5 6 1.3333 1000 155.66 311.32 0 2 2 2 0.09 .5 0.4 0.5
i 5 + 1.3333 <    197.11 394.22 0 2 2 2 0.09 .5
i 5 . 1.3333 <    155.66 311.32 0 2 2 2 0.09 .5
i 5 . 3.0000 1500 633.25 316.62 1 2 2 5 0.09 .5

i 5 13 1.3333 1200 233.49 466.99 0 2 2 2 0.09 .5 0.4 0.5
i 5 +  1.3333 <    261.63 523.26 0 2 2 2 0.09 .5
i 5 .  1.3333 <    415.30 830.60 0 2 2 2 0.09 .5
i 5 .  4.0000 1550 556.50 189.21 1 2 2 5 0.09 .5

i 5 21 1.3333 1250 294.20 588.40 0 2 2 2 0.09 .5 0.4 0.5
i 5 +  1.3333 <    368.89 737.79 0 2 2 2 0.09 .5
i 5 .  1.3333 <    466.16 932.32 0 2 2 2 0.09 .5
i 5 .  3.0000 1480 284.26 568.53 1 2 2 5 0.09 .5

i 5 28 1.3333 1300 394.23 788.46 0 2 2 2 0.09 .5 0.4 0.5
i 5 +  2.3333 <    438.98 877.97 0 2 2 2 0.09 .5
i 5 .  5.0000 1550 568.53 284.26 1 2 2 5 0.09 .5

i 15 0 1.3333 1000 134.73 269.47 0 2 2 2 0.09 .5 0.4 0.4
i 15 + 1.3333 <    151.51 303.02 0 2 2 2 0.09 .5
i 15 . 1.3333 <    151.51 303.02 0 2 2 2 0.09 .5
i 15 . 2.0000 1400 486.75 243.37 0 2 2 2 0.09 .5

i 15 6 1.3333 1000 160.32 320.65 0 2 2 2 0.09 .5 0.4 0.4
i 15 + 1.3333 <    203.02 406.04 0 2 2 2 0.09 .5
i 15 . 1.3333 <    160.32 320.65 0 2 2 2 0.09 .5
i 15 . 3.0000 1500 652.24 326.12 0 2 2 2 0.09 .5

i 15 13 1.3333 1200 240.49 480.98 0 2 2 2 0.09 .5 0.4 0.4
i 15 +  1.3333 <    269.47 538.95 0 2 2 2 0.09 .5
i 15 .  1.3333 <    427.75 855.51 0 2 2 2 0.09 .5
i 15 .  4.0000 1550 573.19 286.59 0 2 2 2 0.09 .5

i 15 21 1.3333 1250 303.02 606.05 0 2 2 2 0.09 .5 0.4 0.4
i 15 +  1.3333 <    379.95 759.91 0 2 2 2 0.09 .5
i 15 .  1.3333 <    480.14 960.28 0 2 2 2 0.09 .5
i 15 .  3.0000 1480 292.78 585.57 0 2 2 2 0.09 .5

i 15 28 1.3333 1300 406.05 812.11 0 2 2 2 0.09 .5 0.4 0.4
i 15 +  2.3333 <    452.14 904.29 0 2 2 2 0.09 .5
i 15 .  5.0000 1550 585.58 292.79 0 2 2 2 0.09 .5

i 60 0 1.3333 500 130.81 8 9 0.4 0.4
i .  + 1.3333 <   147.10 8 9 0.4 0.4
i .  . 1.3333 <   147.10 8 9 0.4 0.4
i .  . 2.0000 900 472.58 8 9 0.4 0.5

i 60 6 1.3333 600 155.66 8 9 0.4 0.4
i .  + 1.3333 <   197.11 8 9 0.4 0.4
i .  . 1.3333 <   155.66 8 9 0.4 0.4
i .  . 3.0000 900 633.25 8 9 0.4 0.5

i 60 13 1.3333 700 233.49 8 9 0.4 0.4
i .  +  1.3333 <   261.63 8 9 0.4 0.4
i .  .  1.3333 <   415.30 8 9 0.4 0.4
i .  .  4.0000 900 556.50 8 9 0.4 0.5

i 60 21 1.3333 500 294.20 8 9 0.4 0.4
i .  +  1.3333 <   368.89 8 9 0.4 0.4
i .  .  1.3333 <   466.16 8 9 0.4 0.4
i .  .  3.0000 600 284.26 8 9 0.4 0.5

i 60 28 1.3333 500 394.23 8 9 0.4 0.4
i .  +  2.3333 <   438.98 8 9 0.4 0.4
i .  .  5.0000 600 568.53 8 9 0.4 0.5

s

; < SECTION 6 >

t0 36 11 18

i 16  0 10.2
i 99  0 10.2
i 198 0 10.2

i 7 0 10.0 4000 5.42   10.71  200 0 2 2 0.009 .5 .6
i 7 0 10.0 4000 5.42   10.71  200 0 2 2 0.009 .5 .6
i 8 0 1.5  6000 282.00 352.00 2   2 2 2 0.009 .5 .6
i 9 0 1.5  5000 110.00 880.00 2   2 2 2 0.009 .5 .6
i 9 0 1.5  6000 282.00 352.00 2   2 4 4 0.9   .5 .6
i 9 0 10.0 5000 110.00 880.00 0   2 2 2 0.009 .5 .6

s

; < SECTION 7 >

t0 144 10 4

i 16  0 10.5
i 99  0 10.4
i 198 0 10.4

i 7 0 10 7000 110.00 880.00 0   0 3 3 0.009 .5 .6
i 9 0 10 3000 6.25   11.54  200 2 2 2 0.009 .5 .6
i 9 0 10 3000 5.42   10.71  200 2 2 2 0.009 .5 .6
i 9 0 10 3000 50.42  10.71  200 2 2 2 0.009 .5 .6
e

; < end >
</CsScore>
</CsoundSynthesizer>
