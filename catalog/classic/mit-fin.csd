<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-fin.csd: The Waking of the Balrog
; Kopyc. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; INSTRUMENTS USED FOR FINAL PROJECT -- "THE WAKING OF THE BALROG"

; FOR ALL THESE INSTRUMENTS:
; p3       =         duration
; p4       =         amplitude (0 - 32000)
; p5       =         carrier pitch

gie0      =         .000001            ; "ZERO" FOR EXPONENTIALS

          instr     1
; AN FM DRUM SOUND (BASED ON D&J PG. 113-4)

imodind   =         20                 ; MAX MODULATION INDEX
icfreq    =         p5                 ; CARRIER FREQUENCY
imfreq    =         icfreq * 0.65      ; MODULATING FREQUENCY
ipkdev    =         imfreq * imodind   ; PEAK DEVIATION OF CARRIER FREQ. (IN CPS)

kmenv     linseg    1, p3/6, 0, p3 - (p3/6), 0 ; MODULATION ENVELOPE
koenv     expseg    0.8, p3/6, 1, p3 - (p3/6), gie0 ; OUTPUT ENVELOPE
kdev      =         ipkdev * kmenv

; THE FM-ING
amod      oscili    kdev, imfreq, 1
afm       oscili    koenv * p4, icfreq + amod, 1

; AND ADD A LITTLE RESONANCE, FOR THE DRUM SOUL
adrum     reson     afm, icfreq, 10, 1

asig      =         (adrum + afm)/ 2
          outs      asig, asig
          endin

          instr     2
; AN FM BELL SOUND (BASED ON D&J PG. 113-4)

imodind   =         6                  ; MAX MODULATION INDEX
icfreq    =         p5                 ; CARRIER FREQUENCY
imfreq    =         icfreq * 7/5       ; MODULATING FREQUENCY
ipkdev    =         imfreq * imodind   ; PEAK DEVIATION OF CARRIER FREQ. (IN CPS)

koenv     expon     1.0, p3, gie0      ; OUTPUT ENVELOPE
kmenv     =         koenv              ; MODULATION ENVELOPE
kresamp   expon     1.0, 2*p3/3, gie0  ; RESONANCE ENVELOPE
kdev      =         kmenv * ipkdev     ; DEVIATION CONTROL SIGNAL

kphs      phasor    2, 0.25            ; SLOW FILTER SWEEP OSCILLATOR
kwaver    tablei    kphs, 1, 1         ; (A COSINE)

kmove     linseg    0.9, p3, 0.4       ; PANNING SWEEP

; THE FM-ING
amod      oscili    kdev, imfreq, 1
afm       oscili    koenv * p4, icfreq + amod, 1

; SWEEP BANDWIDTH OF A RESONATING FILTER ON FM OUTPUT
ares      reson     afm, icfreq, ((kwaver + 1) * 500) + 200, 1
adry      =         ((ares * kresamp) + afm)/2

arevb     reverb    adry, 1
arev      =         arevb / 2.3        ; ADJUST AMP OF REVERB SO ITS LIKE DRY

kdist     expon     1, p3, 1000        ; DISTANCE SWEEP
kdryamt   =         1 / kdist          ; AMOUNT OF DIRECT SIGNAL
krevamt   =         1 / sqrt (kdist)   ; AMT OF REVERB SIGNAL
asig      =         (adry * kdryamt) + (arev * krevamt)

arsig     =         asig * kmove       ; MOVE SOUND FROM RIGHT TO LEFT
alsig     =         asig * (1 - kmove)
          outs      alsig, arsig
          endin

          instr     3
; AN FM TINKLE SOUND --  FM BELL SOUND WITH DIFFERENT PARMS

imodind   =         3                  ; MAX MODULATION INDEX
icfreq    =         p5                 ; CARRIER FREQUENCY
imfreq    =         icfreq * 9/5       ; MODULATING FREQUENCY
ipkdev    =         imfreq * imodind   ; PEAK DEVIATION OF CARRIER FREQ. (IN CPS)

koenv     expon     1.0, p3, gie0      ; OUTPUT ENVELOPE
kmenv     =         koenv              ; MODULATION ENVELOPE
kdev      =         kmenv * ipkdev     ; DEVIATION CONTROL SIGNAL

kphs      phasor    2, 0.25            ; SLOW FILTER SWEEP OSCILLATOR
kwaver    tablei    kphs, 1, 1         ; (A COSINE)

kmove     linseg    0.9, p3, 0.6       ; PANNING SWEEP

