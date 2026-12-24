<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-rhythm-pluck.csd: The Voice Plays a String
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
ifrq      =         cpspch(p4)
ain1      diskin2   "fox.wav", 1, 0, 1  ; the live input
ain2      =         ain1
ain       =         ain1 + ain2
aenv      follow    ain, .001           ; take the amplitude every 1/1000th of a second
alow      tone      aenv, 25            ; lowpass-filter (25 Hz) for a clean signal
kenv      downsamp  alow
asig      pluck     kenv, ifrq, 15, 0, 1
          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
i 1 0 10 6
i 1 + .  5
i 1 + .  7
i 1 + .  6
</CsScore>
</CsoundSynthesizer>
