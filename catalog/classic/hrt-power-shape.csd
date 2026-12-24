<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-power-shape.csd: Power Shape
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

; TABLE FOR EXP SLIDER
giExp50   ftgen     0, 0, 129, -25, 0, 0.0001, 128, 50.0

          opcode    FilePlay2, aa, Skoo                       ; Credit to Joachim Heintz
; gives stereo output regardless your soundfile is mono or stereo
Sfil, kspeed, iskip, iloop xin
ichn      filenchnls Sfil
          if ichn == 1 then
aL        diskin2   Sfil, kspeed, iskip, iloop
aR        =         aL
          else
aL, aR    diskin2   Sfil, kspeed, iskip, iloop
          endif
          xout      aL, aR
          endop

          instr     1                                         ; GUI
ktrig     metro     10
          if (ktrig == 1) then
gkShapeAmount init      0.808                                 ; Waveshaping_Amount
kOutputGain init      0.692                                   ; Output_Gain, 0 to 1
gkOutputGain tablei    kOutputGain, giExp50, 1

          endif
          endin

          instr     2
Sfile     =         "808loopMono.wav"                         ; _Browse1
ain, asigR FilePlay2 Sfile, 1, 0, 1
ifullscale =         1                                        ; DEFINE FULLSCALE AMPLITUDE VALUE
aout      powershape ain, gkShapeAmount, ifullscale           ; CREATE POWERSHAPED SIGNAL
          outs      aout * gkOutputGain, aout * gkOutputGain  ; SEND AUDIO TO OUTPUTS AND RESCALE USING gkOutputGain SLIDER VARIABLE
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 1 0 36  ; GUI
i 2 0 12
</CsScore>
</CsoundSynthesizer>
