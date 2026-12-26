<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-string-feedback.csd: A String in Front of an Amplifier
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0                               ; random number generators seeded from system clock

gasendL, gasendR, garvbL, garvbR init      0        ; initialise global variables to zero
giscal    ftgen     0, 0, 1024, -16, 1, 1024, 4, 8  ; amplitude scaling used in 'overdrive' mechanism
gifbscl   ftgen     0, 0, 128, -27, 0, 1, 36, 1, 86, 3, 127, 3 ; Feedback scaling function table. Higher notes need higher levels of feedback.

          instr     1
kporttime linseg    0, 0.001, 0.05                  ; used to smooth GUI control movement
iplk      =         0.1                             ; pluck position (largely irrelevant)
iamp      =         1                               ; amplitude
icps      =         cpsmidinn(p4)                   ; midi note played (in cycles-per-second)
inum      =         p4                              ; midi note number
ifbscl    table     inum, gifbscl                   ; Feedback scaling. Higher notes need higher levels of feedback. This scaling function is defined earlier in a function table.
ksustain  init      1                               ; String: Sustain, 0.0001 to 1
; krefl = 1-ksustain  ; string damping (derived from sustain value). Higher values = more damping. Range 0 - 1
krefl     =         1-ksustain
adel      init      0                               ; feedback signal from the modulating delay (initial value for the first pass)

; pick-up position
kauto     init      0                               ; Pick-up: Auto
          if(kauto==0) then                         ; if 'auto' button is off pick-up position is set manually
kpick     =         0.1                             ; Pick-up: Position, 0 to 1
kpick     portk     kpick, kporttime                ; smooth changes made to the value to prevent glitches
          else                                      ; other 'Auto' pick-up position modulation mode is used
kPickposSpeed init      1                           ; Pick-up: Speed, 0.001 to 8
kpick     rspline   0.01, 0.99, kPickposSpeed, kPickposSpeed*2 ; pick-up position created using a random spline method
kpick     limit     kpick, 0.01, 0.99               ; contain possible values. (N.b. rspline will generate values beyond its given limits.)
          endif

irel      =         0.01                            ; Output: Release, 0.01 to 8
aInRel    linsegr   1, 0.001, 1, irel, 0            ; feedback signal release envelope
adust     dust      0.1, 1                          ; generate a sparse crackle signal. This is used to help keep the string vibrating.

kfback    init      0.8                             ; String: Feedback, 0 to 8
asig      repluck   iplk, iamp, icps, kpick, krefl, ( (adel*kfback*ifbscl) + ( (garvbL+garvbR) * 0.1) + adust) * aInRel ; vibrating string model

; overdrive
kDrive    init      0.25                            ; String: Drive, 0 to 1
ktrig     changed   kDrive                          ; if 'Drive' knob is moved generate a trigger. Reinitialisation will be needed to refresh the 'clip' opcode.
          if(ktrig==1) then                         ; if 'Drive' knob has been moved...
          reinit    UPDATE                          ; reinitialise from 'UPDATE' label
          endif
UPDATE:                                             ; a label. Reinitialise from here.
iClipLev  =         1-(i(kDrive)*0.9)               ; clip level remapped from 0 to 1 remapped to 1 to 0.1.
asig      clip      asig, 0, iClipLev               ; clip the audio signal
igain     table     i(kDrive), giscal, 1            ; get amplitude compensation value according to the current 'Drive' setting
asig      =         asig*igain                      ; compensate for gain loss
          rireturn

; filtering
kLPF      =         16                              ; String: Brightness, 1 to 32
kLPF      portk     kLPF, kporttime                 ; smooth changes
kLPF      limit     icps*kLPF, 20, sr/2             ; derive cycles-per-second filter cutoff value (and protect against out of range values which would cause the filter to 'blow up')
asig      butlp     asig, kLPF                      ; lowpass filter the signal
kHPF      =         1                               ; String: Cut, 0 to 32
kHPF      portk     kHPF, kporttime
kHPF      limit     icps*kHPF, 1, sr/2
asig      buthp     asig, kHPF

; amplitude enveloping
iStrRel   =         5                               ; Output: Str release, 0.1 to 15
aAmpEnv   expsegr   0.001, .1, 1, irel+iStrRel, 0.001 ; amplitude envelope (extend note duration a little beyond the when the feedback signal envelope ends)
asig      =         asig*aAmpEnv                    ; apply amplitude envelope

; delay (this controls how different harmonics are accentuated in the feedback process)
kspeed    init      0.1                             ; Movement speed, 0.001 to 1
iDelMin   =         ksmps/sr                        ; delay minimum...
iDelMax   =         0.05                            ; ...and maximum. These could maybe be brought out as GUI controls
kdeltim   rspline   iDelMin, iDelMax, kspeed, kspeed*2 ; random spline for delay time (k-rate)
kdeltim   limit     kdeltim, iDelMin, iDelMax       ; limit value (n.b. rspline will generate values beyond its given minimum and maximum)
adeltim   interp    kdeltim                         ; interpolate to create a-rate verion for delay time (a-rate will give smoother results)
adel      vdelay    asig, adeltim*1000, 1000        ; create modulating delay signal

; stereo spatialisation - this gives the dry (unreverberated) signal some stereo width
kdelL     rspline   0.001, 0.01, 0.05, 0.1          ; left channel spatialising delay
kdelR     rspline   0.001, 0.01, 0.05, 0.1          ; right channel spatialising delay
kdelL     limit     kdelL, 0.001, 0.01              ; limit left channel delay times (n.b. rspline will generate values beyond its given minimum and maximum)
kdelR     limit     kdelR, 0.001, 0.01              ; limit right channel delay times (n.b. rspline will generate values beyond its given minimum and maximum)
adelL     interp    kdelL                           ; create a-rate of left channel delay time version using interpolation
adelR     interp    kdelR                           ; create a-rate of right channel delay time version using interpolation
aL        vdelay    adel, adelL*1000, 10            ; delay signal left channel
aR        vdelay    adel, adelR*1000, 10            ; delay signal right channel

; create reverb send signals (stereo)
klevel    init      0.5                             ; Output: Level, 0 to 1
gasendL   =         gasendL+(aL*klevel)             ; left channel reverb send signal accumulated with audio from this note
gasendR   =         gasendR+(aR*klevel)             ; right channel reverb send signal accumulated with audio from this note
          endin

          instr     Reverb
iComp     ftgen     0, 0, 1024, -16, 1, 1024, -6, 0.3
kGain     init      1                               ; Output: Gain, 1 to 10
          if kGain>0 then
kComp     table     ((kGain-1)/9), iComp, 1
gasendL   =         tanh(gasendL*kGain) * kComp
gasendR   =         tanh(gasendR*kGain) * kComp
          endif

kroom     init      0.85                            ; Reverb: Room, 0.5 to 0.99
garvbL, garvbR reverbsc  gasendL, gasendR, kroom, 7000 ; apply reverb
iDryLev   =         0.1                             ; dry signal level
kRvbLev   init      0.1                             ; Reverb: Distance, 0 to 1
          outs      ((garvbL*kRvbLev*0.2)+(gasendL*iDryLev*(1-kRvbLev)))*13, ((garvbR*kRvbLev*0.2)+(gasendR*iDryLev*(1-kRvbLev)))*13
          clear     gasendL, gasendR
          endin
</CsInstruments>
<CsScore>
i "Reverb" 0 14
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
