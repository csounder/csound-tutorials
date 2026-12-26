<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-track-pitch.csd: A Synth Follows the Voice
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         16
nchnls    =         2
0dbfs     =         1

          instr     1                         ; GUI ;(ALWAYS ON - SEE SCORE) PLAYS FILE AND SENSES FADER MOVEMENT AND RESTARTS INSTR 2 FOR I-RATE CONTROLLERS

klimit    init      0
idelta    =         0.1

ktrig     metro     10
          if (ktrig == 1) then
gkskip    init      0                         ; Skip

gkupdte   init      0.01                      ; Update
gklo      init      4                         ; Lower pitch detection limit oct, 4 to 14
gkhi      init      11.02                     ; Upper

          if gklo > gkhi - idelta then
gklo      =         gkhi - idelta
klimit    =         1
          else
klimit    =         0
          endif

gkdbthresh init      -0.46                    ; Threshold
gkstrt    init      7                         ; Starting
gkq       init      10                        ; Q_Filters
gkrolloff init      0.751                     ; Rolloff

gkfrqs    init      120                       ; Octave divisions, 1 to 120
gkconf    init      10                        ; Conformations, 1 to 100
gkocts    init      6                         ; Octave decimations, 1 to 100
gknptls   init      10                        ; No of harmonics, 1 to 50
          endif

kSwitch   changed   gkupdte, gklo, gkhi, gkdbthresh, gkfrqs, gkconf, gkstrt, gkocts, gkq, gknptls, gkrolloff ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
; ITRIGGER | IMINTIM | IMAXNUM | IINSNUM | IWHEN | IDUR (-1 MEANS A NOTE OF INFINITE DURATION)
          schedkwhen kSwitch, 0, 0, 2, 0, -1  ; RESTART INSTRUMENT 2 WITH A SUSTAINED (HELD) NOTE WHENEVER kSwitch=1
          endin

          instr     2
aL        diskin2   "fox.wav", 1, 0, 1        ; the live input
aR        =         aL

; CREATE A PITCH TRACKING VARIABLE AND AN AMPLITUDE TRACKING VARIABLE USING THE 'pitch' OPCODE - IMPROVED RESULTS CAN BE ACHIEVED BY FIRST ATTENUATING THE AMPLITUDE OF THE INPUT SIGNAL, YOU WILL NOTICE THAT 'aL' IS FIRST DIVIDED BY 50
koct, kamp pitch     aL/50, i(gkupdte), i(gklo), i(gkhi), i(gkdbthresh), i(gkfrqs), i(gkconf), i(gkstrt), i(gkocts), \
                      i(gkq), i(gknptls), i(gkrolloff), i(gkskip)
kamp      port      kamp, 0.01                ; SMOOTH OUT DISCONTINUITIES IN THE AMPLITUDE PARAMETER STREAM

aamp      interp    kamp/500                  ; RECALIBRATE THE AMPLITUDE FOLLOWING SIGNAL - ALSO INTERPOLATE TO CREATE AN A-RATE SIGNAL TO PREVENT CLICKS AS THE AMPLITUDE FLUCTUATES
asig      oscili    aamp, cpsoct(koct), 1     ; CREATE A SYNTHESIZED TONE THAT MIMICS THE FREQUENCY AND AMPLITUDE ATTRIBUTES OF THE INPUT SIGNAL
          outs      asig, asig                ; SEND THE STNTHESIZED TONE TO THE OUTPUTS
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1 .2 .15 .1 .2 .1 .05 .02 .01  ; A RICH TONE - USED BY THE PITCH TRACKING SYNTHESIZER
f 2 0 131072 10 1  ; A SINE WAVE

; INSTR | START | DURATION
i 1 0 30  ; GUI (THIS ALSO KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
