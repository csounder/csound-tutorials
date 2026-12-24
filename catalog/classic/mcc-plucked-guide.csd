<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-plucked-guide.csd: wgpluck: Excite the String with Anything
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL       | WIDTH | HEIGHT | X | Y

; BUTTONS       ON | OFF | TYPE | WIDTH | HEIGHT |  X | Y | OPCODE | INS | STARTTIM | DUR
gkInput   init      1                                  ; Noise Burst
gkInput   init      0                                  ; Sound File
gkInput   init      3                                  ; Sine Burst
gkInput   init      0                                  ; Sine Tone

; VALUE DISPLAY BOXES LABEL  | WIDTH | HEIGHT | X |  Y

; SLIDERS                    MIN |   MAX   | EXP | TYPE |   DISP      | WIDTH | HEIGHT | X  | Y
gkNseDur  init      0.3                                ; Duration, 0.1 to 2
gkSineDur init      0.3                                ; Duration, 0.1 to 2
gkSineFrq init      300                                ; Frequency, 20 to 8000
gkSineTFrq init      300                               ; Frequency, 20 to 8000
gkplk     init      .98                                ; Pluck Position (i-rate), 0 to 1
gkpick    init      .1                                 ; Pick-up Position (k-rate), 0 to .99999
gkdamp    init      20                                 ; Damping, 0 to 1000
gkcps     init      300                                ; Pitch in CPS, 5 to 7000
gkamp     init      0.5                                ; Amplitude, 0 to 1
gkfilt    init      1000                               ; Filter, 0 to 2000
gkImplsGain init      0.15                             ; Impulse Gain, 0 to 1
gkOutGain init      0.15                               ; Output Gain, 0 to 1
; SET INITIAL VALUES OF FLTK VALUATORS
; VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gisine    ftgen     0, 0, 1024, 10, 1                  ; A SINE WAVE
          instr     1                                  ; MIDI INPUT INSTRUMENT
icps      =         cpsmidinn(p4)                      ; READ CYCLES PER SECOND VALUE FROM MIDI INPUT
iamp      =         1*p5/127                           ; AMPLITUDE IS READ FROM INCOMING MIDI NOTE
iporttime =         0.1                                ; PORTAMENTO TIME
kporttime linseg    0, 0.01, iporttime, 1, iporttime   ; PORTAMENTO TIME VARIABLE THAT RAMPS UP FROM ZERO
kpick     portk     gkpick, kporttime                  ; APPLY PORTAMENTO TO 'PICK-UP POSITION' VARIABLE (PREVENTS 'ZIP' NOISE)
kSineTFrq portk     gkSineTFrq, kporttime              ; APPLY PORTAMENTO TO 'SINE TONE FREQUENCY' VARIABLE (MAKES MODULATION SMOOTHER)
          if gkInput==1 then                           ; IF gkinput=1, I.E. IF 'NOISE BURST' IS SELECTED...
kenv      expseg    1, i(gkNseDur), .00001, 1, .00001  ; CREATE AN AMPLITUDE ENVELOPE FOR THE NOISE BURST
axcite    pinkish   kenv                               ; CREATE A PINK NOISE SIGNAL
          elseif gkInput==2 then                       ; IF gkinput=2, I.E. IF 'SOUND FILE' IS SELECTED...
axcite, aR diskin2   "Songpan.wav", 1, 0, 1            ; CREATE AN AUDIO SIGNAL FROM A FILE STORED ON DISK. RIGHT CHANNEL WILL BE IGNORED. SOUND WILL PLAY FROM THE BEGINNING AND WILL LOOP CONTINUOUSLY
          elseif gkInput==3 then                       ; IF gkinput=3, I.E. IF 'SINE TONE' IS SELECTED...
