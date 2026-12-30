<CsoundSynthesizer>
; One color of "Trapped in Convert" by Richard Boulanger, 1979, alone and a little louder
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 10
nchnls = 2
0dbfs  = 32768
garvb  init 0
gadel  init 0

       instr   12                            ; p6 = AMP
ifreq  =       octpch(p5)                    ; p7 = FILTERSWEEP STARTFREQ
ifuncl =       8                             ; p8 = FILTERSWEEP PEAKFREQ
                                             ; p9 = BANDWDTH
k1     linseg  0, p3 * .8, 9, p3 * .2, 1     ; p10 = REVERB SEND FACTOR
k2     phasor  k1
k3     table   k2 * ifuncl, 22
k4     expseg  p7, p3 * .7, p8, p3 * .3, p7 * .9

anoise rand    8000

aflt   reson   anoise, k4, k4 / p9, 1
kenv1  expseg  .001, p3 *.1, p6, p3 *.1, p6 *.5, p3 *.3, p6 *.8, p3 *.5,.001
a3     oscil   kenv1, cpsoct(ifreq + k3) + aflt * .8, 1

       outs    (a3)*0.75, ((a3 * .98) + (aflt * .3))*0.75
garvb  =       garvb + (anoise * p10)*0.75
       endin

       instr   99                            ; p4 = PANRATE
k1     oscil   .5, p4, 1
k2     =       .5 + k1
k3     =       1 - k2
asig   reverb  garvb, 2.1
       outs    asig * k2, (asig * k3) * (-1)
garvb  =       0
       endin
</CsInstruments>
<CsScore>
f1   0  8192  10   1
f2   0  512   10   10  8   0   6   0   4   0   1
f3   0  512   10   10  0   5   5   0   4   3   0   1
f4   0  2048  10   10  0   9   0   0   8   0   7   0  4  0  2  0  1
f5   0  2048  10   5   3   2   1   0
f6   0  2048  10   8   10  7   4   3   1
f7   0  2048  10   7   9   11  4   2   0   1   1
f8   0  2048  10   0   0   0   0   7   0   0   0   0  2  0  0  0  1  1
f9   0  2048  10   10  9   8   7   6   5   4   3   2  1
f10  0  2048  10   10  0   9   0   8   0   7   0   6  0  5
f11  0  2048  10   10  10  9   0   0   0   3   2   0  0  1
f12  0  2048  10   10  0   0   0   5   0   0   0   0  0  3
f13  0  2048  10   10  0   0   0   0   3   1
f14  0  512   9    1   3   0   3   1   0   9  .333   180
f15  0  8192  9    1   1   90
f16  0  2048  9    1   3   0   3   1   0   6   1   0
f17  0  9     5   .1   8   1
f18  0  17    5   .1   10  1   6  .4
f19  0  16    2    1   7   10  7   6   5   4   2   1   1  1  1  1  1  1  1
f20  0  16   -2    0   30  40  45  50  40  30  20  10  5  4  3  2  1  0  0  0
f21  0  16   -2    0   20  15  10  9   8   7   6   5   4  3  2  1  0  0
f22  0  9    -2   .001 .004 .007 .003 .002 .005 .009 .006

i 12 0.1 3.0 6.8 5.06 1000 100 7000 16 0.2
i 12 0.13 2.9 6.8 5.02 1000 60 6000 30 0.2
i 12 3.5 2.6 6.8 11.09 2000 1000 200 5 0.1
i 99 0 8.1 2
e
</CsScore>
</CsoundSynthesizer>
