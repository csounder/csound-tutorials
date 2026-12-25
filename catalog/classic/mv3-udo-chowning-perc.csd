<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-udo-chowning-perc.csd: Chowning Percussion
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    CHOWPerc, a, kki

kamp, kcps, ifunc xin

keg       expseg    .001, .01, 1, .1, .8, 999, .001
keg       linenr    keg * kamp, .01, .333, .05
kmeg      expseg    .001, .01, 12000/1000, .25, .2, 999, .001
a1        foscili   keg, kcps, 1, 1.4, kmeg, 1
          xout      a1
          endop

          instr     1

iampmidi  =         9000*p5/127
ifreq     =         cpsmidinn(p4)

a1        CHOWPerc  iampmidi, ifreq, 1
          outs      a1/32768, a1/32768
          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1
f 2 0 4096 10 1 2 3 1 1
f 3 0 4096 7 0 512 1 512 0 512 1 1024 -1 512 0 512 -1 512 0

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
