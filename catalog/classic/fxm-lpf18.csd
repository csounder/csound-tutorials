<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-lpf18.csd: A Filter with Distortion Inside
; Kevin Conder. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; lpf18.orc

; Instrument #1.
          instr     1
; Note that its amplitude (kamp) ranges from 0 to 1.
kamp      init      1
kcps      init      440
knh       init      3
ifn       =         1
abuzz     buzz      kamp, kcps, knh, ifn

; Vary the cutoff frequency (kfco) from 300 to 3,000 Hz.
kfco      line      300, p3, 3000
kres      init      0.8
kdist     init      0.3
aout      lpf18     abuzz, kfco, kres, kdist

          outall    aout * .916
          endin

; lpf18.orc
</CsInstruments>
<CsScore>
; lpf18.sco
; Written by Kevin Conder, with help from Iain Duncan
; Table #1, a sine wave.
f 1 0 16384 10 1

; Play Instrument #1 for four seconds.
i 1 0 4
e
; lpf18.sco
</CsScore>
</CsoundSynthesizer>
