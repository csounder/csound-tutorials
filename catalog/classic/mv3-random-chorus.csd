<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-random-chorus.csd: Chorus from Shy to Seasick
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Esempio Cap.12.6_chorus

          instr     1

a1        diskin2   "guitar.wav", 1, 0, 1

idepth    =         p4
irate     =         p5

k1        randomi   .01, idepth, irate
adel1     vdelay    a1, k1, 1000

k2        randomi   .01, idepth*0.1, irate*0.1
adel2     vdelay    a1, k2, 1000

k3        randomi   .01, idepth*0.2, irate*0.2
adel3     vdelay    a1, k3, 1000

k4        randomi   .01, idepth*0.3, irate*0.3
adel4     vdelay    a1, k4, 1000

k5        randomi   .01, idepth*0.4, irate*0.4
adel5     vdelay    a1, k5, 1000

k6        randomi   .01, idepth*0.5, irate*0.5
adel6     vdelay    a1, k6, 1000

k7        randomi   .01, idepth*0.6, irate*0.6
adel7     vdelay    a1, k7, 1000

k8        randomi   .01, idepth*0.7, irate*0.7
adel8     vdelay    a1, k8, 1000

aenv      linseg    0, 0.02, 1, p3 - 0.05, 1, 0.02, 0, 0.01, 0

          outs      (((adel1+adel2+adel3+adel4)*aenv)*.3)*.78, (((adel5+adel6+adel7+adel8)*aenv)*.3)*.78

          endin
</CsInstruments>
<CsScore>
i 1 0 4 .1 .3
s
i 1 0 4 1 2
s
i 1 0 4 4 4
s
i 1 0 4 5 16
s
i 1 0 4 18 18
s
</CsScore>
</CsoundSynthesizer>
