<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-resi-pluck.csd: A String through the dam Opcode
; Marc Resibois. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

ic1       init      1
ic2       init      10000
kthresh   init      5000
is1       init      1
is2       init      1

apluck    pluck     30000, 110, 110, 0, 3
aout      dam       apluck, kthresh, ic1, ic2, is1, is2
          outall    aout/32768

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1 0  ; BASIC WAVE TABLE

i 1 0 4
e
</CsScore>
</CsoundSynthesizer>
