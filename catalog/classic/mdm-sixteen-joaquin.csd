<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-sixteen-joaquin.csd: Sixteen Steps, Written Out
; Jacob Joaquin. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

          instr     1

inum      =         p4
ipch      =         pchmidinn(p4)
idur      =         8                          ; controller 1, 8 to 1

kt        =         16/idur                    ; NOTE ENVELOPE TIME

; [NOTE TABLES]
kosc      oscil1    0, 1, idur, 100            ; CYCLES THROUGH NOTE TABLE IN STEPS
kosc      =         cpspch((ipch-2) + .24 + (kosc * .01)) ; CONVERTS TO FREQUENCY

; [ACCENTS]
kosc2     oscil1    0, 1, idur, 81             ; CYCLES THROUGH ACCENT TABLE
kosc2     =         5000 * (kosc2)             ; ACCENTS NOTE AMPLITUDE VALUES

; [ENVELOPES]
kosc3     oscil     1, kt, 53                  ; CREATES A HYBRID ENVELOPE TABLE
; WITH AN OSCILLATOR, CAUSING
; THE ENVELOPE TO CYCLE 16 TIMES
; PER IDUR

; [GENERATE SOUNDS]
aosc      oscil     kosc2, kosc, 2, -1         ; GENERATES DETUNED STEP NOTES
; aosc2    oscil     kosc2, kosc * .004, 2, -1
; aosc3    oscil     kosc2, kosc * .996, 2, -1

; asig     =         (aosc+aosc2+aosc3)*.333*kosc3           ;MIXES SOURCES AND APPLIES
asig      =         aosc                       ; ENVELOPE/OSCILLATOR TO
; AMPLITUDE
; [FILTER]
; kosc5     oscil     .9, kt, 53                              ;FILTER AMPLITUDE ENVELOPE
; kosc5     =         kosc5 + .1                              ;SCALES ENVELOPE/OSCILLATOR

asig      butterlp  asig, 5000                 ; ENVELOPE/OSCILLATOR & LOW PASS

; [PAN]
knin      oscil1    0, 1, idur, 22             ; GRABS VALUES FROM PAN TABLE
aleft     =         asig * (sqrt(1 - knin))    ; EQUAL POWER PAN
aright    =         asig * (sqrt(knin))        ; EQUAL POWER PAN
          outs      aleft/39010, aright/39010  ; OUTS THE SIGNALS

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

;  [accent tables]         1   2   3   4   5   6   7   8   9   10  11  12  13  14  15  16
f 81 0 16 -2 2 1 1 2 1 2 1 1 2 1 1 2 1 1 2 1

;  [pattern tables]            1   2   3   4   5   6   7   8   9   10  11  12  13  14  15  16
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
