<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-notch-sweep.csd: A Notch Passes By
; Erik Spjut. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kfreq     expseg    5*p4, p3/2, 0.9*p4, p3/2, 5*p4
a1        oscil     .61, p4, 1
a2        butterbr  a1, kfreq, kfreq/5
          outall    a2
          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1 1 1 1
i 1 0 30 220
</CsScore>
</CsoundSynthesizer>
