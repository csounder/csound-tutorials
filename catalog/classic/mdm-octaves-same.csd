<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-octaves-same.csd: All Octaves Sound the Same
; Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.
; synth waveform
giwave    ftgen     1, 0, 1024, 10, 1, 1, 1, 1
; blending window
giblend   ftgen     2, 0, 1024, -19, 1, 0.5, 270, 0.5

; Instrument #1 - use hsboscil in a MIDI instrument.
          instr     1
ibase     =         cpsoct(6)
ioctcnt   =         5

; all octaves sound alike.
itona     =         octmidinn(p4)
; velocity is mapped to brightness
ibrite    =         .861*p5/127

; Map an exponential envelope for the amplitude.
kenv      expon     1, 1, .1

asig      hsboscil  kenv, itona, ibrite, ibase, giwave, giblend, ioctcnt
          outall    asig*.3
          endin
</CsInstruments>
<CsScore>
; Play Instrument #1 for 1 minute

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
