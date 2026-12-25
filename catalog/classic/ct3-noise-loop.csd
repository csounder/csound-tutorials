<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-noise-loop.csd: Tuned Noise in a Loop
; René Nyffenegger. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
ifreq     =         cpspch(p5)
iampl     =         p4

kenv      expseg    .0001, .01, iampl, p3-.01, .0001
arand     rand      kenv
asig      reson     arand, ifreq, ifreq/25, 1
asigb     balance   asig, arand
          outall    asigb/32768
          endin
</CsInstruments>
<CsScore>
i 1 0 4 9000 9.00
i 1 1 4 9000 9.02
i 1 2 4 9000 9.04
i 1 3 4 9000 9.05
</CsScore>
</CsoundSynthesizer>
