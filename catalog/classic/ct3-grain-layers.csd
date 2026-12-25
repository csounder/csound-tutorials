<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-grain-layers.csd: Layers of Grain
; Paris Smaragdis. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1
ktri      oscil     10000, 1/p3, 3
a1        grain     ktri, 1000, 1000, 100, 100, .1, 1, 2, 1
a2        grain     ktri, 1000, 600, 50, 80, .1, 1, 2, 1
a3        grain     ktri, 1000, 200, 10, 130, .1, 1, 2, 1
a4        line      0, p3, 1
a5        pow       a4, 2
a6        vdelay    (a1+a2+a3), a5, 1.1
a7        reverb    a6, 1.5
          outall    ((a6*(a5-.1) + a7*(.9-a5-.1)/4))/64251
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
f 2 0 1024 20 6
f 3 0 1024 20 3

i 1 0 5
e
</CsScore>
</CsoundSynthesizer>
