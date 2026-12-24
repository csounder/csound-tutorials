<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-random-notes.csd: A Note Generator
; Unknown author. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giSine    ftgen     0, 0, 65537, 10, 1

; generate a melody with random note numbers
          instr     2
iLow      =         p4                ; lowest note for random selection
iHigh     =         p5                ; highest note for random selection
kbpm      =         p6                ; tempo in beats per minute
ktempo    =         kbpm/60           ; tempo in ticks per second
kTrig     metro     ktempo            ; generate metronome pulse
          if kTrig == 0 kgoto done
kNote     rnd31     1, 1              ; random note
kNote     =         int(kNote*(iHigh-iLow)  )+iLow ; scale and transpose to the desired range, skip the int() if you want microtonal intervals
kDur      =         (1/ktempo) * 0.9  ; here, note duration is 90% of the time until the next note
kAmp      =         -15               ; amp in decibel
instrNum  =         31                ; instrument to be triggered
          event     "i", instrNum, 0, kDur, kAmp, kNote
done:
          endin

; sine wave instrument
          instr     31

; input parameters
iamp      =         ampdbfs(p4)       ; amp in dB, relative to 0dbfs
iNote     =         p5                ; p5 used as "midi note number"
icps      =         cpsmidinn(iNote)  ; get cps from midi note number

; envelope
iAttack   =         0.005
iDecay    =         0.3
iSustain  =         0.3
iRelease  =         0.1
amp       madsr     iAttack, iDecay, iSustain, iRelease

; audio generator
a1        oscil3    amp*iamp, icps, giSine

          outs      a1*4.1, a1*4.1

          endin
</CsInstruments>
<CsScore>
;   start dur low high bpm
i 2 0     8   60  72   160

e
</CsScore>
</CsoundSynthesizer>