kenv      expseg    1, i(gkSineDur), .00001, 1, .00001 ; CREATE AN AMPLITUDE ENVELOPE FOR THE SINE BURST
axcite    oscili    kenv, gkSineFrq, gisine            ; CREATE A SINE TONE, FREQUENCY TAKEN FROM FLTK SLIDER
          elseif gkInput==4 then                       ; IF gkinput=4, I.E. IF 'SINE BURST' IS SELECTED...
axcite    oscili    1, kSineTFrq, gisine               ; CREATE A SINE TONE
          endif
kSwitch   changed   gkamp, gkplk, gkdamp, gkfilt       ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                            ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    UPDATE
          endif
UPDATE:
ares      wgpluck   icps, i(gkamp), kpick, i(gkplk), i(gkdamp), i(gkfilt), axcite * gkImplsGain
          rireturn                                     ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
          outs      (ares * gkOutGain)*12, (ares * gkOutGain)*12 ; SEND AUDIO TO OUTPUTS, SCALE OUTPUT BY gkOutGain WHICH IS CREATED BY AN FLTK SLIDER
          endin

          instr     2                                  ; FLTK INSTRUMENT
          if gkInput==0 then                           ; IF gkInput=0, I.E. ALL ON/OFF BUTTONS ARE OFF...
          turnoff                                      ; ...TURN OFF THIS INSTRUMENT IMMEDIATELY
          endif                                        ; END OF CONDITIONAL BRANCH
iporttime =         0.1                                ; PORTAMENTO TIME
kporttime linseg    0, 0.01, iporttime, 1, iporttime   ; PORTAMENTO TIME VARIABLE THAT RAMPS UP FROM ZERO
kpick     portk     gkpick, kporttime                  ; APPLY PORTAMENTO TO 'PICK-UP POSITION' VARIABLE (PREVENTS 'ZIP' NOISE)
kSineTFrq portk     gkSineTFrq, kporttime              ; APPLY PORTAMENTO TO 'SINE TONE FREQUENCY' VARIABLE (MAKES MODULATION SMOOTHER)
          if gkInput==1 then                           ; IF gkinput=1, I.E. IF 'NOISE BURST' IS SELECTED...
kenv      expseg    1, i(gkNseDur), .00001, 1, .00001  ; CREATE AN AMPLITUDE ENVELOPE FOR THE NOISE BURST
axcite    pinkish   kenv                               ; CREATE A PINK NOISE SIGNAL
          elseif gkInput==2 then                       ; IF gkinput=2, I.E. IF 'SOUND FILE' IS SELECTED...
axcite, aR diskin2   "Songpan.wav", 1, 0, 1            ; CREATE AN AUDIO SIGNAL FROM A FILE STORED ON DISK. RIGHT CHANNEL WILL BE IGNORED. SOUND WILL PLAY FROM THE BEGINNING AND WILL LOOP CONTINUOUSLY
          elseif gkInput==3 then                       ; IF gkinput=3, I.E. IF 'SINE TONE' IS SELECTED...
kenv      expseg    1, i(gkSineDur), .00001, 1, .00001 ; CREATE AN AMPLITUDE ENVELOPE FOR THE SINE BURST
axcite    oscili    kenv, gkSineFrq, gisine            ; CREATE A SINE TONE, FREQUENCY TAKEN FROM FLTK SLIDER
          elseif gkInput==4 then                       ; IF gkinput=4, I.E. IF 'SINE BURST' IS SELECTED...
axcite    oscili    1, kSineTFrq, gisine               ; CREATE A SINE TONE
          endif
kSwitch   changed   gkcps, gkamp, gkplk, gkdamp, gkfilt ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                            ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    UPDATE
          endif
UPDATE:
ares      wgpluck   i(gkcps), i(gkamp), kpick, i(gkplk), i(gkdamp), i(gkfilt), axcite * gkImplsGain
          rireturn                                     ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
          outs      (ares * gkOutGain)*12, (ares * gkOutGain)*12 ; SEND AUDIO TO OUTPUTS, SCALE OUTPUT BY gkOutGain WHICH IS CREATED BY AN FLTK SLIDER
          endin
</CsInstruments>
<CsScore>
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
