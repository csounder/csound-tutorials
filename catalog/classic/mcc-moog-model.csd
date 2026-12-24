<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-moog-model.csd: The moog Opcode
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL  | WIDTH | HEIGHT | X | Y

; ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                               ; On/Off(MIDI)

; VALUE DISPLAY BOXES     WIDTH | HEIGHT | X |  Y

; SLIDERS                    MIN  |   MAX | EXP | TYPE |   DISP     | WIDTH | HEIGHT | X | Y
gkamp     init      0.03                            ; Amplitude, 0 to 0.1
gkfreq    init      400                             ; Frequency, 20 to 20000
gkfiltq   init      0.8                             ; Filter Resonance, 0.8 to 0.9
gkfiltrate init      0.8                            ; Filter Rate, 0 to 0.0002
gkvibf    init      5                               ; Vibrato Frequency (hertz), 0 to 16
gkvamp    init      0                               ; Vibrato Amplitude, 0 to 0.1
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS    TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkwfn     init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE

giwfn1    ftgen     1, 0, 256, 1, "impuls20.aiff", 0, 0, 0 ; WAVEFORM SUGGESTED BY THE CSOUND MANUAL
giwfn2    ftgen     2, 0, 256, -7, 1, 128, 1, 0, -1, 128, -1 ; SQUARE WAVE
giafn     ftgen     0, 0, 8192, 1, "mandpluk.aiff", 0, 0, 0 ; ATTACK WAVEFORM
givfn     ftgen     0, 0, 256, 10, 1                ; VIBRATO WAVEFORM
          instr     1
kporttime linseg    0, 0.01, 0.05                   ; PORTAMENTO TIME RAMPS UP QUICKLY FROM ZERO
iMIDIActiveValue =         1                        ; IF MIDI ACTIVATED
iMIDIflag =         (p4 > 0 ? 1 : 0)                ; IF FLTK ACTIVATED

icps      =         (p4 > 0 ? cpsmidinn(p4) : 220)  ; READ MIDI PITCH VALUES - THIS VALUE CAN BE MAPPED TO GRAIN DENSITY AND/OR PITCH DEPENDING ON THE SETTING OF THE MIDI MAPPING SWITCHES
ivel      =         (p4 > 0 ? p5/127 : 1)           ; READ NOTE VELOCITY. WILL BE WITHIN THE RANGE 0 AND 1
kbend     init      0                               ; PITCH BEND VARIABLE (IN oct FORMAT)
          if gkOnOff==0&&iMIDIflag==0 then          ; SENSE FLTK ON/OFF SWITCH & WHETHER THIS IS A MIDI NOTE ITS STATUS WILL BE IGNORED
          turnoff                                   ; TURN OFF THIS INSTRUMENT IMMEDIATELY
          endif                                     ; END OF THIS CONDITIONAL BRANCH
          if iMIDIflag==1 then                      ; IF THIS IS A MIDI ACTIVATED NOTE...
kfreq     =         icps*semitone(kbend)            ; MAP MIDI NOTE VALUE TO WGUIDE1 FREQUENCY
kamp      =         gkamp * ivel
          else                                      ; OTHERWISE...
kfreq     portk     gkfreq, kporttime               ; SMOOTH VARIABLE CHANGES WITH PORTK
kamp      portk     gkamp, kporttime                ; APPLY PORTAMENTO SMOOTHING
          endif                                     ; END OF THIS CONDITIONAL BRANCH
iwfn      =         i(gkwfn)+1
ares      moog      kamp, kfreq, gkfiltq, gkfiltrate, gkvibf, gkvamp, giafn, iwfn, givfn
aenv      linsegr   1, 0.01, 0                      ; ANTI-CLICK ENVELOPE
          outall    ares*2.3                        ; SEND AUDIO TO OUTPUTS
          endin

          instr     3                               ; SYNCHRONIZE MIDI MOD. WHEEL AND FLTK 'Vibrato Amplitude' SLIDER
kvamp     init      0                               ; controller 1, 0 to 0.1
ktrig     changed   kvamp                           ; CHECK TO SEE IF MOD. WHEEL HAS MOVED. OUTPUT A VALUE OF 1 IF IT HAS, OTHERWISE ZERO
          endin
</CsInstruments>
<CsScore>
i 3 0 36  ; INSTRUMENT 3 PLAYS A NOTE FOR 1 HOUR AND KEEPS REALTIME PERFORMANCE GOING
; a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
