<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-convolution-two.csd: In a Real Room
; Unknown author. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; NB: 'Small' reverbs often require a much higher
; percentage of wet signal to sound interesting. 'Large'
; reverbs seem require less. Experiment! The wet/dry mix is
; very important - a small change can make a large difference.

; The analysis file is not system independent!
; create "rv_mono.wav" and "rv_stereo.wav" with cvanal first!

          instr     1

imix      =         0.25                                        ; wet/dry mix. Vary as desired.
ivol      =         1                                           ; Overall volume level of reverb. May need to adjust
; when wet/dry mix is changed, to avoid clipping.

idel      filelen   p4                                          ; calculate length and number of channels of soundfile
ichnls    filenchnls p4

          if (ichnls == 1) then

adry      soundin   "fox.wav"                                   ; input (dry) audio
awet      convolve  adry, "rv_mono.cv"                          ; mono convolved (wet) audio
awet      diff      awet                                        ; brighten
adrydel   delay     (1-imix)*adry, idel                         ; Delay dry signal to align it with convolved signal
; Apply level adjustment here too.
          outs      (ivol*(adrydel+imix*awet))*.81, (ivol*(adrydel+imix*awet))*.81 ; Mix wet & dry

          else

adry      soundin   "fox.wav"                                   ; input (dry) audio
awet1, awet2 convolve  adry, "rv_stereo.cv"                     ; stereo convolved (wet) audio
awet1     diff      awet1                                       ; brighten left
awet2     diff      awet2                                       ; and brighten right
adrydel   delay     (1-imix)*adry, idel                         ; Delay dry signal to align it with convolved signal
; Apply level adjustment here too.
          outs      (ivol*(adrydel+imix*awet1))*.81, (ivol*(adrydel+imix*awet2))*.81 ; Mix wet & dry signals

          endif

          endin
</CsInstruments>
<CsScore>
i 1 0 4 "rv_mono.wav"
i 1 5 4 "rv_stereo.wav"

e
</CsScore>
</CsoundSynthesizer>
