<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-step-sequencer.csd: Sixteen Steps from One Key
; Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; turn default MIDI routing off

; route note events on channel 1 to instr 1

; Define MIDI controllers

          instr     1
inum      =         p4

ipch      =         pchmidinn(p4)
iamp      =         .5*p5/127

kvol      init      0.5     ; controller 21, 0 to 1
kcut      init      4050    ; controller 22, 100 to 8000
kdur      init      0.5625  ; controller 23, .125 to 1

kphasor   phasor    kdur

; NOTE TABLES
kosc      table     16 * kphasor, 100, 0, 0, 1
kosc      =         cpspch((ipch-2) + .24 + (kosc * .01))

; ACCENTS
kosc2     table     16 * kphasor, 81, 0, 0, 1
kosc2     =         iamp * (kosc2)

; Envelopes
kosc3     table     256 * 16 * kphasor, 52, 0, 0, 1

; GENERATE SOUNDS
aosc      oscil     kosc2, kosc, 2, -1
aosc2     oscil     kosc2, kosc * .004, 2, -1
aosc3     oscil     kosc2, kosc * .996, 2, -1
asig      =         (aosc+aosc2+aosc3)*.333*kosc3

; FILTER
asig      butterlp  asig, kcut+50

; PAN
kpan      table     16 * kphasor, 21, 0, 0, 1
aleft     =         asig * (sqrt(1 - kpan))
aright    =         asig * (sqrt(kpan))
kmgate    linsegr   0, .01, 1, .01, 0
          outs      aleft * kmgate * kvol, aright * kmgate *kvol
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1
f 2 0 8192 7 -1 8192 1
; Pan                1   2   3   4   5   6   7   8   9   10  11  12  13  14  15  16
f 21 0 16 -2 1 0 1 0 1 0 1 0 1 1 0 1 0 1 0 1
f 22 0 16 -2 .5 .6 .4 .7 .3 .8 .2 .9 .1 .8 .2 .7 .3 .6 .4 .5
f 52 0 256 7 1 256 0
f 53 0 256 7 1 200 1 56 0
; Accent tables      1   2   3   4   5   6   7   8   9   10  11  12  13  14  15  16
f 81 0 16 -2 2 1 1 2 1 2 1 1 2 1 1 2 1 1 2 1
; Pattern tables     1   2   3   4   5   6   7   8   9   10  11  12  13  14  15  16
f 100 0 16 -2 12 0 13 12 0 10 0 4 5 0 10 4 0 0 -2 10
f 101 0 16 -2 12 0 10 12 0 13 0 5 4 0 4 10 0 0 -2 13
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
e
</CsScore>
</CsoundSynthesizer>
