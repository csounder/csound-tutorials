<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-millerfinal.csd: Final Project for Five Instruments
; Scott Miller. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FINAL PROJECT

          instr     1
ibalance  =         p7
inote     =         cpspch(p5)                      ; P5 PITCH, P3 DURATION
arpch     randi     400, 1
aprand    =         arpch + inote                   ; P4 AMPLITUDE
k1        linseg    0, p3 * .20, 1 * p4, p3 * .80, 0
k2        linseg    0, p3 * .005, 1 * p4, p3 * .80, .8 * p4, p3 * .195, 0
a1        oscil     k1, aprand, p6
a2        oscil     k2, aprand * .5, p6
a3        pluck     p4, inote, inote, 0, 1
a1        =         a1+a2+a3 * .333
          outs      a1 * ibalance, a1 * (1 - ibalance)
          endin

          instr     2                               ; FIRST ORIGIONAL INSTRAMENT

inote     =         cpspch(p5)
k1        linseg    0, .1 * p3, 1 * p4, .1 * p3, .6 * p4, .75 * p3, 1 * p4, .5 * p3, 0
k2        linseg    0, .9 * p3, 1 * p4, .1 * p3, 0  ; p3 = duration
k3        linseg    0, .5 * p3, 1 * p4, .5 * p3, 0
k4        linseg    0, p3 * .25, 1, p3 * .25, 0, p3 * .25, 1, p3 * .25, 0
kbalance  =         k4
a1        oscil     k1, inote, p6                   ; p5 = PITCH
a2        oscil     k2, inote*.997, p6              ; p4 = AMPLITUDE
a3        oscil     k3, inote*1.003, p6             ; p6 = WAVE #
a4        pluck     p4, inote, inote, 0, 1
a1        =         (a1+a2+a3+a4)* .25
          outs      a1 * kbalance, a1 * (1 - kbalance)
          endin

          instr     3                               ; 3ED INSTER

iamp      =         ampdbfs(p4)                     ; CONVERT DB'S TO LINEAR AMP P3 = TOTAL DURATION
ibalance  =         p9
iscale    =         iamp * .1666                    ; SCALE AMPLITUDE AT INIT P4 = TOTAL AMPLITUDE;
iatkti    =         (p3 * .75)                      ; ATTACK TIME P5 = PITCH
iatklev   =         p4                              ; ATTACK LEVEL
irelti    =         (p3 * .25)                      ; RELEASE TIME
inote     =         cpspch(p5)                      ; P7 = WAVEFORM #
inote2    =         cpspch(p6)                      ; 1 8VA DOWN
inote3    =         cpspch(p7)                      ; 2 8VA DOWN

k1        linseg    .8, iatkti, 1, irelti, 0
k2        linseg    0, p3 * .60, 1, p3 * .40, 1
k3        linseg    2, p3 * .60, 1, p3 * .40, 0
k4        linseg    0, p3 * .60, 2, p3 * .40, 2
k5        linseg    3, p3 * .60, 1, p3 * .40, 0
a1        oscil     k1 * iscale, inote, p8
a2        oscil     k1 * iscale, inote * k2, p8
a3        oscil     k1 * iscale, inote2 * k3, p8
a4        oscil     k1 * iscale, inote * k4, p8
a5        oscil     k1 * iscale, inote3 * k5, p8

a1        =         (a1+a2+a3+a4+a5)
          outs      a1 * ibalance, a1 * (1 - ibalance)
          endin

          instr     4
idur      =         p3                              ; p3 = DURATION
iamp      =         ampdbfs(p4)                     ; p4 = AMPLITUDE
ibalance  =         p6
index:
kndx      envlpx    1, .001, .002, .001, 2, 1, .001
kamp      envlpx    iamp, .001, idur, (idur*.92), 2, 1, .001
asig1     foscili   kamp, cpspch(p5), 1, 4.5, kndx, 1 ; p5 = pitch
asig2     foscili   kamp, cpspch(p5-1), 1, 4.5, kndx, 1
asig3     foscili   kamp, cpspch(p5-2), 1, 4.5, kndx, 1
asig4     foscili   kamp, cpspch(p5-3), 1, 4.5, kndx, 1
asig      =         (asig1+asig2+asig3+asig4) * .25
          outs      asig * ibalance, asig * (1 - ibalance)
          endin

          instr     5
idur      =         p3                              ; p3 = DURATION
iamp      =         ampdbfs(p4)                     ; p4 = AMPLITUDE
ibalance  =         p6
index:
kndx      envlpx    1, .001, .002, .001, 2, 1, .001
kamp      envlpx    iamp, .001, idur, (idur*.92), 2, 1, .001
asig1     foscili   kamp, cpspch(p5), 1, 4.5, kndx, 1 ; p5 = pitch
asig2     foscili   kamp, cpspch(p5-1), 1, 4.5, kndx, 1
asig3     foscili   kamp, cpspch(p5-2), 1, 4.5, kndx, 1
asig4     foscili   kamp, cpspch(p5-.5), 1, 4.5, kndx, 1
asig5     foscili   kamp, cpspch(p5-1.5), 1, 4.5, kndx, 1
asig6     foscili   kamp, cpspch(p5-3), 1, 4.5, kndx, 1
asig      =         (asig1+asig2+asig3+asig4+asig5+asig6) * .166
          outs      asig * ibalance, asig * (1 - ibalance)
          endin
