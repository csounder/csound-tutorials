<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-loop-of-harmonics.csd: A Loop of Bent Harmonics
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0
          instr     1
inum      =         1
loop:
idur      random    5, 10
iranddev  random    -inum/10, inum/10
          event_i   "i", 2, 0, idur, (inum+iranddev)*55
          loop_lt   inum, 1, 11, loop
          endin

          instr     2
asin      oscils    0dbfs/10, p4, 0
aout      linen     asin, p3/2, p3, p3/2
          outall    aout
          endin
</CsInstruments>
<CsScore>
i 1 0 .1
e
</CsScore>
</CsoundSynthesizer>
