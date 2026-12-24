<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-marimba-model.csd: Marimba
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL      | WIDTH | HEIGHT | X | Y

; BUTTONS     ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      0                  ; Strike!
; VALUE DISPLAY BOXES LABEL  | WIDTH | HEIGHT | X |  Y

; SLIDERS                     MIN    | MAX  |  EXP | TYPE |   DISP     | WIDTH | HEIGHT | X   | Y
gkamp     init      0.3                ; Amplitude, 0 to 1
gkfreq    init      250                ; Frequency, 20 to 10000
gkhrd     init      0.5                ; Stick Hardness, 0 to 1
gkpos     init      0.4                ; Strike Position, 0 to 1
gkvibf    init      0.5                ; Vibrato Frequency, 0 to 15
gkvamp    init      0                  ; Vibrato Amplitude, 0 to 1
gkdec     init      1                  ; Decay Time, 0 to 5
gkdoubles init      0.00001            ; Doubles (% likelihood), 0.00001 to 100
gktriples init      0.00001            ; Triples (% likelihood), 0.00001 to 100
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS     TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkimp     init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; SET INITIAL VALUES OF FLTK VALUATORS
; VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gimp1     ftgen     1, 0, 1024, 1, "marmstk1.wav", 0, 0, 0
gimp2     ftgen     2, 0, 1048576, 1, "Songpan.wav", 0, 0, 1
givibfn   ftgen     0, 0, 4096, 10, 1  ; A SINE WAVE
          instr     1                  ; FLTK ACTIVATED INSTRUMENT
iMIDIActiveValue =         1           ; IF MIDI ACTIVATED
iMIDIflag =         0                  ; IF FLTK ACTIVATED
          mididefault iMIDIActiveValue, iMIDIflag ; IF NOTE IS MIDI ACTIVATED REPLACE iMIDIflag WITH iMIDIActiveValue
          if iMIDIflag==1 then         ; IF THIS IS A MIDI ACTIVATED NOTE...
ifreq     =         cpsmidinn(p4)      ; READ MIDI PITCH VALUES - THIS VALUE CAN BE MAPPED TO GRAIN DENSITY AND/OR PITCH DEPENDING ON THE SETTING OF THE MIDI MAPPING SWITCHES
ivel      =         0+p5*(1-(0))/127   ; READ NOTE VELOCITY. WILL BE WITHIN THE RANGE 0 AND 1
iamp      init      i(gkamp) * ivel
          else                         ; OTHERWISE (FLTK)...
ifreq     init      i(gkfreq)          ; SMOOTH VARIABLE CHANGES WITH PORTK
iamp      init      i(gkamp)           ; APPLY PORTAMENTO SMOOTHING
          endif                        ; END OF THIS CONDITIONAL BRANCH
kSwitch   changed   gkhrd, gkpos, gkdec, gkdoubles, gktriples ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then
          reinit    UPDATE
          endif
UPDATE:
imp       =         i(gkimp)+1
ares      marimba   iamp, ifreq, i(gkhrd), i(gkpos), imp, gkvibf, gkvamp, givibfn, i(gkdec), i(gkdoubles), i(gktriples)
          rireturn
aenv      linsegr   1, 0.1, 0          ; CREATE AN AMPLITUDE ENVELOPE. THIS WILL BE USED TO PREVENT CLICKS.
          outall    (ares*aenv)*12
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
