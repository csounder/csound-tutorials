<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-zucco-flanger.csd: Three Flangers
; Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.12.7_flanger

          instr     1

a1        vco2      .2, 55, 0  ; sawtooth
a2        vco2      .2, 220, 0

asum      sum       a1, a2

idepth    =         p4         ; profonditâ¡
irate     =         p5         ; velocitâ¡ LFO

adel1     poscil    idepth/2000, irate/2000, 1
adel2     poscil    idepth/2000, irate/1000, 1

kfeedback =         p6         ; feedback

aflang1   flanger   asum, adel1, kfeedback
aflang2   flanger   asum, adel2, kfeedback

          outs      ((aflang1+asum)*.5)*.45, ((aflang2+asum)*.5)*.45

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

i 1 0 5 20 1 .1
s
i 1 0 5 20 20 .4
s
i 1 0 5 40 40 .9
s
</CsScore>
</CsoundSynthesizer>
