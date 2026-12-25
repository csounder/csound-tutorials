<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-organ-nyf.csd: Drawbar Organ
; René Nyffenegger. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
ifrq      =         cpspch(p5)

kenv      linseg    0, .01, p4, p3-.02, p4, .01, 0

a1        oscil     8, 1      * ifrq, 1
a2        oscil     8, 2      * ifrq, 1
a3        oscil     8, 2.9966 * ifrq, 1
a4        oscil     8, 4      * ifrq, 1
a5        oscil     3, 5.9932 * ifrq, 1
a6        oscil     2, 8      * ifrq, 1
a7        oscil     1, 10.0794 * ifrq, 1
a8        oscil     1, 11.9864 * ifrq, 1
a9        oscil     4, 16      * ifrq, 1

aorgan    =         kenv* (a1+a2+a3+a4+a5+a6+a7+a8+a9)

          outs      aorgan, aorgan
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1 .02 .01

t 0 30

i 1 0 1 .0061 7.00
i 1 0 1 .     7.04
i 1 0 1 .     7.07
i 1 0 1 .     7.10

i 1 1 1 . 7.00
i 1 1 1 . 7.03
i 1 1 1 . 7.05
i 1 1 1 . 7.09

i 1 2    1    .     7.00
i 1 2    0.05 .     7.03
i 1 2.05 0.95 .     7.04
i 1 2    1    .0061 7.07
</CsScore>
</CsoundSynthesizer>
