<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-lowres.csd: Loop through a Resonant Low-Pass
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; lowres.orc
; Initialize the global variables.

; Instrument #1.
          instr     1
; Use a nice sawtooth waveform.
asig      diskin2   "dl_break2.aif", 1, 0, 1

; Vary the cutoff frequency from 30 to 300 Hz.
kcutoff   line      30, p3, 300
kresonance =         p4

; Apply the filter.
a1        lowres    asig*.4, kcutoff, kresonance

          outall    a1*.86
          endin

; lowres.orc
</CsInstruments>
<CsScore>
i 1 0 7 10
i 1 8 7 3
e
</CsScore>
</CsoundSynthesizer>
