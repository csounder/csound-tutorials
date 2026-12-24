<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-pno1.csd: Koto and Piano
; Garth Molyneux. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; BASIC KOTO ORCHESTRA FILE
; P3 = DURATION        P4 = AMPLITUDE
; P5 = PITCH IN PCH    P6 = PITCH BEND IN OCT.DECIMAL

          instr     1
ihz       =         cpspch(p5)
ihz2      =         ihz * 2.0006
ihz3      =         ihz * 1.9999
ihz4      =         ihz * 1.0005
ihz5      =         ihz * .9998
koct      init      octcps(ihz)
koct2     init      octcps(ihz2)
koct3     init      octcps(ihz3)
koct4     init      octcps(ihz4)
koct5     init      octcps(ihz5)
kbend     oscil1i   0.00, p6, p3, 4  ; ; p6 in oct.decimal
khz       =         cpsoct(koct+kbend)
khz2      =         cpsoct(koct2+kbend)
khz3      =         cpsoct(koct3+kbend)
khz4      =         cpsoct(koct4+kbend)
khz5      =         cpsoct(koct5+kbend)
ibuf      =         (p5 < 7.00 ? ihz : ihz/2)
aplk1     pluck     (p4*.62), khz, ibuf, 6, 4, 1, 1.003
          timout    0.0, .002, resume
koto2:
aplk2     pluck     (p4*.52), khz2, ibuf, 6, 3, 1
          timout    0.0, .004, resume
koto3:
aplk3     pluck     (p4*.52), khz3, ibuf, 6, 3, 1
          timout    0.0, .005, resume
koto4:
aplk4     pluck     (p4*.62), khz4, ibuf, 6, 4, 1, 1.001
          timout    0.0, .007, resume
koto5:
aplk5     pluck     (p4*.62), khz5, ibuf, 6, 4, 1, 1.001
resume:
asignal   =         aplk1+aplk2+aplk3+aplk4+aplk5
asig      envlpx    asignal, .06, p3, (p3*.1), 7, .66, .008
          outall    asig
          endin
</CsInstruments>
<CsScore>
; PIANO SCORE FILE
; SINE WAVE
f 1 0.0 512 10 1
; LINEAR RISE
f 2 0.0 513 7 0 513 1
; LINEAR FALL
f 3 0.0 513 7 1 513 0
; EXPONENTIAL RISE
f 4 0.0 513 5 .001 513 1
; EXPONENTIAL RISE
f 5 0.0 513 5 1 513 .001
; BUZZ-LIKE WAVE
f 6 0.0 512 10 1 .5 .33 .25 .20 .167 .143
; ATTACK FUNCTION
f 7 0.0 513 8 0 100 0 28 0 200 1 185 1
; INSTRUMENT CARDS
i 1 0.00 5.0 .549 6.109 0.00
s
f 0 1
s
i 1 0.02 5.0 .168  9.110  0.00
i 1 0.01 5.0 .168  10.080 0.00
i 1 0.09 5.0 .168  10.090 0.00
i 1 0.07 5.0 .168  11.010 0.00
i 1 0.06 5.0 .168  11.020 0.00
i 1 0.04 5.0 .168  11.060 0.00
i 1 0.02 5.0 .0763 10.110 0.00
i 1 0.01 5.0 .0763 11.080 0.00
i 1 0.09 5.0 .0763 11.090 0.00
i 1 0.07 5.0 .0763 12.010 0.00
i 1 0.06 5.0 .0763 12.020 0.00
i 1 0.04 5.0 .0763 12.060 0.00
s
e
</CsScore>
</CsoundSynthesizer>
