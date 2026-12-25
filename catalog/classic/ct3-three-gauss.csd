<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-three-gauss.csd: Three Sines and Chance
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1
          seed      p7
k1        gauss     p5
k2        gauss     p6
aenv      linseg    1, p3-.05, 1, .05, 0, .01, 0
a1        oscili    p4/2, 333, 1
a2        oscili    p4/2, 333+k1, 1
a3        oscili    p4/2, 333+k2, 1
          outall    (a1+a2+a3)*aenv
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1

i 1 0 2 .58 3000 5 10000
i 1 4 2 .58 3000 5 5000
</CsScore>
</CsoundSynthesizer>
