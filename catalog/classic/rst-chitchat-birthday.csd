<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-chitchat-birthday.csd: For John ffitch at 77
; Richard Boulanger. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvbL    init      0
garvbR    init      0

          alwayson  "reverb"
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
aoutL     pluck     iamplitudeL, ipitchL + cpspch(9.01), ipitchL + cpspch(7.01), 0, 1
aoutR     pluck     iamplitudeR, ipitchR + cpspch(7.01), ipitchR + cpspch(9.01), 0, 1

; write the output to the left and right channels
          outs      aoutL, aoutR

          vincr     garvbL, aoutL * rnd(1)
          vincr     garvbR, aoutR * rnd(1)

; schedule the next instance of the instrument
          schedule(1, rnd(1.6), iduration)
          endin

          instr     reverb
          denorm    garvbL, garvbR
arvbL, arvbR freeverb  garvbL, garvbR, 0.93, .39, sr, 0
          outs      arvbL, arvbR
          clear     garvbL, garvbR
          endin

          schedule(1, 0, 1)  ; start the instrument at time 0
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
