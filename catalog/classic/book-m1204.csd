<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-m1204.csd: Pluck with Another Buffer
; Eduardo Reck Miranda. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; 1203a.orc
          instr     1204
; p4      =         amplitude of pulse
; p5      =         fundamental frequency
; p6      =         size of the buffer for 1 cycle of samples (in Hz)

kenv      expseg    0.0001, p3*0.001, p4, p3*0.499, p4, p3*0.5, 0.0001
a1        pluck     kenv, p5, p6, 0, 1
          outall    a1/32768
          endin
</CsInstruments>
<CsScore>
; pluck.sco
; p-fields:
; p4 = amplitude of pulse
; p5 = frequency
; p6 = size of the buffer for 1 cycle of samples (in Hz)
i 1204 0 2 20000 440 440
i 1204 2 2 20000 220 220
i 1204 4 2 20000 110 110
</CsScore>
</CsoundSynthesizer>
