<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-flanger-four.csd: Four Flangers with Random Delays
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.12.8_flanger_quad

          instr     1
a1, a2    diskin2   "drums_loop.aif", 1, 0, 1

idepth    =         p4
irate     =         p5
kfeed     =         p6

; valori random per delay
adel1     randh     idepth/10, (irate*1.2)/10
adel2     randh     idepth/10, irate/10
adel3     randh     idepth/10, (irate*2)/10
adel4     randh     idepth/10, irate/20

klfo      oscili    .01, .05, 1  ; Lfo

aflang1   flanger   a1, adel1+klfo, kfeed
aflang2   flanger   a2, adel2+klfo, kfeed
aflang3   flanger   a1, adel3+klfo, kfeed
aflang4   flanger   a2, adel4+klfo, kfeed

          outs      ((aflang1+aflang2+a1)*.5)*.82, ((aflang3+aflang4+a2)*.5)*.82

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

i 1 0 4 .1 1 .1
s
i 1 0 4 .2 2 .3
s
i 1 0 4 .3 3 .4
s
i 1 0 4 .2 4 .5
s
</CsScore>
</CsoundSynthesizer>