; THE FM-ING
amod      oscili    kdev, imfreq, 1
afm       oscili    koenv * p4, icfreq + amod, 1

; SWEEP BANDWIDTH OF A RESONATING FILTER ON FM OUTPUT
adry      reson     afm, icfreq, ((kwaver + 1) * 500) + 300, 1

arevb     reverb    adry, 1
arev      =         arevb / 2.3        ; ADJUST AMP OF REVERB SO ITS LIKE DRY

kdist     expon     1, p3, 1000        ; DISTANCE SWEEP
kdryamt   =         1 / kdist          ; AMOUNT OF DIRECT SIGNAL
krevamt   =         1 / sqrt (kdist)   ; AMT OF REVERB SIGNAL
asig      =         (adry * kdryamt) + (arev * krevamt)

alsig     =         asig * kmove       ; MOVE SOUND FROM LEFT TO RIGHT
arsig     =         asig * (1 - kmove)
          outs      alsig, arsig
          endin

; THE WHISPS

          instr     4
; A DESCENDING WHEW...

kamp      expseg    gie0, p3/10, p4, p3 - p3/10, gie0
kpch      expseg    p5, p3/10, p5+100, p3 - p3/10, p5/4
anse      rand      kamp
awhis     reson     anse, kpch, 2, 2

arevb     reverb    awhis, 1
arev      =         arevb / 2.3

asig      =         (awhis + arev) / 2
klpan     linseg    1, p3, .5
          outs      asig * klpan, asig * (1- klpan)
          endin

          instr     5
; AN ASCENDING WHIT

kamp      expseg    gie0, p3/10, p4, p3 - p3/10, gie0
kpch      expseg    p5, p3/10, p5-100, p3 - p3/10, p5*4
anse      rand      kamp
awhis     reson     anse, kpch, 2, 2

arevb     reverb    awhis, 1
arev      =         arevb / 2.3

asig      =         (awhis + arev) / 2
klpan     linseg    0, p3, .5
          outs      asig * klpan, asig * (1- klpan)
          endin

          instr     6
; A QUAILLER WARBLER

kamp      expseg    gie0, p3/5, p4, p3 - p3/5, gie0
kpch      expseg    p5, p3/10, p5+100, p3 - p3/10, p5-200
kwamt     linseg    1, p3/2, 0, p3/3, 0

kwfreq    =         10 - (kwamt * 3)
kwarb     oscil     kwamt * 100, kwfreq, 1

anse      rand      kamp

kcenf     =         kpch + kwarb
af1       reson     anse, kcenf, kwarb, 1
af2       reson     af1, kcenf, kwarb, 1
afund     reson     af2, kcenf, kwarb, 1

koctf     =         kcenf * 2
ao1       reson     anse, koctf, kwarb, 1
ao2       reson     ao1, koctf, kwarb, 1
aoct      reson     ao2, koctf, kwarb, 1

aplus     =         afund + aoct
awhis     balance   aplus, anse

arevb     reverb    awhis, 1
arev      =         arevb / 2.3

asig      =         (awhis/2 + arev) / 2
klpan     linseg    0, p3, .5
          outs      asig, asig
          endin

          instr     7
; THE FLYING BALROG

imodcyc   =         8                  ; NUMBER OF CYCLES THE MODULATION MAKES IN TOTAL DURATION
ispaccyc  =         4                  ; NUMBER OF CYCLES THE SPATIAL LOCATION MAKES
imaxhite  =         10000000000        ; MAXIMUM HEIGHT REACHED BY BALROG (1 X 10^10)

kf        oscil     .15, imodcyc/p3, 1 ; MODULATION FREQUENCY SWEEP
kmfreq    =         ((kf - .85) * p5) + p5

kmod      linseg    0, p3, 200         ; INDEX OF MODULATION
kindx     =         kmod * kmfreq

khite     expseg    1, p3, imaxhite    ; HEIGHT ENVELOPE

kpan      oscil     .5, ispaccyc/p3, 2 ; PAN SWEEPER (COSINE)
klamt     =         kpan + .5

amod      oscil     kindx, kmfreq, 1   ; the fm
afm       oscil     p4, p5 + amod, 1

arevb     reverb    afm, 1
arev      =         arevb / 11

kdryamt   =         1 / khite
krevamt   =         1/ sqrt(khite)

asig      =         (afm * kdryamt) + (arev * krevamt)

; PANNING
alsig     =         asig * klamt
arsig     =         asig * (1 - klamt)
          outs      alsig, arsig
          endin
