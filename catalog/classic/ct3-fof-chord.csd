<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-fof-chord.csd: Four fof Voices Slide
; Paris Smaragdis. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

kgl1      oscil     cpspch(p4), 1/p3, 2
kv        randh     1, 10

asig      fof       .397, kgl1+kv, 650, 1, 40, .003, .01, .007, 4, 1, 1, p3

          outall    asig/2
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
f 2 0 1024 8 .01 256 .3 256 1 356 1 156 .01

i 1 0 10 7.11
i 1 . .  7.07
i 1 . .  7.04
i 1 . .  7.00
e
</CsScore>
</CsoundSynthesizer>
