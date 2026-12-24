<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-interval-trainer.csd: Interval Trainer
; Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     intervalTester
kcps      =         p4
k1        linen     1, .2, p3, .3
a1        oscili    .854, p4, 1
          outall    a1 * k1
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1
i "intervalTester" 2 2 261.625565
i "intervalTester" 4 2 493.883301
</CsScore>
</CsoundSynthesizer>
