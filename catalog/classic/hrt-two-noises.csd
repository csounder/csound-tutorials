<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-two-noises.csd: White and Pink
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     10                  ; GUI
gkwhiteamp init      0.154              ; White amplitude, 0 to 1
gkbeta    init      0.152               ; Beta, 0 to 1
gkpinkamp init      0.676               ; Pink amplitude, 0 to 1
          endin

          instr     1                   ; WHITE NOISE
asig      noise     gkwhiteamp, gkbeta  ; GENERATE WHITE NOISE
          outs      asig, asig          ; SEND AUDIO SIGNAL TO OUTPUTS
          endin

          instr     2                   ; PINK NOISE
asig      pinkish   gkpinkamp           ; GENERATE PINK NOISE
          outs      asig, asig          ; SEND AUDIO SIGNAL TO OUTPUTS
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 10 0.0 36  ; GUI
i 1  0   12
i 2  0   12
</CsScore>
</CsoundSynthesizer>
