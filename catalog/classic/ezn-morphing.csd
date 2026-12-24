<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ezn-morphing.csd: Morphing: Loop, Filter, Feedback
; Hans Mikelson. From The Csound Catalog: The Csound Ezine. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Morphing Instruments
; by Hans Mikelson, June 1, 2001
; My idea here is to create a set of morphing instruments
; based on three different concepts.  First will be a
; vocal sample that is passed through a delay loop and
; each time through the loop is high pass filtered
; altering the nature of the voice.  The second morph
; is similar except a set of resonant filters is used
; to transform the spoken voice to a sawtooth melody.
; The third transformation is from my song "Valentine's Day"
; where the heartbeat and breathing is transformed into an engine
; sound.

; High pass filter morph
          instr     10

idur      =         p3                          ; Duration
iamp      =         p4                          ; Amplitude
itim      =         p5                          ; Sample & delay time
ifil      =         p6                          ; Sound file

adel      init      0                           ; Needs init since it is used for fdback

kawin     linseg    1, itim, 1, .002, 0, .1, 0  ; Window for the sound input
kfco      expseg    100, idur, 8000             ; Sweep the filter cut off
kaenv     expseg    1, idur, 1.3                ; Increase amplitude to match fco

asig      diskin    ifil, 1                     ; Read the sound file
aout      =         asig*kawin+adel             ; Window signal & combine with fdback
aflt      buthp     aout, kfco                  ; High pass filter
adel      delay     aflt*kaenv, itim            ; Delay loop

          outs      aout*iamp, aout*iamp

          endin

; Band filter morph
          instr     20

idur      =         p3                          ; Duration
iamp      =         p4                          ; Amplitude
itim      =         p5                          ; Sample & delay time
ifil      =         p6                          ; Sound file
iq        =         10                          ; Filter resonance

adel      init      0                           ; Needs init ince it is used for fdback
adel2     init      0
amax      init      10000                       ; Balance requires a-rate

kawin     linseg    1, itim, 1, .002, 0, .1, 0  ; Window for the sound input
klfo      oscil     1, 1/itim, 2                ; Modulate the filter frequencies
kfco      =         klfo*200+600

asig      diskin    ifil, 1                     ; Read the sound file

aout      =         asig*kawin+adel             ; Window signal & combine with fdback

aflt1     rezzy     aout, kfco, iq              ; Q filter
aflt2     butbp     aout, kfco*8, kfco*10/iq    ; BP filter 1
aflt3     butbp     aout, kfco*17, kfco*5/iq    ; BP filter 2
aflt4     butbp     aout, kfco*26, kfco*2/iq    ; BP filter 2

adst      =         (aflt1*.8+(aflt2*.7+aflt3*.5+aflt4*.2)*iq/7) ; Add harmonics

adel      delay     adst, itim                  ; Delay loop

adel2     delay     asig*kawin+adel2, itim      ; Delay loop too

adel      balance   adel, adel2

          outs      aout*iamp, aout*iamp

          endin

; Breath
          instr     41

idur      =         p3
iamp      =         p4
irate     =         p5
iwave1    =         p6
iwave2    =         p7
iamptab   =         p8

adel1     init      0
adel2     init      0

krate     oscili    1, 1/idur, irate
kamp1     oscili    1, krate, iwave1
kamp2     oscili    1, krate, iwave2
kamp3     oscili    1, 1/idur, iamptab

kosc1     oscil     20, .5, 1
kosc2     oscil     20, .5, 1, .25

kdel1     =         kosc1+21
kdel2     =         kosc2+21

anoise    rand      iamp/10

a1        reson     anoise, 747, 200
a2        reson     anoise, 1403, 500
a3        reson     anoise, 3221, 500
a4        reson     anoise, 5526, 600

a5        reson     anoise, 300, 50
a6        reson     anoise, 730, 100
a7        reson     anoise, 1360, 150
a8        reson     anoise, 3135, 300

aout1     =         kamp1*(5*a1+4*a2+2*a3+a4)*kamp3
aout2     =         kamp2*(a5+2*a6+4*a7+4*a8)*kamp3

adel1     delay     aout1, .15
adel2     delay     aout2, .15

          outs      adel1-.5*adel2, adel2-.5*adel1

          endin

; Heartbeat
          instr     42

idur      =         p3
iamp      =         p4
irate     =         p5
ishape    =         p6
iwave1    =         p7
iwave2    =         p8
iamptab   =         p9

adel1     init      0
adel2     init      0

krate     oscili    1, 1/idur, irate
kamp1     oscili    1, krate, iwave1
kamp2     oscili    1, krate, iwave2
kamp3     oscili    1, 1/idur, iamptab

asig      oscil     1, 78, ishape

afilt1    butterlp  asig*kamp1*kamp3, 200
afilt2    butterlp  asig*kamp2*kamp3, 150
aout1     butterhp  afilt1, 100
aout2     butterhp  afilt2, 75

          outs      aout1*.214, aout2*.275

          endin
</CsInstruments>
<CsScore>
; Morphing
; by Hans Mikelson 7/9/01
f 1 0 65536 10 1
f 2 0 65536 10 .3 0 0 .4 .6 0 0 .5

;    Sta Dur Amp Time File
i 10 0   8   .7  .5   "limit.wav"  ; Repeated high pass filtering
i 20 9   10  .7  .5   "limit.wav"  ; Repeated resonant and BP filtering and waveshaping

; Heartbeat/Breathing/Motor/Whir Morph
f 43 0 1024 -7 .3 128 .6 128 0.6 128 10 128 10 128 60 128 60 128 220 50 220 28 110 50 9  ; Breath Rate
f 46 0 1024 -7 .9 128 1.8 128 1.8 128 20 128 20 128 80 128 80 128 220 50 220 28 110 50 10  ; Beat Rate

; Breathing
f 47 0 1024 -7 1 512 1 256 .5 128 .2 120 .2 8 0  ; Amplitude
f 40 0 1024 -7 0 512 0 256 1 256 0  ; Wave 1
f 41 0 1024 -7 0 128 1 384 0 512 0  ; Wave 2

; Heartbeat
f 42 0 1024 -7 1 512 2 256 4 128 8 120 8 8 0  ; Amplitude
f 44 0 1024 -7 0 356 0 64 1 64 0 604 0  ; Wave 1
f 45 0 1024 -7 0 64 1 80 .7 64 0 816 0  ; Wave 2
f 48 0 16384 10 1 .3 .1 0 .05 0 .1  ; Shape

;    Sta Dur Amp   RateTable Wave1 Wave2 AmpTable
i 41 20  20  .0122 43        40    41    47  ; Breath
;    Sta Dur Amp RateTable Shape Wave1 Wave2 AmpTable
i 42 20  20  400 46        48    44    45    42  ; Beat
</CsScore>
</CsoundSynthesizer>
