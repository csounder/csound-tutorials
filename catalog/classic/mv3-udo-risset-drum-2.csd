<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-udo-risset-drum-2.csd: Risset's Second Drum as an Opcode
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; RissDrum2-Udo by Giorgio Zucco

          opcode    RissDrum2, a, kk

gitemp1   ftgen     0, 0, 512, 5, 1, 512, .004
gitemp2   ftgen     0, 0, 512, 5, 1, 512, .00012
gitemp3   ftgen     0, 0, 512, 9, 10, 1, 0, 16, 1.5, 0, 22, 2, 0, 23, 1.5, 0
gitemp4   ftgen     0, 0, 512, 9, 1, 1, 0

kveloc, knote xin

kgate     linenr    kveloc/2, 0, .2, .01

i3        =         23000/2
i4        =         23000/6
i5        =         3000/2.5

a1        oscili    i3, 1, gitemp2
a1        randi     a1, 400
a1        oscili    a1, 500, gitemp4
a2        oscili    i4, 1, gitemp2
a2        oscili    a2, knote*.1, gitemp3
a3        oscili    i5, 1, gitemp1
a3        oscili    a3, knote, gitemp4
a4        linseg    1, 1-.05, 1, .05, 0, .01, 0
aout      =         (a4*(a1+a2+a3))*.0002
          xout      aout*kgate

          endop

          instr     1
ilevel    =         15000*p5/127
ifreq     =         cpsmidinn(p4)

a1        RissDrum2 ilevel, ifreq

          outs      a1/46811, a1/46811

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
