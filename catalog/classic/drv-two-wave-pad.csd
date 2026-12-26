<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-two-wave-pad.csd: First Cabbage Synthesizer
; Richard Boulanger. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; instrument will be triggered by keyboard widget
          instr     1
kGain     init      0.7    ; Gain, 0 to 1
kSawGain  init      0.7    ; Saw G, 0 to 1
kSawLFO   init      0.7    ; Saw LFO, 0 to 1
kSquareGain init      0.7  ; Square G, 0 to 1

kSquareLFO init      0.7   ; Square LFO, 0 to 1

kEnv      madsr     .1, .2, .6, .4
kLFO1     lfo       kSawLFO, 1, 1

aSaw      vco2      (p5/127*0dbfs)*.5, cpsmidinn(p4), 0
kLFO2     lfo       kSquareLFO, .6, 1

aSquare   vco2      (p5/127*0dbfs)*.5, cpsmidinn(p4), 10
aMix      =         aSaw*(kSawGain*kLFO1) + aSquare*(kSquareGain*kLFO2)
          outs      aMix*kEnv*kGain, aMix*kEnv*kGain
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.55 48 100
i 1 0.6 0.55 55 80
i 1 1.2 0.55 60 90
i 1 1.8 0.55 63 85
i 1 2.4 0.55 67 95
i 1 3   0.55 72 110
i 1 3.6 0.55 70 90
i 1 4.2 1.1  67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
