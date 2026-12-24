<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; flx-key-bend-touch.csd: Pitch Bend and Aftertouch
; Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giSine    ftgen     0, 0, 2^10, 10, 1  ; a sine wave

          instr     1
; pitch bend
kPchBnd   init      0                  ; read in pitch bend (range -2 to 2)
kTrig1    changed   kPchBnd            ; if 'kPchBnd' changes generate a trigger
          if kTrig1=1 then

          endif

; aftertouch
kAfttch   init      0                  ; read in aftertouch (range 0 to 0.9)
kTrig2    changed   kAfttch            ; if 'kAfttch' changes generate a trigger
          if kTrig2=1 then

          endif

; create a sound
iNum      =         p4                 ; read in MIDI note number
; MIDI note number + pitch bend are converted to cycles per seconds
aSig      poscil    0.1, cpsmidinn(iNum+kPchBnd), giSine
          outall    aSig*2.3           ; audio to output
          endin
</CsInstruments>
<CsScore>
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
