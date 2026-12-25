<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-udo-risset-clarinet.csd: Risset's Clarinet as an Opcode
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; RISSET'S CLARINET

; RissClar-Udo by Giorgio Zucco

          opcode    RissClar, a, kk

gisine1   ftgen     0, 0, 512, 7, -1, 200, -.5, 112, .5, 200, 1
gisine3   ftgen     0, 0, 512, 9, 1, 1, 0

kveloc, knote xin

kgate     linenr    kveloc, 0, .2, .01
a1        linen     255, .085, .75, 100
a1        poscil    a1, knote, gisine3
a1        table     a1+256, gisine1
          xout      a1*kgate
          endop

          instr     1

ilevel    =         15000*p5/127
ifreq     =         cpsmidinn(p4)

a1        RissClar  ilevel, ifreq

          outs      a1/44888, a1/44888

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
