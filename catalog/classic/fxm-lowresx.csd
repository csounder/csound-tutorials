<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-lowresx.csd: A Stack of Low-Pass Filters
; Kevin Conder. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; lowresx.orc
; Written by Kevin Conder
; Initialize the global variables.

; Instrument #1 - play the sawtooth waveform through a
; stack of filters.
          instr     1
; Use a nice sawtooth waveform.
asig      diskin2   "dl_break2.aif", 1, 0, 1
asig      =         asig*32768

; Vary the cutoff frequency from 30 to 300 Hz.
kcutoff   line      30, p3, 300
kresonance =         3
inumlayer =         2

alr       lowresx   asig, kcutoff, kresonance, inumlayer

; It gets loud, so clip the output amplitude to 30,000.
a1        clip      alr, 1, 20000
          outall    a1/32768
          endin

; lowresx.orc
</CsInstruments>
<CsScore>
; lowresx.sco
; Written by Kevin Conder
; Table #1, a sine wave for the vco opcode.
f 1 0 16384 10 1

; Play Instrument #1 for two seconds.
i 1 0 8
e
; lowresx.sco
</CsScore>
</CsoundSynthesizer>
