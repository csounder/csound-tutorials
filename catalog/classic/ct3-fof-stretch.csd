<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-fof-stretch.csd: Stretch a Sound with fof
; Hans Mikelson. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

insnd     =         10
ibas      =         sr/ftlen(insnd)
kfund     =         38
kform     =         ibas

kphs      line      0, p3, 1
kgliss    line      0, p3, .5

kdur      =         2.5/kfund
kris      =         kdur/2.1
kdec      =         kris
iolaps    =         20
a1        fof2      .702, kfund, kform, 0, 0, kris, kdur, kdec, iolaps, insnd, 7, p3, kphs, kgliss
          outall    a1

          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1
f 7 0 8192 19 .5 1 270 1
f 10 0 131072 1 "hellorcb.aif" 0 0 1
i 1 0 12
; f7 0 8192 7 0 8192 1
; f10 0 131072 1 "hellorcb.aif" 0 0 1

; i1 0 8
</CsScore>
</CsoundSynthesizer>
