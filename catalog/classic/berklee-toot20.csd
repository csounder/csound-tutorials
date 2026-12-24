<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-toot20.csd: Toot 20: Pan and Waveform
; Haddad. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     20
ifunc     =         p8                     ; P8=WAVEFORM
ibalance  =         p9                     ; PANNING= 1=LEFT .5=MID 0=RIGHT
iamp      =         ampdbfs(p4)            ; P4=AMP IN DB
inote     =         cpspch(p5)             ; P5=FREQ.
iscale    =         iamp*.345
k1        linen     iscale, p6, p3, p7     ; P6=ATTACK TIME
a3        oscili    k1, inote*.996, ifunc  ; P7=RELEASE TIME
a2        oscili    k1, inote*1.004, ifunc
a1        oscili    k1, inote, ifunc
a1        =         a1+a2+a3
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1  ; SINE WAVE
f 2 0 1024 10 1 1 .25 .3 .125 1  ; SAW
f 3 1 1024 10 1 0 1 0 0 1 0 1  ; SQUARE

t 0 60 5 85 8 100
; instr start dur. amp. freq. atck. rel. wave balance
i 20    0     3    -25  7.05  .7    .5   1    1
i 20    2.7   3    -20  7.03  .6    .7   2    .5
i 20    6     1    -15  7.10  .2    .3   3    0
i 20    6.5   3    -10  8.00  .1    .4   2    .5

i 20 0   3.5 -24 7.10 .7 .5 2 1
i 20 2.7 3.5 -15 7.08 .6 .7 1 .5
i 20 6   1.5 -20 7.05 .2 .3 3 0
i 20 6.5 3.5 -15 7.07 .1 .4 1 .5
e
</CsScore>
</CsoundSynthesizer>
