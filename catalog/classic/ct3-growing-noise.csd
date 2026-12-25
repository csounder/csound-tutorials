<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-growing-noise.csd: Noise Opens Up
; Joe Ciarcia. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
anoise    rand      .0305
ksweep    expon     20, p3, 7000
afilt     reson     anoise, 20, ksweep, 2
apole     reson     afilt, 20, ksweep, 2
          outall    apole
          endin
</CsInstruments>
<CsScore>
; lpf.sco

i 1 0 1
e
</CsScore>
</CsoundSynthesizer>
