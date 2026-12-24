<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-tt6a.csd: The Sixth Toot, Choose a Wave
; Larry Shurtzor (Big Thunder). From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; toot6.orc

          instr     6

ifunc     =         p11                        ; SELECT THE BASIC WAVEFORM
irel      =         .01                        ; SET VIBRATO RELEASE TIME
idel1     =         p3-(p10*p3)                ; CALCULATE INITIAL DELAY (% OF DUR)
isus      =         p3-(idel1-irel)            ; CALCULATE REMAINING DURATION

iamp      =         ampdbfs(p4)
iscale    =         iamp*.333                  ; p4=AMP
inote     =         cpspch(p5)                 ; p5=FREQ

k3        linseg    0, idel1, p9, isus, p9, irel, 0 ; p6=ATTACK TIME
k2        oscil     k3, p8, 1                  ; p7=RELEASE TIME
k1        linen     iscale, p6, p3, p7         ; p8=VIB RATE
a3        oscil     k1, inote*.999+k2, ifunc   ; p9=VIB DEPTH
a2        oscil     k1, inote*1.001+k2, ifunc  ; p10=VIB DELAY (0-1)
a1        oscil     k1, inote+k2, ifunc
          outall    a1+a2+a3
          endin
</CsInstruments>
<CsScore>
; toot6.sco

f 1 0 2048 10 1  ; SINE
f 2 0 2048 10 1 .5 .3 .25 .2 .167 .14 .125 .111  ; SAWTOOTH
f 3 0 2048 10 1 0 .3 0 .2 0 .14 0 .111  ; SQUARE
f 4 0 2048 10 1 1 1 1 .7 .5 .3 .1  ; PULSE

; ins str dur amp ptch atk rel vrt vdp vdel w
i 6   0   7   -10 5.00 .2  5   5   9   .2   1
i 6   4.5 10  -10 5.00 5   .7  5   9   .2   3
i 6   9   6   -10 5.11 5   .7  5   9   .2   2
i 6   12  5   -10 5.17 3   .7  5   9   .2   4
i 6   15  4.5 -10 5.25 2   .7  5   9   .2   1
i 6   19  4.3 -10 5.00 5   .7  5   9   .2   1
i 6   21  5   -10 5.00 5   .7  5   9   .2   2
i 6   25  5   -10 5.00 3   .7  5   9   .2   3
i 6   28  5   -10 6.00 4   .7  5   9   .2   4
i 6   29  6   -10 6.00 .2  .7  5   9   .2   1
i 6   33  10  -10 5.00 5   .7  5   6   .2   1
i 6   37  5   -40 7.00 3   5   8   6   .4   2
i 6   38  8   -40 7.25 4   5   8   6   .4   2
i 6   39  7   -40 7.50 5   5   8   8   .4   2
i 6   45  4   -30 5.00 .2  .7  5   9   .2   1
i 6   49  4   -30 5.00 .8  .7  5   5   .2   1
e
</CsScore>
</CsoundSynthesizer>
