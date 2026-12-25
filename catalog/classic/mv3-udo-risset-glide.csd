<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-udo-risset-glide.csd: Risset's Glissando as an Opcode
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; RissGliss-Udo by Giorgio Zucco

          opcode    RissGliss, a, iki

iamp, kfreq, ifunc xin

; irise

irise     =         .5
kenv1     expseg    .01, irise, iamp*1200, 1000-irise, 1
k1        randi     kfreq*.05, 1, .2/(1000)
k2        randi     kfreq*.25, .1, .3/(1000)
a1        oscili    kenv1, kfreq+k1+k2, ifunc
kenv11    expseg    .01, irise, iamp*.83*1200, 1000-irise, 1
k11       randi     kfreq*.05*1.154, 1, .2/(1000)
k12       randi     kfreq*.25*1.154, .1, .3/(1000)
a11       oscili    kenv11, kfreq*1.154+k11+k12, ifunc
kenv21    expseg    .01, irise, iamp*.33*1200, 1000-irise, 1
k21       randi     kfreq*.051*.417, 1, .2/(1000)
k22       randi     kfreq*.25*1.417, .1, .3/(1000)
a21       oscili    kenv21, kfreq*1.417+k21+k22, ifunc
kenv31    expseg    .01, irise, iamp*.67*1200, 1000-irise, 1
k31       randi     kfreq*.05*1.604, 1, .2/(1000)
k32       randi     kfreq*.25*1.604, .1, .3/(1000)
a31       oscili    kenv31, kfreq*1.604+k31+k32, ifunc
kenv41    expseg    .01, irise, iamp*1200, 1000-irise, 1
k41       randi     kfreq*.05*2.521, 1, .2/(1000)
k42       randi     kfreq*.25*2.521, .1, .3/(1000)
a41       oscili    kenv41, kfreq*2.521+k41+k42, ifunc
kenv51    expseg    .01, irise, iamp*.33*1200, 1000-irise, 1
k51       randi     kfreq*.05*2.792, 1, .2/(1000)
k52       randi     kfreq*.25*2.792, .1, .3/(1000)
a51       oscili    kenv51, kfreq*2.792+k51+k52, ifunc
kenv61    expseg    .01, irise, iamp*.33*1200, 1000-irise, 1
k61       randi     kfreq*.05*3.383, 1, .2/(1000)
k62       randi     kfreq*.25*3.383, .1, .3/(1000)
a61       oscili    kenv61, kfreq*3.383+k61+k62, ifunc
a1        =         (a1+a11+a21+a31+a41+a51+a61)*.01

; kenv71 expseg .01, irise, 1, 100*.5, 1, 100*.5-irise, 1

; kdeclick linsegr  0,.1,1,.3,.5,0.001,.01
kdeclick  linsegr   0.01, 0.01, 1, 0.33*1, 0

          xout      (a1)*kdeclick*.02  ; write output

          endop

          instr     1
iamp      =         15000*p5/127

ifreq     =         cpsmidinn(p4)

a1        RissGliss iamp, ifreq, 1

          outs      a1/32768, a1/32768

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
