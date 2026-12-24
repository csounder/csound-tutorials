<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-tt7.csd: The Seventh Toot, Crossfade
; Larry Shurtzor (Big Thunder). From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     7

ifunc1    =         p11                         ; INITIAL WAVEFORM
ifunc2    =         p12                         ; CROSSFADE WAVEFORM

ifad1     =         p3-(p13*p3)                 ; CALCULATE INITIAL FADE (% OF DUR)
ifad2     =         p3-ifad1                    ; CALCULATE REMAINING DURATION

irel      =         .01                         ; SET VIBRATO RELEASE TIME
idel1     =         p3-(p10*p3)                 ; CALCULATE INITIAL DELAY (% OF DUR)
isus      =         p3-(idel1-irel)             ; CALCULATE REMAINING DURATION

iamp      =         ampdbfs(p4)
iscale    =         iamp*.166                   ; p4=AMP
inote     =         cpspch(p5)                  ; p5=FREQ

k3        linseg    0, idel1, p9, isus, p9, irel, 0 ; p6=ATTACK TIME
k2        oscil     k3, p8, 1                   ; p7=RELEASE TIME
k1        linen     iscale, p6, p3, p7          ; p8=VIB RATE
a6        oscil     k1, inote*.998+k2, ifunc2   ; p9=VIB DEPTH
a5        oscil     k1, inote*1.002+k2, ifunc2  ; p10=VIB DELAY (0-1)
a4        oscil     k1, inote+k2, ifunc2        ; p11=INITIAL WAVE
a3        oscil     k1, inote*.997+k2, ifunc1   ; p12=CROSS WAVE
a2        oscil     k1, inote*1.003+k2, ifunc1  ; p13=FADE TIME
a1        oscil     k1, inote+k2, ifunc1

kfade     linseg    1, ifad1, 0, ifad2, 1

afunc1    =         kfade*(a1+a2+a3)
afunc2    =         (1-kfade)*(a4+a5+a6)

          outall    afunc1+afunc2

          endin
</CsInstruments>
<CsScore>
; toot7.sco

f 1 0 2048 10 1  ; SINE
f 2 0 2048 10 1 .5 .3 .25 .2 .167 .14 .125 .111  ; SAWTOOTH
f 3 0 2048 10 1 0 .3 0 .2 0 .14 0 .111  ; SQUARE
f 4 0 2048 10 1 1 1 1 .7 .5 .3 .1  ; PULSE

; in st dur amp frq  atk rel vbrt vbdp vbdl stw ndw crstm
i 7  0  5   6   8.07 .03 .1  5    6    .99  1   2   .1
i 7  6  5   6   8.09 .03 .1  5    6    .99  1   3   .1
i 7  12 8   6   8.07 .03 .1  5    6    .99  1   4   .1
e
</CsScore>
</CsoundSynthesizer>
