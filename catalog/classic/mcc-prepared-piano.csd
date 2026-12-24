<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-prepared-piano.csd: Prepared Piano
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; LABEL       | WIDTH | HEIGHT | X | Y

; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; BORDERS                                                                                                                                                  TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; BUTTONS      ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      0      ; Note On/Off(MIDI)
gkrattle1 init      1      ; On/Off
gkrubber1 init      1      ; On/Off

; VALUE DISPLAY BOXES LABEL  | WIDTH | HEIGHT | X |  Y

; TEXT BOX INPUT      MIN | MAX |  STEP | TYPE | WIDTH | HEIGHT | X | Y
gkposRat1 init      0.6    ; Position, 0 to 1
gkMDRRat1 init      1000   ; Mass Density Ratio, 0 to 10000
gkFrqRat1 init      30     ; Frequency, 0.1 to 1000
gkLenRat1 init      0.001  ; Length, 0 to 1
gkposRub1 init      0.7    ; Position, 0 to 1
gkMDRRub1 init      1000   ; Mass Density Ratio, 0 to 10000
gkFrqRub1 init      40     ; Frequency, 0 to 1000
gkLosRub1 init      1000   ; Loss, 0 to 10000
; SET INITIAL VALUES  VALUE | HANDLE

; SLIDERS                     MIN |   MAX   | EXP | TYPE |   DISP    | WIDTH | HEIGHT | X  | Y
gkMuteThresh init      0.9 ; Mute Thresh., 0.1 to 1
gkmute    init      0      ; MUTE, 0 to 1

gkreinit  init      0      ; REINIT., 0 to 1

gkfreqS   init      100    ; String Frequency (i-rate), 20 to 10000
gkD       init      0      ; Detuning (i-rate), 0 to 5000
gkK       init      1      ; Stiffness (i-rate), 1 to 1000
gkT30     init      12     ; 30 dB Decay time (i-rate), .1 to 30
gkB       init      0.002  ; High Frequency Loss (i-rate), 0.0001 to 1
gkmass    init      1      ; Hammer Mass (i-rate), 0.0001 to 10
gkfreqH   init      10000  ; Hammer Frequency (i-rate), 20 to 40000
gkinit    init      -0.01  ; Hammer Initial Position (i-rate), 0 to 0.5
gkpos     init      0.09   ; Hammer Position Along String (i-rate), .004 to .996
gkvel     init      50     ; Normalised String Velocity (i-rate), 0 to 100
gksfreq   init      0      ; Scanning Frequency (i-rate), 0 to 100
gksspread init      0.1    ; Scanning Frequency Spread (i-rate), 0 to 1
gkOutGain init      0.75   ; Output Gain, 0 to 1
; COUNTERS        MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkNS      init      3      ; Number of Strings, 1 to 50

; ;;;;;;;;;;;;;;;;;;BOUNDARY CONDITIONS
; GENERAL_TEXT_SETTINGS   isize, ifont, ialign, ired, igreen, iblue

; FLBUTBANK  TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | IOPCODE | P1 | P2 | P3
gkbcL     init      0
gkbcR     init      0
; GENERAL_TEXT_SETTINGS   isize, ifont, ialign, ired, igreen, iblue

; SET INITIAL VALUES OF FLTK VALUATORS
; VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; WIDTH | HEIGHT | X | Y

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
; COUNT | POSITION | MASS DENSITY RATIO OF RATTLE/STRING | FREQUENCY OF RATTLE | VERTICAL LENGTH OF THE RATTLE/ RUBBER LOSS
girattles ftgen     1, 0, 8, -2, 1, 0.6, 10, 100, 0.001
girubbers ftgen     2, 0, 8, -2, 1, 0.7, 50, 500, 1000
          instr     2
kOnTrig   trigger   gkOnOff, 0.5, 0
kOffTrig  trigger   gkOnOff, 0.5, 1
          if kOnTrig==1 then
          event     "i", 1, 0, 3600, gkfreqS
          endif
          endin

          instr     1      ; SOUND PRODUCING INSTRUMENT
imidiflag init      0
          mididefault 1, imidiflag
          if gkOnOff==0&&imidiflag=0 then
          turnoff
          endif
ifreqS    =         cpsmidinn(p4)
kreinit   changed   gkD, gkK, gkT30, gkB-0.0001, gkmass, gkfreqH, gkinit, gkpos, gkvel, gksfreq, gksspread, gkNS, \
                      gkrattle1, gkposRat1, gkMDRRat1, gkFrqRat1, gkLenRat1, gkrubber1, gkposRub1, gkMDRRub1, \
                      gkFrqRub1, gkLosRub1
ktrig     changed   kreinit
ktrig2    delayk    ktrig, 0.05
ktrig     samphold  ktrig, ktrig+ktrig2

          if kreinit==1 then
          reinit    RESTART_PREPIANO
          endif
RESTART_PREPIANO:
; COUNT        |  POSITION    | MASS DENSITY RATIO OF RATTLE/STRING | FREQUENCY OF RATTLE | VERTICAL LENGTH OF THE RATTLE/ RUBBER LOSS
girattles ftgen     1, 0, 8, -2, i(gkrattle1), i(gkposRat1), i(gkMDRRat1), i(gkFrqRat1), i(gkLenRat1)
girubbers ftgen     2, 0, 8, -2, i(gkrubber1), i(gkposRub1), i(gkMDRRub1), i(gkFrqRub1), i(gkLosRub1)
; OUTPUTS OPCODE  BASE-FREQ | NUM_OF_STRINGS | DETUNING | STIFFNESS | 30 DB DECAY TIME | HIGH_FREQUENCY_LOSS | LEFT_BOUNDARY_CONDITION | RIGHT_BOUNDARY_CONDITION | HAMMER_MASS | HAMMER_FREQUENCY | HAMMER_INITIAL_POSITION | POSITION_ALONG_STRING | HAMMER_VELOCITY | SCANNING_FREQ | SCANNING_FREQ_SPREAD | RATTLES_FUNCTION_TABLE | RUBBERS_FUNCTION_TABLE
al, ar    prepiano  ifreqS, i(gkNS), i(gkD), i(gkK), i(gkT30), i(gkB), i(gkbcL)+1, i(gkbcR)+1, i(gkmass), i(gkfreqH), \
                      i(gkinit), i(gkpos), i(gkvel), i(gksfreq), i(gksspread), girattles, girubbers
aenv      linsegr   1, 0.1, 0

; EMERGENCY GATE - CUTS AUDIO OUT COMPLETELY IF prepiano STARTS TO EXPLODE ON ACCOUNT OF A PARTICULAR COMBINATION OF INPUT PARAMETERS
krms      rms       al     ; scan RMS of left channel
kgate     =         krms>i(gkMuteThresh)?0 : 1 ; gate 'on' or 'off' (1 or zero) depending on rms value
agate     interp    kgate  ; interpolate to a-rate. agate will ramp from 1 to zero (or vice versa) across the duration of ksmps. This will be a bit smoother and less 'clicky' than a simple zero to 1 switch (i.e. if using 'upsamp')
ktrig     changed   kgate  ; trigger for updating FLTK indicator
krel      release          ; sense release
          if krel==1 then  ; always deactivate indicator when note is released
          endif
al        =         al * gkOutGain * aenv * agate
ar        =         ar * gkOutGain * aenv * agate
          outs      al, ar
          endin
</CsInstruments>
<CsScore>
i 2 0 14
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