</CsInstruments>
<CsScore>
f 1 0.00 512 10 1  ; F1-F6 FOR I1+I2
f 2 0.00 513 7 0 512 1 1 1
f 3 0.00 513 7 1 512 0 1 0
f 4 0.00 513 5 .001 512 1 1 1
f 5 0.00 513 5 1 512 .001 1 .001
f 6 0.00 513 5 1 512 .01 1 .01
f 7 0 4096 10 0 1 .7 .5 0 0 0 .5 .7 1  ; MUTANT WAVE FOR I3
f 8 0 4096 10 1 0 .7 0 .5 0 .8  ; SQUAREISH MUTANT FOR I3
f 9 0 4096 10 1  ; SINE WAVE
f 10 0 4096 10 1 0 0 .7 0 0 .5 0 0 .3 0 0 .1  ; TRIMUTANT
; SCORE FOR FINAL PROJECT

; inst strt dur amp   ptch1 wave balance
i 1    0    5   .0723 8.00  9    0
i 1    5    3   .0603 8.07  9    .3
i 1    8    2   .0844 9.00  9    .5
i 1    10   2   .0723 8.07  10   .7
i 1    12   3   .0964 8.00  9    1
; inst strt dur amp  ptch wave#
i 2    0    15  .145 4.0  9
i 2    5    10  .157 2.0  9
i 2    10   5   .169 8.0  9
s
; inst strt dur amp ptch1 8vadwn 8vadwn2 wave# balance
i 3    0    8   -22 8.00  7.00   6.00    7     .9
; ins start length amp ptch balance
i 4   0.00  0.30   -7  8.11 .1
i 4   0.25  0.34   -12 8.10
i 4   0.50  0.45   -2  8.05
i 4   1.50  0.50   -12 8.10
i 4   1.50  0.50   -2  8.05
i 4   4.00  0.30   -7  8.11
i 4   4.25  0.34   -12 8.10
i 4   4.50  0.45   -2  8.05
i 4   5.50  0.50   -12 8.10
i 4   5.50  0.50   -2  8.05
; inst strt dur  amp  ptch wave#
i 2    6.00 2    .145 4.0  9
i 4    6.50 0.50 -12  8.10
i 4    6.50 0.50 -2   8.05
i 4    7.50 0.50 -12  8.10
i 4    7.50 0.50 -2   8.05
s
i 3 0 4 -22 8.05 7.05 6.05 8 .1
; ins start length amp ptch balance
i 4   0.00  0.30   -7  9.04 .9
i 4   0.25  0.34   -12 9.03
i 4   0.50  0.45   -2  8.10
i 4   1.50  0.50   -12 9.03
i 4   1.50  0.50   -2  8.10
s
i 3 0 4 -22 8.00 7.00 6.00 8 .9
; ins start length amp ptch balance
i 4   0.00  0.30   -7  8.11 .1
i 4   0.25  0.34   -12 8.10
i 4   0.50  0.45   -2  8.05
i 4   1.50  0.50   -12 8.10
i 4   1.50  0.50   -2  8.05
; inst strt dur amp  ptch wave#
i 2    1    1   .145 4.0  9
s
i 3 0 4 -22 8.07 7.07 6.07 7
i 3 4 4 -22 8.05 7.05 6.05 7 .5
; ins start length amp ptch balance
i 4   0.00  0.30   -7  9.06 .5
i 4   0.25  0.34   -12 9.05
i 4   0.50  0.45   -2  9.00
i 4   1.50  0.50   -12 9.05
i 4   1.50  0.50   -2  9.00
; inst strt dur  amp  ptch wave#
i 2    1    1    .145 4.0  9
i 2    2    1    .145 4.0  9
i 4    4.00 0.30 -7   9.04
i 4    4.25 0.34 -12  9.03
i 4    4.50 0.45 -2   8.10
; inst strt dur  amp  ptch wave#
i 2    5    1    .145 4.0  9
i 2    6    1    .145 4.0  9
i 2    7    1    .145 4.0  9
i 4    5.50 0.50 -12  9.03
i 4    5.50 0.50 -2   8.10
i 4    6.50 0.50 -12  9.03
i 4    6.50 0.50 -2   8.10
i 4    7.50 0.50 -12  9.03
i 4    7.50 0.50 -2   8.10
s
i 3 0 8 -22 8.00 7.00 6.00 7 .9
; ins start length amp ptch balance
i 4   0.00  0.30   -7  8.11 .1
i 4   0.25  0.34   -12 8.10
i 4   0.50  0.45   -2  8.05
; inst strt dur  amp  ptch wave#
i 2    1    1    .145 4.0  9
i 2    2    1    .145 4.0  9
i 2    3    1    .145 4.0  9
i 2    4    1    .145 4.0  9
i 2    5    1    .145 4.0  9
i 2    6    1    .145 4.0  9
i 2    7    1    .145 4.0  9
i 4    1.50 0.50 -12  8.10
i 4    1.50 0.50 -2   8.05
i 4    4.00 0.30 -7   8.11
i 4    4.25 0.34 -12  8.10
i 4    4.50 0.45 -2   8.05
i 4    5.50 0.50 -12  8.10
i 4    5.50 0.50 -2   8.05
i 4    6.50 0.50 -12  8.10
i 4    6.50 0.50 -2   8.05
i 4    7.50 0.50 -12  8.10
i 4    7.50 0.50 -2   8.05
s
; ins start length amp ptch balance
i 5   0.00  1.00   -7  8.00 .5
i 5   1.25  0.28   -12 8.02 .3
i 5   1.50  0.28   -2  8.04 .7
i 5   2.00  0.50   -7  8.00 .5
i 5   2.50  0.34   -12 8.07 .7
i 5   3.00  0.28   -2  8.04 .4
i 5   3.25  0.28   -12 8.00 .5
i 5   3.50  0.50   -2  8.05 .9
i 5   4.00  0.50   -12 9.00 .5
e
</CsScore>
</CsoundSynthesizer>
