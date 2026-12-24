<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-class7.csd: Class 7: Crossfade
; Peter Conrad. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     7

ifunc1    =         p11                         ; INITIAL WAVEFORM
ifunc2    =         p12                         ; CROSSFADE WAVEFORM

ifad1     =         p3 - (p13 * p3)             ; CALCULATE INITIAL FADE (% OF DUR)
ifad2     =         p3 - ifad1                  ; CALCULATE REMAINING DURATION

irel      =         .01                         ; SET VIBRATO RELEASE TIME
idel1     =         p3 - (p10 * p3)             ; CALCULATE INITIAL DELAY (% OF DUR)
isus      =         p3 - (idel1- irel)          ; CALCULATE REMAINING DURATION

iamp      =         ampdbfs(p4)
iscale    =         iamp * .166                 ; P4=AMP
inote     =         cpspch(p5)                  ; P5=FREQ

k3        linseg    0, idel1, p9, isus, p9, irel, 0 ; P6=ATTACK TIME
k2        oscil     k3, p8, 1                   ; P7=RELEASE TIME
k1        linen     iscale, p6, p3, p7          ; P8=VIB RATE
a6        oscili    k1, inote*.998+k2, ifunc2   ; P9=VIB DEPTH
a5        oscili    k1, inote*1.002+k2, ifunc2  ; P10=VIB DELAY (0-1)
a4        oscili    k1, inote+k2, ifunc2        ; P11=INITIAL WAVE
a3        oscili    k1, inote*.997+k2, ifunc1   ; P12=CROSS WAVE
a2        oscili    k1, inote*1.003+k2, ifunc1  ; P13=FADE TIME
a1        oscili    k1, inote+k2, ifunc1

kfade     linseg    1, ifad1, 0, ifad2, 1

afunc1    =         kfade * (a1+a2+a3)
afunc2    =         (1 - kfade) * (a4+a5+a6)

          outall    (afunc1 + afunc2) * .5

; I USED THIS EXAMPLE SIMPLY TO PLAY WITH THE PARAMETERS AND
; GET A FEEL FOR CROSSFADE.

          endin
</CsInstruments>
<CsScore>
; toot7.sco

f 1 0 2048 10 1  ; SINE
f 2 0 2048 10 1 .5 .3 .25 .2 .167 .14 .125 .111  ; SAWTOOTH
f 3 0 2048 10 1 0 .3 0 .2 0 .14 0 .111  ; SQUARE
f 4 0 2048 10 1 1 1 1 .7 .5 .3 .1  ; PULSE

; in st dur amp  frq  atk rel vbrt vbdp vbdl stw ndw crstm
i 7  0  8   10.6 8.07 .03 .1  5    7    .99  1   2   .1
i 7  9  8   .    8.09 .03 .1  5    .    .99  .   3   .1
i 7  18 8   .    8.07 .03 .1  5    .    .99  .   4   .1
e
</CsScore>
</CsoundSynthesizer>
