<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1604.csd: An Enhanced FM Bell with a Strike
; John ffitch. From The Csound Book, chapter 16. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1604
idur      =         p3
iamp      =         p4
ifenv     =         2                         ; BELL SETTINGS:
ifdyn     =         3                         ; AMP AND INDEX ENV ARE EXPONENTIAL
ifq1      =         cpsoct(p5)*5              ; DECREASING, N1:N2 IS 5:7, imax=10
if1       =         1                         ; DURATION = 15 sec
ifq2      =         cpsoct(p5)*7
if2       =         1
imax      =         10
aenv      oscili    iamp, 1/idur, ifenv       ; ENVELOPE
adyn      oscili    ifq2*imax, 1/idur, ifdyn  ; DYNAMIC
anoise    rand      100
amod      oscili    adyn+anoise, ifq2, if2    ; MODULATOR
acar      oscili    aenv, ifq1+amod, if1      ; CARRIER
          timout    0.1, idur, noisend
knenv     linseg    iamp, 0.05, iamp, 0.05, 0
anoise3   rand      knenv
anoise4   butterbp  anoise3, 5000, 100        ; THE NOISE IS AT 5000 HZ
anoise5   balance   anoise4, anoise3
noisend:
arvb      nreverb   acar, 2, 0.1
amix      =         acar+anoise5+arvb
          outall    amix
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1          ; sine
f2   0  1024  5 1 1024 .01  ; amplitude envelope
f3   0  1024  5 1 1024 .001 ; index envelope

; ins   strt  dur  amp   oct
i 1604  0     15   0.12  5.09
</CsScore>
</CsoundSynthesizer>
