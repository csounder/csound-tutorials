<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-udo-risset-drum.csd: Risset's Drum as an Opcode
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; RissDrum-Udo by Giorgio Zucco

          opcode    RissDrum, a, kk

gitemp1   ftgen     0, 0, 512, 9, 1, 1, 0
gitemp2   ftgen     0, 0, 512, 5, 4096, 512, 1
gitemp3   ftgen     0, 0, 512, 9, 10, 1, 0, 16, 1.5, 0, 22, 2, 0, 23, 1.5, 0
gitemp4   ftgen     0, 0, 512, 9, 1, 1, 0
gitemp5   ftgen     0, 0, 512, 5, 256, 512, 1

kveloc, knote xin

kgate     linenr    kveloc/2, 0, .2, .01
i1        =         6000*.3
i2        =         500*.1
i3        =         1
i4        =         6000*.8
i5        =         500
a1        randi     6000, 4000
a1        poscil    a1, i3, gitemp2
a1        poscil    a1, 3000, gitemp1
a2        poscil    i1, i3, gitemp2
a2        poscil    a2, knote*.01, gitemp3
a3        poscil    i4, i3, gitemp5
a3        poscil    a3, knote, gitemp4
aout      =         (a1+a2+a3)*.0001
          xout      aout*kgate

          endop

          instr     1
ilevel    =         15000*p5/127
ifreq     =         cpsmidinn(p4)

a1        RissDrum  ilevel, ifreq

k1        madsr     0.000000001, 2, 1.3, 1

          outs      a1/32768, a1/32768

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
