<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-crickets.csd: Crickets
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; CRICKETS
; CODED BY HANS MIKELSON SEPTEMBER, 1999

; CRICKET 2
          instr     14

idur      =         p3                                  ; DURATION
iamp      =         p4                                  ; AMPLITUDE
ifqc      =         p5                                  ; FREQUENCY MODIFICATION
ipuls     =         p6                                  ; PULSE TABLE
iftab     =         p7                                  ; FREQUENCY TABLE
iloop     =         p8                                  ; LOOP TIME
iltab     =         p9                                  ; LOOP TABLE
ilpetab   =         p10                                 ; LOOP ENVELOPE TABLE
ifetab    =         p11                                 ; FREQUENCY ENVELOPE TABLE
ibasef    =         19                                  ; BASE PULSE FREQUENCY
ipanl     =         sqrt(p12)                           ; PAN LEFT
ipanr     =         sqrt(1-p12)                         ; PAN RIGHT
iv        =         iamp/10000                          ; HIGH SHELF LEVEL

kaf       oscili    2, 1/iloop, iltab                   ; PULSE ENVELOPE FM
kamp1     oscili    1, 1/iloop, ilpetab                 ; LOOP ENVELOPE
kfenv     oscili    1, 1/iloop, ifetab                  ; LOOP FREQUENCY ENVELOPE

kamp2     oscili    1, ibasef*kaf, ipuls                ; GENERATE PULSE STREAM
kamp      =         sqrt(kamp1*kamp2)                   ; MAKE IT ROUNDED

kfqc1     oscil     4800*kfenv*ifqc, ibasef*kaf, iftab  ; FUNDAMENTAL FQC
kfqc2     oscil     9500*kfenv*ifqc, ibasef*kaf, iftab  ; OVERTONE

kdclck    linseg    0, .005, 1, idur-.01, 1, .005, 0    ; DECLICK ENVELOPE

afnd      oscil     kamp, kfqc1, 1                      ; FUNDAMENTAL OSCILLATOR
ahrm      oscil     kamp, kfqc2, 1                      ; OVERTONE OSCILLATOR

aout      pareq     (afnd+ahrm*.04)*iamp*kdclck, 7000, iv, .707, 2 ; SET HIGH SHELF FILTER LOW FOR DISTANT CRICKETS

          outs      (aout*ipanl)/32768, (aout*ipanr)/32768 ; OUTPUT THE SOUND WITH PANNING

          endin
</CsInstruments>
<CsScore>
; SCO
f 1 0 65536 10 1
f 2 0 1024 7 0 306 1 306 0 412 0
f 3 0 1024 7 1 153 .97 153 .92 306 .85 412 1
f 4 0 1024 7 1 43 1 10 .5 961 .5 10 1
f 5 0 1024 7 .5 43 .5 10 .8 240 1 10 0 721 0 10 .5  ; LOOP ENVELOPE
f 8 0 1024 7 .5 43 .5 10 .8 300 1 10 0 661 0 10 .5  ; LOOP ENVELOPE
f 6 0 1024 7 .9 43 .9 10 1 961 1 10 .9
f 7 0 1024 7 1 1024 1

; CRICKET
;    Sta  Dur Amp  Fqc PlsTab FqcTab Loop LoopFM LoopEnv FqcEnv Pan
i 14 0    .4  8000 1   2      3      .6   4      5       6      1
i 14 2    .4  8000 1   2      3      .6   4      5       6      1
i 14 4    3   8000 1   2      3      .6   4      5       6      1
i 14 13.8 6   8000 1   2      3      .6   4      5       6      1
i 14 23.8 4.3 7000 1   2      3      .6   4      5       6      1
i 14 29.8 4.3 6000 1   2      3      .6   4      5       6      1

i 14 16.2 1   9000 .98 2 3 .6 4 5 6 .5
i 14 18.2 3   8000 .98 2 3 .6 4 5 6 .5
i 14 24.2 4.5 7000 .98 2 3 .6 4 5 6 .5
i 14 29.2 4.5 6000 .98 2 3 .6 4 5 6 .5

i 14 8.5 3   7000 1.1 2 3 .5 4 8 6 0
i 14 13  7   7000 1.1 2 3 .5 4 8 6 0
i 14 24  4.2 7000 1.1 2 3 .5 4 8 6 0
i 14 29  4.2 6000 1.1 2 3 .5 4 8 6 0

i 14 23.2 5 5300 1.05 2 3 .5 4 8 6 .8
i 14 29.2 5 3000 1.05 2 3 .5 4 8 6 .8

i 14 30.5 5.2 3500 .992 2 3 .6 4 5 6 .6
i 14 22.1 5.3 4100 .985 2 3 .6 4 5 6 .2
i 14 29.1 5.3 4100 .985 2 3 .6 4 5 6 .2

i 14 24.2 5.2 3200 1.0 2 3 .5 4 8 6 .9
i 14 30.2 5.2 3200 1.0 2 3 .5 4 8 6 .9
i 14 29.5 5.4 5000 1.1 2 3 .6 4 5 6 .1
</CsScore>
</CsoundSynthesizer>
