<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-molpiano.csd: Koto, Seven Notes
; Garth Molyneux. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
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
kbend     oscil1i   0.15, p6, p3, 4     ; ; p6 in oct.decimal
khz       =         cpsoct(koct+kbend)
khz2      =         cpsoct(koct2+kbend)
khz3      =         cpsoct(koct3+kbend)
khz4      =         cpsoct(koct4+kbend)
khz5      =         cpsoct(koct5+kbend)
aplk1     pluck     (p4*.42), khz, ihz, 6, 3, 1
          timout    0.0, p3*.2, resume  ; .002 not p3;
koto2:
aplk2     pluck     (p4*.62), khz2, ihz2, 6, 3, 1
          timout    0.0, p3*.4, resume  ; .004 not p3;
koto3:
aplk3     pluck     (p4*.62), khz3, ihz3, 6, 3, 1
          timout    0.0, p3*.6, resume  ; .005 not p3;
koto4:
aplk4     pluck     (p4*.62), khz4, ihz4, 6, 3, 1
          timout    0.0, p3*.8, resume  ; .007 not p3;
koto5:
aplk5     pluck     (p4*.62), khz5, ihz5, 6, 3, 1

resume:
asignal   =         aplk1+aplk2+aplk3+aplk4+aplk5
asig      envlpx    asignal, .001, p3, (p3*.001), 4, 1.02, .008
; asig          envlpx    asignal,.06,p3,(p3*.1),4,1.02,.008
          outall    asig
          endin
</CsInstruments>
<CsScore>
; KOTO SCORE FILE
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
f 6 0.0 512 10 1 1 1 1 1 1 1 1 1
; INSTRUMENT CARDS
i 1 0.00 20.5  .153 7.060 .05
i 1 0.00 20.5  .153 7.061 .10
i 1 0.00 20.5  .153 7.062 .15
i 1 0.00 20.75 .153 7.063 .2
i 1 0.00 20.75 .153 7.064 .25
i 1 0.00 20.5  .153 7.065 .3
i 1 0.00 20.5  .153 7.066 .35
e
</CsScore>
</CsoundSynthesizer>
