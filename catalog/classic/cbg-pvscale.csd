<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-pvscale.csd: Pitch Shift in the Spectrum
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr is set by host

; Iain McCurdy
; http://iainmccurdy.org/csound.html
; Pitch shifting effect using pvs scale opcode.

; FFT attribute tables
giFFTsizes ftgen     0, 0, 8, -2, 64, 128, 256, 512, 1024, 2048, 4096, 8192

          opcode    pvscale_module, a, akkkkkki
ain, kscale, kformants, kfeedback, kFB_mode, kmix, klev, iFFTsize xin
          if(kFB_mode==0) then
f_FB      pvsinit   iFFTsize, iFFTsize/4, iFFTsize, 1, 0    ; INITIALISE FEEDBACK FSIG
f_anal    pvsanal   ain, iFFTsize, iFFTsize/4, iFFTsize, 1  ; ANALYSE AUDIO INPUT SIGNAL AND OUTPUT AN FSIG
f_mix     pvsmix    f_anal, f_FB                            ; MIX AUDIO INPUT WITH FEEDBACK SIGNAL
f_scale   pvscale   f_mix, kscale                           ; RESCALE FREQUENCIES
f_FB      pvsgain   f_scale, kfeedback                      ; CREATE FEEDBACK F-SIGNAL FOR NEXT PASS
aout      pvsynth   f_scale                                 ; RESYNTHESIZE THE f-SIGNAL AS AN AUDIO SIGNAL
          else
aFB       init      0
f_anal    pvsanal   ain+aFB, iFFTsize, iFFTsize/4, iFFTsize, 1 ; ANALYSE AUDIO INPUT SIGNAL AND OUTPUT AN FSIG
f_scale   pvscale   f_anal, kscale, kformants-1             ; RESCALE FREQUENCIES
aout      pvsynth   f_scale                                 ; RESYNTHESIZE THE f-SIGNAL AS AN AUDIO SIGNAL
aFB       =         aout*kfeedback
          endif
amix      ntrpol    ain, aout, kmix                         ; CREATE DRY/WET MIX
          xout      amix*klev
          endop

          opcode    pvscale_module_iter, a, akkikkip
ain, kscale, kformants, iIter, kFB_mode, kporttime, iFFTsize, iCount xin
aout, amix init      0
f_anal    pvsanal   ain, iFFTsize, iFFTsize/4, iFFTsize, 1  ; ANALYSE AUDIO INPUT SIGNAL AND OUTPUT AN FSIG
kscaleL   portk     kscale^iCount, kporttime
f_scale   pvscale   f_anal, kscaleL, kformants-1            ; RESCALE FREQUENCIES
aout      pvsynth   f_scale
          if iCount<iIter then
amix      pvscale_module_iter ain, kscale, kformants, iIter, kFB_mode, kporttime, iFFTsize, iCount+1
          endif
; RESYNTHESIZE THE f-SIGNAL AS AN AUDIO SIGNAL
          xout      aout+amix
          endop

          instr     1
; GUI WIDGETS SHOWING AND HIDING FOR INTERVAL DEFINITION CONTROLS
kIntervalMode init      1                                   ; Interval, 1 to 2: Semitone | Ratio
          if changed(kIntervalMode)==1 then
          if kIntervalMode==1 then

          else

          endif
          endif

; GUI WIDGETS SHOWING AND HIDING FOR FEEDBACK CONTROLS
kFB_mode  init      1                                       ; FB mode
          if changed(kFB_mode)==1 then
          if kFB_mode==3 then

          else

          endif
          endif

ainL      diskin2   "fox.wav", 1, 0, 1                      ; the live input
ainR      =         ainL
; ainL,ainR    diskin2    "SynthPad.wav",1,0,1
; ainL    vco2    0.3,300,4,0.5
ainR      =         ainL
kmix      init      0.5                                     ; Mix, 0 to 1
kFB       init      0                                       ; Feedback, 0 to 0.99
kIter     init      1                                       ; Iter, 1 to 10
kformants init      1                                       ; Formants, 1 to 3: Ignore | Keep 1 | Keep 2

; SET FFT ATTRIBUTES
kFFTsize  init      6                                       ; FFT size, 1 to 8: 64 | 128 | 256 | 512 | 1024 | 2048 | 4096 | 8192

ktrig     changed   kFFTsize, kformants, kIter
          if ktrig==1 then
          reinit    update
          endif
update:

; PORTAMENTO TIME FUNCTION
kporttime linseg    0, 0.001, 1                             ; ramp-up function
kport     init      0.05                                    ; Portamento, 0 to 30
kporttime *=        kport                                   ; combine ramp-up and widget value

iFFTsize  table     i(kFFTsize)-1, giFFTsizes

kfeedback init      0                                       ; Feedback 2, 0 to 0.99
ksemis    init      7                                       ; Semitones, -24 to 24
kcents    init      0                                       ; Cents, -100 to 100
kNumerator init      3                                      ; Numerator, 1 to 99
kDenominator init      2                                    ; Denominator, 1 to 99

klev      init      0.5                                     ; Level, 0 to 1

kscale    =         kIntervalMode = 1 ? semitone(ksemis)*cent(kcents) : kNumerator/kDenominator

          if kFB_mode==3 then
aoutL     pvscale_module_iter ainL, kscale, kformants, i(kIter), kFB_mode, kporttime, iFFTsize
aoutR     pvscale_module_iter ainR, kscale, kformants, i(kIter), kFB_mode, kporttime, iFFTsize
aoutL     ntrpol    ainL, aoutL, kmix
aoutR     ntrpol    ainR, aoutR, kmix
aoutL     *=        klev
aoutR     *=        klev
          else
kscale    portk     kscale, kporttime
aoutL     pvscale_module ainL, kscale, kformants, kfeedback, kFB_mode, kmix, klev, iFFTsize
aoutR     pvscale_module ainR, kscale, kformants, kfeedback, kFB_mode, kmix, klev, iFFTsize
          endif

          outs      aoutR*3.3, aoutR*3.3
          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
