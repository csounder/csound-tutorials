<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-udo-risset-flute.csd: Risset's Flute as an Opcode
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; RissFlute-Udo by Giorgio Zucco

          opcode    RissFlute, a, kk

gitemp1   ftgen     0, 0, 512, 9, 1, .26, 0
gitemp2   ftgen     0, 0, 512, 10, 1, .4, .2, .1, .1, .05

kamp, kfreq xin

k1        randi     (kamp*.01), 5
k1        =         k1 + kamp
k2        poscil    k1, 1/.24, gitemp1
k2        =         k2 + .74
a1        oscili    k2, kfreq, gitemp2
kdeclick  linsegr   0.1, 0.01, 1, 0.33*1, 0
          xout      a1*kdeclick
          endop

          instr     1

ilevel    =         15000*p5/127
ifreq     =         cpsmidinn(p4)

a1        RissFlute ilevel, ifreq

k1        madsr     0.5, 2, 1.3, 1

          outs      (a1*k1)/58514, (a1*k1)/58514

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
