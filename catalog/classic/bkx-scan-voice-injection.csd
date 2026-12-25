<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-scan-voice-injection.csd: FM with a Waveform that Hears a Voice
; Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FM instrument with scanned wavetable as source f8
          instr     1
i1        =         cpsmidinn(p4)
a1        foscili   5000, i1, 1, 1, .01, 8
; a2 foscili 2000, i1/2, 1, .5, .01, 8
; a1 oscil3 2000, i1, 8

          outall    a1/148945
          endin

; Vibrating structure with audio injection
          instr     2
a0        diskin2   "fox.wav", 1, 0, 1  ; the live input
a0        =         a0*32768
a00       =         a0
; a0 soundin "sp_hamlet.aif"
a0        =         a0/32000
          scanu     1, .01, 6, 2, 3, 4, 5, 2, .01, .1, -.05, .1, .5, 0, 0, a0, 0, -8
          endin
</CsInstruments>
<CsScore>
; Initial condition
f 1 0 128 7 0 64 0 64 0
; Masses
f 2 0 128 -7 1 128 1
; Spring matrix
f 3 0 16384 -23 "circularstring-128"
; Centering force
f 4 0 128 -7 0 64 2 64 0
; Damping
f 5 0 128 -7 1 128 1
; Initial velocity
f 6 0 128 -7 -.0 128 .0
; Trajectory
f 7 0 128 -7 0 128 128
; sine
f 8 0 128 10 1

i 2 0 14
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
</CsScore>
</CsoundSynthesizer>
