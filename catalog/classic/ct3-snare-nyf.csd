<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-snare-nyf.csd: Snare from Two Drums and Noise
; René Nyffenegger. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2
icps0     =         147
iamp      =         p4*0.7

icps1     =         2.0 * icps0

kcps      port      icps0, 0.007, icps1
kcpsx     =         kcps * 1.5

kfmd      port      0.0, 0.01, 0.7
aenv1     expon     1.0, 0.03, 0.5
kenv2     port      1.0, 0.008, 0.0
aenv2     interp    kenv2
aenv3     expon     1.0, 0.025, 0.5

a_        oscili    1.0, kcps, 1
a1        oscili    1.0, kcps * (1.0 + a_*kfmd), 1
a_        oscili    1.0, kcpsx, 1
a2        oscili    1.0, kcpsx * (1.0 + a_*kfmd), 1

a3        unirand   2.0
a3        =         a3 - 1.0
a3        butterbp  a3, 5000, 7500
a3        =         a3 * aenv2

asig      =         a1 + a2*aenv3 + a3*1.0
asig      =         asig * aenv1

          outs      asig*iamp, asig*iamp
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1
i 2 0.5 1 .641
i 2 1.5 1 .641
i 2 2.5 1 .641
i 2 3.5 1 .641

i 2 + 1 .641
i 2 + 1 .641
i 2 + 1 .641
i 2 + 1 .641
i 2 + 1 .641
</CsScore>
</CsoundSynthesizer>
