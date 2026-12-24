<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-buffer-play.csd: Fill a Buffer and Play It
; Joachim Heintz. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0
; create buffer for 60 sec audio
giBuffer  =         ftgen(0, 0, 60*sr, 2, 0)
          instr     1999                ; the end
          event_i   "e", 0, 36
          endin

          instr     Input
; receive input channels 1 and 2 and make it global
gaInL     diskin2   "fox.wav", 1, 0, 1  ; the live input
gaInR     =         gaInL
          endin

          schedule("Input",0,-1)

          instr     Record
aPointer  =         linseg:a(0, 60, 60*sr)
          tablew(gaInL,aPointer,giBuffer)
          endin

          schedule("Record",0,60)

          instr     Play
aPointer  =         linseg:a(0, 60, 60*sr)
aPlay     =         table:a(aPointer, giBuffer)
          outs      aPlay*.85, aPlay*.85
          endin

          schedule("Play",5,60)
</CsInstruments>
<CsScore>
i 1999 0 36  ; stops after 36 seconds
</CsScore>
</CsoundSynthesizer>