</CsInstruments>
<CsScore>
; Score for final project -- "waking the balrog"

; The piece begins with a few isolated bell sounds, which
; Grow in volume, and are each allowed to fully decay.
; When the last and loudest bell has completely finished,
; We hear a commotion beginning amongst the whisps.
; The whit begins, and is answered by a few soft drum beats.
; The activity grows slowly from this point, the whew adding his voice,
; The drums become denser, and the quail adds his warble as he
; BECOMES STIRRED.
; Gradually, the scene looses into a pandemonium of raucous bell clanging,
; TINKLING, AND FURIOUS DRUMMING.
; But this disturbs the nearby balrog from his deep sleep, and he
; Awakens, and drowns out the small whisps as he roars and flys
; AWAY ANGRILY.
; After the balrog has disappeared, we are left in silence for a little while,
; The whisps having run for cover under the bushes.
; But soon the whisps begin their intermittent mutterings again, and
; We leave the scene with a long and beautiful note from the quail.

; SINE AND COSINE TABLES
f 1 0 8193 10 1
f 2 0 8193 11 1

; i1 = drum, i2 = bell, i3 = tinkle, i4 = whew, i5 = whit, i6 = quail
; i7 = balrog, i8 = reverb

; Inst     Time Dur  Amp  Pitch(cps)
; BELLS TO START -- GRADUALLY LOUDER
i 2 0  5  .0519 200
i 2 5  5  .104  200
i 2 10 6  .259  200
i 5 14 .2 .13   2000  ; WHIT PEEPS
i 2 16 8  .389  200

; WHIT STARTS IN
i 5 17.5 .2 .259 2000
i 5 17.8 .3 .259 2000

; WHEW PERKS
i 4 19 .5 .13 1000

; WHIT AGAIN -- 2    PATTERN
i 5    20.5  .2 .259 2000
i 5    20.8  .2 .259 2000

; DRUM BEGINS TO ANSWER -- 2 PATTERN
i 1 23.2 .2 .13 100
i 1 23.5 .2 .13 100

;   WHIT -- 1    PATTERN
i 5 25.0 .5 .259 2000

;   DRUM -- 1    RESPONSE
i 1 26.0 .2 .259 110

; WHIT AGAIN -- 3 PATTERN
; i5  27   .2   10000     2000
; ;i5 27.4 .2   10000     2000
; i5  27.6 .3   15000     2200

; DRUM ANSWERS -- 3 PATTERN
; i1  28.6 .2   5000 100
; i1  28.8 .2   5000 100
; i1  29.1 .2   7000 110

; Whew comes in, whit enjoys company, drums respond
i 4 31   .5 .13  1000
i 5 31.1 .2 .259 2000
i 5 32.3 .1 .259 2200
i 4 33   .5 .182 1000
i 1 33.3 .2 .182 100
i 1 33.5 .2 .182 100
i 1 33.7 .2 .259 100
i 4 34   .5 .259 1000
i 5 33.8 .2 .13  2000

; DRUMS DO   A  LITTLE SOLO
i 1     36   .1 .259   100
i 1     36.1 .1 .259   100
i 1     36.2 .1 .259   100
i 1     36.3 .1 .259   100
i 1     36.4 .2 .389   100
i 1     36.9 .2 .389   100
i 1     37.2 .2 .519   110

; Quail is awakened by this... whit squeaks again
i 6 38   3  .259 700
i 5 40   .2 .182 2000
i 5 40.3 .2 .182 2000

; Whit starts everybody getting real active
i 5 41   .1 .259 2000
i 5 41.1 .1 .259 2000
i 5 41.2 .1 .259 2000
i 5 41.3 .1 .259 2000
i 5 41.4 .2 .259 2000
i 4 41.5 .3 .259 1000
i 4 41.5 .5 .259 1500
i 5 41.6 .2 .259 2000

i 1 41.8  .2 .259 100
i 1 42.05 .1 .259 110
i 1 42.15 .1 .259 110

i 5 42   .1 .259 2000
i 5 42.1 .1 .259 2000
i 5 42.2 .1 .259 2000
i 5 42.3 .1 .259 2000
i 5 42.4 .2 .259 2000
i 4 42.5 .3 .259 1000
i 4 42.5 .5 .259 1500
i 5 42.6 .2 .259 2000

; DRUMS NOW START IN ON A SOLID RHYTHM
; REPEAT #1
i 1 50   .1 .13  100
i 1 50.1 .2 .259 150
i 1 50.4 .1 .13  100
i 1 50.5 .2 .259 150
i 1 50.8 .1 .13  100
i 1 50.9 .3 .389 150
i 1 51.3 .1 .13  100

