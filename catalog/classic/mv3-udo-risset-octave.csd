<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-udo-risset-octave.csd: Risset's Endless Octaves as an Opcode
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; RissOctave-Udo by Giorgio Zucco

          opcode    RissOctave, a, kkki

gitemp2   ftgen     0, 0, 128, 8, 0, .5, 0, 63.5, 1, 63.5, 0, .5, 0

kamp, kfreq, krate, ifunc xin

; irise

iphsoff   =         (65/5)*.01

ka1       =         kamp
iph1      =         0
kamp1     poscil    ka1, krate, gitemp2, iph1
kfreq1    =         kfreq
asig1     poscil    kamp1, kfreq1, ifunc

ka2       =         kamp
iph2      =         iph1+iphsoff
kamp2     poscil    ka2, krate, gitemp2, iph2
kfreq2    =         kfreq*2
asig2     poscil    kamp2, kfreq2, ifunc

ka3       =         kamp
iph3      =         iph2+iphsoff
kamp3     poscil    ka3, krate, gitemp2, iph3
kfreq3    =         kfreq*3
asig3     poscil    kamp3, kfreq3, ifunc

ka4       =         kamp
iph4      =         iph3+iphsoff
kamp4     poscil    ka4, krate, gitemp2, iph4
kfreq4    =         kfreq*4
asig4     poscil    kamp4, kfreq4, ifunc

ka5       =         kamp
iph5      =         iph4+iphsoff
kamp5     poscil    ka5, krate, gitemp2, iph5
kfreq5    =         kfreq*5
asig5     poscil    kamp5, kfreq5, ifunc

add       =         asig1+asig2+asig3+asig4+asig5
; kenv      linseg    0,p3/2,1,p3/2,0
aout      =         add
kdeclick  linsegr   0.01, 0.01, 1, 0.33*1, 0
          xout      aout*.5*kdeclick
          endop

          instr     1

ilevel    =         15000*p5/127
ifreq     =         cpsmidinn(p4)

a1        RissOctave ilevel, ifreq, .1, 1

          outs      a1/66873, a1/66873

          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1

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
