<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-gauss-panner.csd: Gaussian Impulses in Motion
; Peiman Khosravi. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     test

kpan      linseg    0, .2, 0, .2, 2, .1, 0, .1, 2, .1, 0, 3, 0
aamp      linseg    0, .2, 0, 1, 1, .1, 0, .1, .5, .1, 0
kpitch    linseg    20, .2, 405, .1, 400, .1, 431, .1, 300, .1, 410, 1, 400
; printk2 kpitch

aout      gausstrig 10000, kpitch, .03
; kpan = kpan+1

; printk2 kpan
          if kpan<=1 then
kpan1     =         1-kpan
          else
kpan2     =         kpan-1
          endif

kprev1    init      0
knew1     =         kpan1
          if kprev1 == 1 && knew1 < 1 then
kzero1    =         1
          reinit    decay1
          endif
kprev1    =         knew1

kprev2    init      0
knew2     =         kpan2
          if kprev2 == 1 && knew2 < 1 then
kzero2    =         1
          reinit    decay2
          endif
kprev2    =         knew2

kzero1    init      0

decay1:
atrace1   expseg    1, 10, 0.000001
atrace1   =         atrace1*kzero1
          rireturn

kzero2    init      0

decay2:
atrace2   expseg    1, 10, 0.000001
atrace2   =         atrace2*kzero2
          rireturn

ktrace1   =         1
ktrace2   =         1

atrace1   =         aout*atrace1*ktrace1
atrace2   =         aout*atrace2*ktrace2

aoutL, aoutR pan2      aout*aamp, kpan*.5, 2

; printk2 kpan1
; printk2 kpan2

atraceL   =         (atrace1*(1-kpan1))+(aoutL)
atraceR   =         (atrace2*(1-kpan2))+(aoutR)

          outs      atraceL/13653, atraceR/13653
; outs aoutL, aoutR

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1

i "test" 0 30
</CsScore>
</CsoundSynthesizer>
