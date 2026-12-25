<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-chitchat.csd: ChatGPT Writes an Instrument
; Unknown author. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1999     ; the end
          event_i   "e", 0, 30
          endin

          instr     1
; generate a random pitch, amplitude, and duration
ipitchL   =         cpspch(rnd(8.01))
ipitchR   =         cpspch(rnd(8.01))
iamplitudeL =         rnd(0.5)
iamplitudeR =         rnd(0.6)
iduration =         rnd(4)

; play the pitch for the specified duration
aoutL     pluck     iamplitudeL, ipitchL+cpspch(7.0), ipitchL+cpspch(7.0), 0, 1
aoutR     pluck     iamplitudeR, ipitchR + cpspch(7.0), ipitchR+cpspch(7.0), 0, 1
; write the output to the left and right channels
          outs      aoutL, aoutR

; schedule the next instance of the instrument
          schedule(1, rnd(1.6), iduration)
          endin

          schedule(1, 0, 1)  ; start the instrument at time 0
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
