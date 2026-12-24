<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-phrase-19.csd: Phrase Loops 5: a Filter that Follows
; Jim Aiken. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giSine    ftgen     0, 0, 4096, 10, 1
giPitches ftgen     0, 0, 8, -2, 9.00, 9.00, 9.04, 9.04, 9.07, 9.07, 9.04, 8.00
giStepLen ftgen     0, 0, 8, -2, 1, 1, 1, 1, 1, 1, 2, 4
giDurations ftgen     0, 0, 8, -2, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 1, 1
gkMetro   init      0
gkFiltLFO init      0

; a metronome:
          instr     1
gkMetro   metro     p4
          endin

; a phrase player:
          instr     2
iseqlength =         p4
kstepnum  init      0
ksteplen  init      1
kpitch    init      9.00
kdur      init      0.5
kwait     init      1

kpan      lfo       0.5, 2.3
kpan      =         kpan + 0.5

kfiltlfo  lfo       1000, 0.4
gkFiltLFO =         kfiltlfo + 1000

          if (gkMetro == 1) then
          if (kwait == 0) then
kpitch    table     kstepnum, giPitches
kdur      table     kstepnum, giDurations
          event     "i", 11, 0, kdur, 0.25, kpitch, kpan
ksteplen  table     kstepnum, giStepLen
kwait     =         ksteplen - 1
kstepnum  =         kstepnum + 1
          if (kstepnum >= iseqlength) then
kstepnum  =         0
          endif
          else
kwait     =         kwait - 1
          endif
          endif
          endin

; a filtered sawtooth:
          instr     11
idur      =         p3
iamp      =         p4
ifrq      cps2pch   p5, 12
ipan      =         p6

kamp      linsegr   iamp, idur, 0.1, 0.5, 0
asig      vco2      kamp, ifrq, 0
afilt     moogvcf   asig, gkFiltLFO + 500, 0.4

aoutL, aoutR pan2      afilt, ipan
          outs      aoutL*3.8, aoutR*3.8
          endin
</CsInstruments>
<CsScore>
; run the metronome for 16 seconds
i 1 0 16 2
;   play the sequence:
i 2 0    16  7
</CsScore>
</CsoundSynthesizer>
