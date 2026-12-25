<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-udo-chowning-piano.csd: Chowning Piano
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          opcode    CHOWPiano, a, kki

kamp, kcps, ifunc xin

; gitemp100  ftgen 0,0 ,128 ,7, 0, 128 , 1

kndx      expon     1, .3, .01

a1        foscili   kamp, kcps, 1, 12, kndx, ifunc
a2        foscili   kamp, kcps + .1, 1, 12, kndx, ifunc
a3        foscili   kamp, kcps - .1, 1, 12, kndx, ifunc

aosc      =         a1 + a2 + a3
kenv      mxadsr    .01, .1, .8, .1
aosc      =         aosc * .5

aout      =         aosc*kenv

          xout      aout

          endop

          instr     1

iampmidi  =         3000*p5/127
ifreq     =         cpsmidinn(p4)

a1        CHOWPiano iampmidi, ifreq, 1

          outs      a1/11299, a1/11299

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1
f 2 0 4096 10 1 2 3 1 1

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
