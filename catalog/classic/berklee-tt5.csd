<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-tt5.csd: The Fifth Toot, Delayed Vibrato
; Larry Shurtzor (Big Thunder). From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; toot5.orc

          instr     5
irel      =         .01                              ; SET VIBRATO RELEASE TIME
idel1     =         p3-(p10*p3)                      ; CALCULATE INITIAL DELAY (% OF DUR)
isus      =         p3-(idel1-irel)                  ; CALCULATE REMAINING DURATION

iamp      =         ampdbfs(p4)
iscale    =         iamp*.333                        ; p4=AMP
inote     =         cpspch(p5)                       ; p5=FREQ

k3        linseg    0, idel1, p9, isus, p9, irel, 0  ; p6=ATTACK TIME
k2        oscil     k3, p8, 1                        ; p7=RELEASE TIME
k1        linen     iscale, p6, p3, p7               ; p8=VIB RATE
a3        oscil     k1, inote*.990+k2, 1             ; p9=VIB DEPTH
a2        oscil     k1, inote*1.010+k2, 1            ; p10=VIB DELAY (0-1)
a1        oscil     k1, inote+k2, 1

          outall    a1+a2+a3
          endin
</CsInstruments>
<CsScore>
; toot5.sco

f 1 0 2048 10 1 .5 .3 .25 .2 .167 .14 .125 .111  ; SINE WAVE

; ins strt dur  amp frq  atk rel vibrt vbdpt vbdel
i 5   0    17   0   4.00 .1  9   2     3     .2
i 5   4    11.5 -30 8.00 .2  .2  4     5     .5
i 5   5    9    -50 8.75 .2  5   4     5     .5
i 5   7    7.0  -20 7.00 3   ,1  6     8     1
e
</CsScore>
</CsoundSynthesizer>
