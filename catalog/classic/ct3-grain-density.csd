<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-grain-density.csd: From One Grain to a Tone
; Paris Smaragdis. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kdens     line      1, p3, 2000
agr       grain     .778, 0, 1000, 0, kdens, .005, 1, 2, 2
          outall    agr
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
f 2 0 1024 20 6

i 1 0 3
</CsScore>
</CsoundSynthesizer>
