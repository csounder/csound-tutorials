<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-fog-speeds.csd: fog Moves through a Sound
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
insnd     =         1
kfund     =         p5
iolaps    =         p5 * 2
ktrans    linseg    1, p3*.25, 1, p3*.25, 1.5, p3*.25, .5
kdur      =         .23
aspd      line      0, p3, 1
; ar     fog       xamp, xdens, xtrans, xspd, koct, kband, kris, kdur, kdec, iolaps, ifna, ifnb, itotdur[, iphs][, itmode]
a1        fog       p4, kfund, ktrans, aspd, 0, 0, kdur*.1, kdur, kdur*.1, iolaps, insnd, 2, p3, 0, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 131072 1 "hellorcb.aif" 0 4 0
f 2 0 1024 7 0 1024 1

i 1 0 10 .305 5
s
i 1 0 10 .153 50
s
i 1 0 10 .0305 500
e
</CsScore>
</CsoundSynthesizer>