; REPEAT #2
i 1 51.5 .1 .13  100
i 1 51.6 .2 .259 150
i 1 51.9 .1 .13  100
i 1 52.0 .2 .259 150
i 1 52.3 .1 .13  100
i 1 52.4 .3 .389 150
i 1 52.8 .1 .13  100

; REPEAT #3
i 1 53.0 .1 .13  100
i 1 53.1 .2 .259 150
i 1 53.4 .1 .13  100
i 1 53.5 .2 .259 150
i 1 53.8 .1 .13  100
i 1 53.9 .3 .389 150
i 1 54.3 .1 .13  100

; REPEAT #4
i 1 54.5 .1 .13  100
i 1 54.6 .2 .259 150
i 1 54.9 .1 .13  100
i 1 55.0 .2 .259 150
i 1 55.3 .1 .13  100
i 1 55.4 .3 .389 150
i 1 55.8 .1 .13  100

; REPEAT #5
i 1 56.0 .1 .13  100
i 1 56.1 .2 .259 150
i 1 56.4 .1 .13  100
i 1 56.5 .2 .259 150
i 1 56.8 .1 .13  100
i 1 56.9 .3 .389 150
i 1 57.3 .1 .13  100

; REPEAT #6
i 1 57.5 .1 .13  100
i 1 57.6 .2 .259 150
i 1 57.9 .1 .13  100
i 1 58.0 .2 .259 150
i 1 58.3 .1 .13  100
i 1 58.4 .3 .389 150
i 1 58.8 .1 .13  100

; OVER THIS DRUM RHYTHM, EVERYBODY JAMS
; HERE'S WHITS CROSS-RHYTHM
i 5 50.0 .1 .259 2000
i 5 50.4 .1 .259 2000
i 5 50.8 .1 .259 2000
i 5 50.9 .1 .259 2000
i 5 51.2 .1 .259 2000

i 5 53.0 .1 .259 2000
i 5 53.4 .1 .259 2000
i 5 53.8 .1 .259 2000
i 5 53.9 .1 .259 2000
i 5 54.2 .1 .259 2000

i 5 54.5 .1 .259 2000
i 5 54.9 .1 .259 2000
i 5 54.3 .1 .259 2000
i 5 54.4 .1 .259 2000
i 5 55.7 .1 .259 2000

i 5 56.0 .1 .259 2000
i 5 56.1 .1 .259 2500
i 5 56.2 .1 .259 2000
i 5 56.3 .1 .259 2500
i 5 56.4 .1 .259 2000
i 5 56.5 .1 .259 2500
i 5 56.6 .1 .259 2000
i 5 56.7 .1 .259 2500
i 5 57.0 .1 .259 2500
i 5 57.3 .1 .259 2500
i 5 57.6 .1 .259 2500
i 5 57.9 .1 .259 2500

; AND HERE'S WHEWS CROSS-RHYTHM
i 4 52.0 1 .259 1000
i 4 53.5 1 .259 1000
i 4 55.0 1 .259 1000

i 4 52.5 1 .13 1500
i 4 54.0 1 .13 1500
i 4 55.5 1 .13 1500

; QUAIL COMES IN EVERY NOW AND THEN...
i 6 51.0 2 .13  700
i 6 54.0 2 .13  700
i 6 57.0 2 .259 700

; NOW ADD BELLS AND TINKLES TO RAUCOUS
i 2 55.5 3 .259 200
i 2 56.0 3 .259 400
i 2 57.0 3 .259 200
i 2 58.0 3 .259 400
i 2 63.0 3 .13  200
i 2 68.0 3 .13  200

i 3 55.7 .3 .259 1000
i 3 56.1 .3 .259 1000
i 3 56.5 .1 .259 5000
i 3 56.6 .1 .259 5000
i 3 56.7 1  .259 5000
i 3 57.2 .1 .259 5000
i 3 57.3 .1 .259 5000
i 3 57.4 1  .259 5000

;   BALROG AWAKES... RHYTHM SCATTERS
i 7 55.7   40        .648   100
i 7 60.7   35        .648   200
i 7 65.7   30        .648   300

; A few murmurs from the bushes, in the aftermath...
i 5 90 .2 .0259 2000
i 5 91 .2 .0259 2000
i 4 96 .5 .0259 1000

; Final quail notes, after everything has settled down
i 6 100 5 .13  700
i 6 110 7 .182 700
e
</CsScore>
</CsoundSynthesizer>
