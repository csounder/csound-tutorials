<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-udo-risset-ring.csd: Risset's Ring Modulation as an Opcode
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; RissRing-Udo by Giorgio Zucco

          opcode    RissRing, a, kk

gitemp2   ftgen     0, 0, 512, 7, 0, 43, 1, 171, 1, 84, -1, 171, -1, 43, 0
gitemp3   ftgen     0, 0, 512, 9, 1, 1, 0

kveloc, knote xin
kgate     linenr    kveloc/2, 0, .2, .01
a1        expseg    .2, 2.3, 1, 1-.01, .001
a1        oscili    a1, knote, gitemp3
a2        oscili    10000, 1500, gitemp2
aout      =         (a1*a2)*.001
          xout      aout*kgate

          endop

          instr     1
ilevel    =         15000*p5/127
ifreq     =         cpsmidinn(p4)

a1        RissRing  ilevel, ifreq

k1        madsr     0.000000001, 2, 1.3, 1

          outs      a1/204800, a1/204800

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
