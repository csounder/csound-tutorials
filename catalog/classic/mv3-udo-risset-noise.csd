<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-udo-risset-noise.csd: Risset's Noise Band as an Opcode
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; RissNoise-Udo by Giorgio Zucco

          opcode    RissNoise, a, ik

gitemp1   ftgen     0, 0, 8192, 10, 1
gitemp2   ftgen     0, 0, 8192, 7, -1, 8192, 1
gitemp3   ftgen     0, 0, 8192, 7, 1, 4096, 1, 0, -1, 4096, -1
gitemp4   ftgen     0, 0, 8192, 21, 1

iveloc, knote xin

kenv      linsegr   0, .01, iveloc, 1, iveloc, 2, iveloc*.2, .25, 0
aosc      poscil    kenv, 440, gitemp4
kenv      expon     2, 1, .01
aosc2     butterbp  aosc, knote, knote * kenv
aosc2     butterbp  aosc2, knote, knote * kenv
aosc      balance   aosc2, aosc
aosc      =         aosc * .7
          xout      aosc

          endop

          instr     1
ilevel    =         22000*p5/127
ifreq     =         cpsmidinn(p4)

a1        RissNoise ilevel, ifreq

          outs      a1/48907, a1/48907

          endin
</CsInstruments>
<CsScore>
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
