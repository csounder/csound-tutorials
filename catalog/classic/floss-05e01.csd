<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-05e01.csd: A Room from freeverb
; Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Example by Iain McCurdy

gaRvbSend init      0                                           ; global audio variable initialized to zero

          instr     1                                           ; sound generating instrument (sparse noise bursts)
kEnv      loopseg   0.5, 0, 0, 1, 0.003, 1, 0.0001, 0, 0.9969, 0 ; amplitude envelope: a repeating pulse
aSig      pinkish   kEnv                                        ; pink noise. pulse envelope applied
          outs      aSig, aSig                                  ; send audio to outputs
iRvbSendAmt =         0.4                                       ; reverb send amount (try range 0 - 1)
gaRvbSend =         gaRvbSend + (aSig * iRvbSendAmt)            ; add a proportion of the audio from this instrument to the global reverb send variable
          endin

          instr     5                                           ; reverb - always on
kroomsize init      0.85                                        ; room size (range zero to 1)
kHFDamp   init      0.5                                         ; high frequency damping (range zero to 1)
aRvbL, aRvbR freeverb  gaRvbSend, gaRvbSend, kroomsize, kHFDamp ; create reverberated version of input signal (note stereo input and output)
          outs      aRvbL, aRvbR                                ; send audio to outputs
          clear     gaRvbSend
          endin
</CsInstruments>
<CsScore>
i 1 0 40  ; noise pulses (input sound)
i 5 0 40  ; start reverb
e
</CsScore>
</CsoundSynthesizer>
