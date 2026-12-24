<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-repluck-sympathy.csd: repluck: A String That Hears Others
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; LABEL       | WIDTH | HEIGHT | X | Y

; BUTTONS      ON | OFF | TYPE | WIDTH | HEIGHT |  X | Y | OPCODE | INS | STARTTIM | DUR
gkInput   init      1                             ; Noise Burst
gkInput   init      0                             ; Sound File
gkInput   init      3                             ; Sine Burst
gkInput   init      0                             ; Sine Tone

; VALUE DISPLAY BOXES LABEL  | WIDTH | HEIGHT | X |  Y

; SLIDERS                    MIN |   MAX   | EXP | TYPE |   DISP         | WIDTH | HEIGHT | X  | Y
gkNseDur  init      0.3                           ; Duration, 0.1 to 8
gkSineDur init      0.3                           ; Duration, 0.1 to 2
gkSineFrq init      300                           ; Frequency, 20 to 8000
gkSineTFrq init      300                          ; Frequency, 20 to 8000
gkplk     init      .98                           ; Pluck Position (i-rate), 0 to 1
gkpick    init      .1                            ; Pick-up Position (k-rate), 0 to .99999
gkrefl    init      0.5                           ; Reflection, 0.0001 to .9999
gkcps     init      300                           ; Pitch in CPS, 5 to 7000
gkamp     init      0.1                           ; Amplitude, 0 to 1
gkImplsGain init      0.15                        ; Impulse Gain, 0 to 1
gkOutGain init      0.7                           ; Output Gain, 0 to 1

; SET INITIAL VALUES OF FLTK VALUATORS
; VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE

gisine    ftgen     0, 0, 1024, 10, 1             ; A SINE WAVE

          instr     1
kporttime linseg    0, 0.01, 0.05                 ; PORTAMENTO TIME RAMPS UP QUICKLY FROM ZERO

iMIDIActiveValue =         1                      ; IF MIDI ACTIVATED
iMIDIflag =         0                             ; IF FLTK ACTIVATED
iMIDIflag =         iMIDIActiveValue              ; IF NOTE IS MIDI ACTIVATED REPLACE iMIDIflag WITH iMIDIActiveValue

          if gkInput==0&&iMIDIflag==0 then        ; SENSE FLTK ON/OFF SWITCH & WHETHER THIS IS A MIDI NOTE ITS STATUS WILL BE IGNORED
          turnoff                                 ; TURN OFF THIS INSTRUMENT IMMEDIATELY
          endif                                   ; END OF THIS CONDITIONAL BRANCH

          if iMIDIflag==1 then                    ; IF THIS IS A MIDI ACTIVATED NOTE...
icps      =         cpsmidinn(p4)                 ; READ MIDI PITCH VALUES - THIS VALUE CAN BE MAPPED TO GRAIN DENSITY AND/OR PITCH DEPENDING ON THE SETTING OF THE MIDI MAPPING SWITCHES
kcps      =         icps
ivel      =         0+p5*(1-(0))/127              ; READ NOTE VELOCITY. WILL BE WITHIN THE RANGE 0 AND 1
kamp      =         gkamp * ivel
          else                                    ; OTHERWISE...
kcps      portk     gkcps, kporttime              ; SMOOTH VARIABLE CHANGES WITH PORTK
kamp      portk     gkamp, kporttime              ; APPLY PORTAMENTO SMOOTHING
          endif                                   ; END OF THIS CONDITIONAL BRANCH

kpick     portk     gkpick, kporttime             ; APPLY PORTAMENTO TO 'PICK-UP POSITION' VARIABLE (PREVENTS 'ZIP' NOISE)
kSineTFrq portk     gkSineTFrq, kporttime         ; APPLY PORTAMENTO TO 'SINE TONE FREQUENCY' VARIABLE (MAKES MODULATION SMOOTHER)

          if i(gkInput)==2 then                   ; IF gkinput=2, I.E. IF 'SOUND FILE' IS SELECTED...
axcite, aR diskin2   "Songpan.wav", 1, 0, 1       ; CREATE AN AUDIO SIGNAL FROM A FILE STORED ON DISK. RIGHT CHANNEL WILL BE IGNORED. SOUND WILL PLAY FROM THE BEGINNING AND WILL LOOP CONTINUOUSLY
          elseif i(gkInput)==3 then               ; IF gkinput=3, I.E. IF 'SINE TONE' IS SELECTED...
kenv      expseg    1, i(gkSineDur), .00001, 1, .00001 ; CREATE AN AMPLITUDE ENVELOPE FOR THE SINE BURST
axcite    oscili    kenv, gkSineFrq, gisine       ; CREATE A SINE TONE, FREQUENCY TAKEN FROM FLTK SLIDER
          elseif i(gkInput)==4 then               ; IF gkinput=4, I.E. IF 'SINE BURST' IS SELECTED...
axcite    oscili    1, kSineTFrq, gisine          ; CREATE A SINE TONE
          elseif i(gkInput)==5 then               ; IF gkinput=4, I.E. IF 'SINE BURST' IS SELECTED...
kenv      expseg    1, i(gkNseDur), .00001, 1, .00001 ; CREATE AN AMPLITUDE ENVELOPE FOR THE NOISE BURST
axcite    pinkish   kenv                          ; CREATE A PINK NOISE SIGNAL
          else
kenv      expseg    1, i(gkNseDur), .00001, 1, .00001 ; CREATE AN AMPLITUDE ENVELOPE FOR THE NOISE BURST
axcite    pinkish   kenv                          ; CREATE A PINK NOISE SIGNAL
          endif

kSwitch   changed   gkcps, gkplk                  ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then
          reinit    START
          endif
START:

ares      repluck   i(gkplk), kamp, icps, kpick, gkrefl, axcite * gkImplsGain ; REPLUCK. NOTE EXCITATION SIGNAL SCALED BY gkImplsGain WHICH IS CREATED BY AN FLTK SLIDER
          rireturn
aenv      linsegr   1, 0.1, 0                     ; CREATE AN AMPLITUDE ENVELOPE. THIS WILL BE USED TO PREVENT CLICKS.
          outall    (ares * aenv * gkOutGain)*15  ; SEND AUDIO TO OUTPUTS, SCALE OUTPUT BY gkOutGain WHICH IS CREATED BY AN FLTK SLIDER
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
