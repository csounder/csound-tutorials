<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-lpf18.csd: Three Poles and Some Dirt
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; Instrument #1.
          instr     1
; Generate a sine waveform.
; Note that its amplitude (kamp) ranges from 0 to 1.
kamp      init      1
kcps      init      440
knh       init      3
ifn       =         1
asine     buzz      kamp, kcps, knh, ifn

; Filter the sine waveform.
; Vary the cutoff frequency (kfco) from 300 to 3,000 Hz.
kfco      line      300, p3, 3000
kres      init      0.8
kdist     =         p4
ivol      =         p5
aout      lpf18     asine, kfco, kres, kdist

          outall    aout * ivol
          endin
</CsInstruments>
<CsScore>
; Table #1, a sine wave.
f 1 0 16384 10 1

; different distortion and volumes to compensate
i 1 0   4 0.2 .916
i 1 4.5 4 0.9 .824
e
</CsScore>
</CsoundSynthesizer>
