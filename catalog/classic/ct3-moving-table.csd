<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-moving-table.csd: The Shape Moves
; Madanes. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kamp      linen     256, (p3/8), p3, (p3/8)
ktabmov   linseg    0, (p3/2), 512, (p3/3), 1024, (p3/6), 1536
awtosc    oscil     kamp, cpspch(p4), 1
aout      table     awtosc+256+ktabmov, 2, 0, 0, 1
          outall    aout*.427
          endin
</CsInstruments>
<CsScore>
f 1 0 513 10 1
f 2 0 513 3 -1 1 0 0 3 0 -10.5 0 6
i 1 0  8  8.00
i 1 10 10 8.09
i 1 15 5  9.01
e
</CsScore>
</CsoundSynthesizer>
