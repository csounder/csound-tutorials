<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-octave-stack.csd: A Stack of Octaves
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giwfn     ftgen     0, 0, 131072, 10, 1                ; A SINE WAVE
gioctfn   ftgen     0, 0, 1024, -19, 1, 0.5, 270, 0.5  ; A HANNING-TYPE WINDOW

          instr     10                                 ; GUI
ktrig     metro     10
          if (ktrig == 1) then
gkoctcnt  init      10                                 ; Blending range octaves, 2 to 10
gkShepFreq init      0.1                               ; Shepard glissando rate, -1 to 1
gkamp     init      0.342                              ; Amplitude, 0 to 1
gktone    init      0.0700227                          ; Tone, 0 to 1
gkbrite   init      0                                  ; Brightness, -7 to 7
gkbasfreq init      146.828                            ; Base frequency, 20 to 2000
gkphs     init      0                                  ; Initial phase, -1 to 1
gkMIDI    init      0                                  ; MIDI
          endif
          endin

          instr     1                                  ; MIDI ACTIVATED HSBOSCIL INSTRUMENT
          if gkMIDI!=1 then                            ; IF SWITCH BANK IS *NOT* 1 THEN...
          turnoff                                      ; TURN THIS INSTRUMENT OFF
          endif                                        ; END OF CONDITIONAL BRANCHING

iporttime =         0.1                                ; PORTAMENTO TIME (CONSTANT)
kporttime linseg    0, 0.001, iporttime, 1, iporttime  ; PORTAMENTO TIME (AN ENVELOPE FUNCTION THAT RAMPS UP FROM ZERO)
kamp      portk     gkamp, kporttime                   ; APPLY PORTAMENTO
kbrite    portk     gkbrite, kporttime                 ; APPLY PORTAMENTO
ktone     portk     gktone, kporttime                  ; APPLY PORTAMENTO
ibasfreq  =         cpsmidinn(p4)                      ; READ MIDI NOTE VALUES (IN HERTZ/CPS) FROM MIDI INPUT

kSwitch   changed   gkoctcnt, gkphs                    ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then
          reinit    START
          endif
START:
ares      hsboscil  kamp, ktone, kbrite, ibasfreq, giwfn, gioctfn, i(gkoctcnt), i(gkphs) ; CREATE AN hsboscil TONE
          rireturn
aenv      linsegr   0, 0.01, 1, 3600, 1, 0.01, 0       ; CREATE A BASIC ENVELOPE TO PREVENT CLICKS AT THE START AND ENDS OF NOTES
          outs      (ares*aenv)*2.4, (ares*aenv)*2.4   ; SEND AUDIO TO OUTPUTS, APPLY ENVELOPE
          endin

          instr     3                                  ; HSBOSCIL INSTRUMENT - SLIDER CONTROLS BASE FREQUENCY
iporttime =         0.1                                ; PORTAMENTO TIME (CONSTANT)
kporttime linseg    0, 0.001, iporttime, 1, iporttime  ; PORTAMENTO TIME (AN ENVELOPE FUNCTION THAT RAMPS UP FROM ZERO)
kamp      portk     gkamp, kporttime                   ; APPLY PORTAMENTO
kbrite    portk     gkbrite, kporttime                 ; APPLY PORTAMENTO
ktone     portk     gktone, kporttime                  ; APPLY PORTAMENTO
aenv      linsegr   0, 0.001, 1, 3600, 1, 0.01, 0      ; CREATE A BASIC ENVELOPE TO PREVENT CLICKS AT THE START AND ENDS OF NOTES
kSwitch   changed   gkbasfreq, gkoctcnt, gkphs         ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)

          if kSwitch=1 then
          reinit    START
          endif
START:
ares      hsboscil  kamp, ktone, kbrite, i(gkbasfreq), giwfn, gioctfn, i(gkoctcnt), i(gkphs) ; CREATE AN hsboscil TONE
          rireturn
          outs      (ares*aenv)*2.4, (ares*aenv)*2.4   ; SEND AUDIO TO OUTPUTS, APPLY ENVELOPE
          endin

          instr     4                                  ; HSBOSCIL INSTRUMENT - SHEPARD GLISSANDO
iporttime =         0.1                                ; PORTAMENTO TIME (CONSTANT)
kporttime linseg    0, 0.001, iporttime, 1, iporttime  ; PORTAMENTO TIME (AN ENVELOPE FUNCTION THAT RAMPS UP FROM ZERO)
kamp      portk     gkamp, kporttime                   ; APPLY PORTAMENTO
kbrite    portk     gkbrite, kporttime                 ; APPLY PORTAMENTO
ktone     phasor    gkShepFreq                         ; CREATE A MOVING PHASE VALUE THAT WILL BE USED TO MODULATE 'TONE' PARAMETER

ktrigger  metro     10                                 ; CREATE A METRONIC PULSE OF '1' VALUES. 50 PER SECOND
          if ktrigger==1 then

          endif

aenv      linsegr   0, 0.001, 1, 3600, 1, 0.01, 0      ; CREATE A BASIC ENVELOPE TO PREVENT CLICKS AT THE START AND ENDS OF NOTES
kSwitch   changed   gkbasfreq, gkoctcnt, gkphs         ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then
          reinit    START
          endif
START:
ares      hsboscil  kamp, ktone, kbrite, i(gkbasfreq), giwfn, gioctfn, i(gkoctcnt), i(gkphs) ; CREATE AN hsboscil TONE
          rireturn
          outs      (ares * aenv)*2.4, (ares * aenv)*2.4 ; SEND AUDIO TO OUTPUTS, APPLY ENVELOPE
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 10 0.0 14  ; GUI
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80

i 4 0 12
i 3 0 12
</CsScore>
</CsoundSynthesizer>
