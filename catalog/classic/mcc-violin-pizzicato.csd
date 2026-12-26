<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-violin-pizzicato.csd: Pizzicato on Four Strings
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; string tunings (high to low)
giTuning  ftgen     0, 0, -4, -2, 76, 69, 62, 55
; fret positions (high to low)
gifrets   ftgen     0, 0, -4, -2, 0, 0, 0, 0, 0, 0
; play
gimute    ftgen     0, 0, -4, -2, 0, 0, 0, 0, 0, 0

; FLTK INTERFACE CODE

; LABEL     | WIDTH | HEIGHT | X | Y

; SWITCHES                          ON | OFF | TYPE | WIDTH | HEIGHT | X  | Y | OPCODE | INS | STARTTIM | IDUR
gkPluck   init      1                                   ; Pluck

gkMidiOut init      0                                   ; MidiOut

; TEXT BOXES   MIN | MAX | STEP | TYPE | WIDTH | HEIGHT | X  | Y
gkgap     init      0.1                                 ; Gap, 0 to 10
gkdur     init      5                                   ; Duration, 0 to 10

; KNOBS       MIN | MAX | EXP | TYPE | DISP | WIDTH | X | Y
gkamp     init      0.25                                ; Level, 0 to 1

iy        =         70
; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X  | Y

gkNote1   init      48+7*1

iNote     table     1-1, giTuning

iy        =         iy + 20
gkNote2   init      48+7*2

iNote     table     2-1, giTuning

iy        =         iy + 20
gkNote3   init      48+7*3

iNote     table     3-1, giTuning

iy        =         iy + 20
gkNote4   init      48+7*4

iNote     table     4-1, giTuning

iy        =         iy + 20

iy        =         70
; TEXT BOXES    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

ix        =         120
ispace    =         20
; TEXT BOXES     TYPE | FONT | SIZE |    WIDTH     | HEIGHT | X | Y

; SWITCHES                          ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkmute1   init      0                                   ;

gkmute2   init      0                                   ;

gkmute3   init      0                                   ;

gkmute4   init      0                                   ;

ix        =         150
iNButtons =         15                                  ; 7
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

gkStr1    init      0
gkStr2    init      0
gkStr3    init      0
gkStr4    init      0

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

ix        =         750
; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X  | Y

; TEXT BOXES    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE

          opcode    MIDI_Note_to_String, S, i
inum      xin
          strset    0, "C"                              ; Strings for the notes of the chromatic scale linked to integer values
          strset    1, "C#"
          strset    2, "D"
          strset    3, "D#"
          strset    4, "E"
          strset    5, "F"
          strset    6, "F#"
          strset    7, "G"
          strset    8, "G#"
          strset    9, "A"
          strset    10, "A#"
          strset    11, "B"
Snote     strget    inum % 12                           ; Derive note name string from modulus value
ioct      =         int(inum/12) - 1                    ; Derive octave number
SNoteOct  sprintf   "%s%i", Snote, ioct                 ; Concatanate note name and octave number and create a new string
          xout      SNoteOct
          endop

          instr     1                                   ; sense mouse position and velocity and trigger plucks when appropriate

ktrig     trigger   gkPluck, 0.5, 0

          schedkwhen ktrig*(1-gkmute1), 0, 0, 2+(1/10), gkgap*(4-1), gkdur, 1 ; expand the macro for each of the six strings
          schedkwhen ktrig*(1-gkmute2), 0, 0, 2+(2/10), gkgap*(4-2), gkdur, 2
          schedkwhen ktrig*(1-gkmute3), 0, 0, 2+(3/10), gkgap*(4-3), gkdur, 3
          schedkwhen ktrig*(1-gkmute4), 0, 0, 2+(4/10), gkgap*(4-4), gkdur, 4
          endin

giDampMap ftgen     0, 0, 128, -27, 0, 0.9, 36, 0.9, 55, 0.85, 76, 0.55, 127, 0.55

          instr     2                                   ; string pluck
          if gkPluck==0 then
          turnoff
          endif

kfret     table     p4-1, gifrets                       ; read fret position from table
ktrig     changed   kfret
          if ktrig==1 then
          reinit    RESTART_NOTE
          endif
RESTART_NOTE:
inum      table     p4-1, giTuning                      ; read open string note from table
ifret     table     p4-1, gifrets                       ; read fret position from table

idamp     tablei    inum+ifret, giDampMap               ; string damping factor
iplk      =         0.1
kpick     =         0.3                                 ; pick up position
asig      wgpluck2  iplk, gkamp, cpsmidinn(inum+ifret), kpick, idamp ; use string model, wgpluck
aenv      linsegr   0, 0.0008, 1, p3-0.1008, 0, 0.1, 0  ; amplitude envelope. Attack removes excessive 'click'. Decays to nothing across note duration (p3). Short release stage prevents click if a note is interrupted.
asig      =         asig*aenv                           ; apply amplitude envelope and plucking velocity
          outs      asig*2.6, asig*2.6

          if i(gkMidiOut)==1 then
; MIDI OUTPUT**  without -Q in <CsOptions> this output will go nowhere
          noteondur 1, inum+ifret, 100, p3
          endif

krelease  release

          endin

          instr     3                                   ; (always on) if a note counter value changes update its value in the tuning table
; a macro is created to prevent code repetition which is then expanded six times, once for each string

ktrig1    changed   gkNote1, gkStr1
          if ktrig1==1 then
          tablew    gkNote1, 1-1, giTuning
          reinit    UPDATE_LABEL1

          endif
UPDATE_LABEL1:
iTuning   =         i(gkNote1)
SNoteOct1 MIDI_Note_to_String iTuning

iOutNote  =         i(gkNote1) + i(gkStr1)
SNoteOct1 MIDI_Note_to_String iOutNote

          rireturn
ktrig2    changed   gkNote2, gkStr2
          if ktrig2==1 then
          tablew    gkNote2, 2-1, giTuning
          reinit    UPDATE_LABEL2

          endif
UPDATE_LABEL2:
iTuning   =         i(gkNote2)
SNoteOct2 MIDI_Note_to_String iTuning

iOutNote  =         i(gkNote2) + i(gkStr2)
SNoteOct2 MIDI_Note_to_String iOutNote

          rireturn
ktrig3    changed   gkNote3, gkStr3
          if ktrig3==1 then
          tablew    gkNote3, 3-1, giTuning
          reinit    UPDATE_LABEL3

          endif
UPDATE_LABEL3:
iTuning   =         i(gkNote3)
SNoteOct3 MIDI_Note_to_String iTuning

iOutNote  =         i(gkNote3) + i(gkStr3)
SNoteOct3 MIDI_Note_to_String iOutNote

          rireturn
ktrig4    changed   gkNote4, gkStr4
          if ktrig4==1 then
          tablew    gkNote4, 4-1, giTuning
          reinit    UPDATE_LABEL4

          endif
UPDATE_LABEL4:
iTuning   =         i(gkNote4)
SNoteOct4 MIDI_Note_to_String iTuning

iOutNote  =         i(gkNote4) + i(gkStr4)
SNoteOct4 MIDI_Note_to_String iOutNote

          rireturn
          endin

          instr     6                                   ; fret position changed

          tableiw   i(gkStr1), 1-1, gifrets
          tableiw   i(gkStr2), 2-1, gifrets
          tableiw   i(gkStr3), 3-1, gifrets
          tableiw   i(gkStr4), 4-1, gifrets
          endin
</CsInstruments>
<CsScore>
i 1 0 36  ; trigger plucks when required
i 3 0 36  ; sense changes of note number counters
</CsScore>
</CsoundSynthesizer>
