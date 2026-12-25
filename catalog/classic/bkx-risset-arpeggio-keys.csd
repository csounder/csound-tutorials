<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-risset-arpeggio-keys.csd: Risset's Arpeggio with Five Knobs
; Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvb     init      0

; turn default MIDI routing off

; route note events on channel 1 to instr 1

; Define MIDI controllers

; ARPEGGIO.O
; THIS INSTRUMENT, DESIGNED BY RISSET, PRODUCES AN ARPEGGIATION IN THE
; HARMONIC SERIES.  ONE CAN HEAR VERY CLEARLY THE INDIVIDUAL HARMONICS
; COME INTO PHASE.  THE PHENOMENON OF BEATING IS AGAIN THE MEANS FOR
; DOING THIS.  SEE THE RELAVENT PASSAGE IN CHAPTER 3 (PP. 101-102) DODGE.

          instr     1
knote     =         cpsmidinn(p4)
iveloc    =         1*p5/127

kvol      init      0.5                      ; controller 21, 0 to 1
iatk      =         1.005                    ; controller 22, .01 to 2
irel      =         1.55                     ; controller 23, .1 to 3
kpan      init      0.5                      ; controller 24, 0 to 1
krvb      init      0.25                     ; controller 25, 0 to .5

; printk 1, krvb

; p4 = FREQ OF FUNDAMENTAL (HZ)
; p5 = AMP
; p6 = INITIAL OFFSET OF FREQ - .03 HZ
; INIT VALUES CORRESPOND TO FREQ. OFFSETS FOR OSCILLATORS BASED ON ORIGINAL P6
i1        =         1*.03
i2        =         2*.03
i3        =         3*.03
i4        =         4*.03

ampenv    linenr    iveloc, iatk, irel, .01  ; A SIMPLE ENVELOPE TO PREVENT CLICKING.

a1        oscili    ampenv, knote, 1         ; NINE OSCILLATORS WITH THE SAME AMPLITUDE ENV
a2        oscili    ampenv, knote+i1, 1      ; AND WAVEFORM, BUT SLIGHTLY DIFFERENT
a3        oscili    ampenv, knote+i2, 1      ; FREQUENCIES TO CREATE THE BEATING EFFECT
a4        oscili    ampenv, knote+i3, 1
a5        oscili    ampenv, knote+i4, 1
a6        oscili    ampenv, knote-i1, 1
a7        oscili    ampenv, knote-i2, 1
a8        oscili    ampenv, knote-i3, 1
a9        oscili    ampenv, knote-i4, 1

amix      =         ((a1+a2+a3+a4+a5+a6+a7+a8+a9)/9) * kvol

          outs      (amix*(1-kpan))*5.1, (amix*(kpan))*5.1

garvb     =         garvb+(amix*krvb)

          endin

          instr     99

asigL     nreverb   garvb, 2.91, .4
asigR     nreverb   garvb, 3.78, .3
          outs      (asigL*.25)*5.1, (asigR*.25)*5.1

garvb     =         0

          endin
</CsInstruments>
<CsScore>
; RISSET'S ARPEGGIO SCORE
f 1 0 1024 10 1 0 0 0 .7 .7 .7 .7 .7 .7
i 99 0 14
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
