<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-bowed-string.csd: A Bowed String
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          maxalloc  3, 1                     ; restrict polyphony of instr 2 to '1'/monophonic.
; FLTK INTERFACE CODE

; LABEL | WIDTH | HEIGHT | X | Y

; BUTTONS                                 ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                        ; Bow / Off (MIDI)

gklegato  init      0                        ; Legato (MIDI)
; SLIDERS                 MIN |   MAX   | EXP | TYPE | DISP | WIDTH | HEIGHT | X  | Y
gkporttime init      0.1                     ; Portamento time, 0.01 to 3
; VALUE DISPLAY BOXES LABEL  | WIDTH | HEIGHT | X |  Y

; SLIDERS                      MIN |   MAX   | EXP | TYPE |   DISP    | WIDTH | HEIGHT | X  | Y
gkamp     init      0.3                      ; Amplitude, 0 to 1
gkfreq    init      170                      ; Frequency, 20 to 4000
gkpres    init      3                        ; Bow pressure, 0.01 to 90
gkminfreq init      20                       ; Minimum Frequency (i-rate and optional), 20 to 20000
gkRvbSend init      0.2                      ; Reverb send, 0 to 1
gkRvbSize init      0.8                      ; Reverb size, 0.5 to 0.99

; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; BUTTONS                                 ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkPresEnv init      0                        ; On / Off

; TEXT BOXES       TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; VALUE DISPLAY BOXES LABEL  | WIDTH | HEIGHT | X |  Y

; KNOBS       MIN    |   MAX | EXP|  TYPE |  DISP    | WIDTH | X |  Y
gkPlev1   init      90                       ; Bow pressure envelope: Level 1, 0.01 to 90
gkPtim1   init      0.1                      ; Bow pressure envelope: Time 1, 0.001 to 5
gkPlev2   init      1                        ; Bow pressure envelope: Level 2, 0.01 to 90
gkPtim2   init      0.1                      ; Bow pressure envelope: Time 2, 0.001 to 5
gkPSusLev init      90                       ; Bow pressure envelope: Sustain level, 0.01 to 90
gkPRelTim init      0.1                      ; Bow pressure envelope: Release time, 0.001 to 5
gkPRelLev init      90                       ; Bow pressure envelope: Release level, 0.01 to 90

; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; VALUE DISPLAY BOXES LABEL  | WIDTH | HEIGHT | X |  Y

; KNOBS        MIN   | MAX | EXP|  TYPE |  DISP    | WIDTH | X |  Y
gkrat     init      .127236                  ; Bow position: Position, 0.006 to 0.988
gkPosA    init      0                        ; Bow position: Modulation amplitude, 0 to 1
gkPosF    init      0.5                      ; Bow position: Modulation frequency, 0.1 to 50
gkPosIRnd init      0                        ; Bow position: Initial random, 0 to 1

; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; VALUE DISPLAY BOXES LABEL  | WIDTH | HEIGHT | X |  Y

; KNOBS       MIN | MAX | EXP|  TYPE |   DISP  | WIDTH | X | Y
gkvibf    init      4.5                      ; Vibrato: Frequency, 0 to 30
gkvibamp  init      .008                     ; Vibrato: Amplitude, 0 to 0.1
gkVibDel  init      1.5                      ; Vibrato: Delay, 0 to 7
gkDeReg   init      0                        ; Vibrato: Deregulate, 0 to 1
gkTriSq   init      0.2                      ; Vibrato: Tri/sq, 0 to 1

; SET INITIAL VALUES FOR VALUATORS

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gisine    ftgen     0, 0, 4096, 10, 1        ; SINE WAVE (USED FOR VIBRATO)
gisqu     ftgen     0, 0, 4096, 7, 1, 2048, 1, 0, -1, 2048, -1
gitri     ftgen     0, 0, 4096, 7, 0, 1024, 1, 2048, -1, 1024, 0
gimix     ftgen     0, 0, 4096, 2, 0
giMixTabs ftgen     0, 0, 2, -2, gitri, gisqu
gasendL, gasendR init      0

          opcode    lineto2, k, kk
kinput, ktime xin
ktrig     changed   kinput, ktime            ; reset trigger
          if ktrig==1 then                   ; if new note has been received or if portamento time has been changed...
          reinit    RESTART
          endif
RESTART:                                     ; restart 'linseg' envelope
          if i(ktime)==0 then                ; 'linseg' fails if duration is zero...
koutput   =         i(kinput)                ; ...in which case output simply equals input
          else
koutput   linseg    i(koutput), i(ktime), i(kinput) ; linseg envelope from old value to new value
          endif
          rireturn
          xout      koutput
          endop

          instr     99                       ; mix tables for vibrato function
gkftndx   =         1
          ftmorf    gkTriSq, giMixTabs, gimix
          endin

          instr     1                        ; MIDI ACTIVATED INSTRUMENT
          if p4 == 0 then                    ; SENSE FLTK ON/OFF SWITCH
          turnoff                            ; TURNOFF THIS INSTRUMENT IMMEDIATELY
          endif
ioct      =         octmidinn(p4)            ; READ NOTE VALUES FROM MIDI INPUT IN THE 'OCT' FORMAT
iamp      =         p5/127                   ; AMPLITUDE IS READ FROM INCOMING MIDI NOTE
          if gklegato==1 then
gkoct     =         ioct                     ; CREATE A K-RATE GLOBAL VARIABLE VERSION OF OCTAVE
gkVAmp    =         iamp
          event_i   "i", 3, 0, -1            ; THE VERY FIRST MIDI NOTE PLAYED WILL TRIGGER AN INFINITELY HELD NOTE IN INSTR 2. THE maxalloc SETTING IN THE ORCHESTRA HEADER WILL PREVENT ANY FURTHER TRIGGERINGS.
          else
kporttime linseg    0, 0.001, 0.05
          if gkPosA>0 then                   ; randomise bowing position
kRatMod   rspline   -gkPosA, gkPosA, gkPosF*0.5, gkPosF*2
; iRatRnd random -i(gkPosIRnd), i(gkPosIRnd)
krat      mirror    gkrat + kRatMod, 0, 1
          else
krat      portk     gkrat, kporttime
          endif
iRatRnd   random    -i(gkPosIRnd), i(gkPosIRnd)
krat      mirror    krat + iRatRnd, 0, 1
kRndVibF  rspline   -gkDeReg, gkDeReg, 1, 5  ; deregulation of vibrato amplitude and frequency for more humanistic results
kvibf     =         gkvibf * (2 ^ kRndVibF)
kRndVibA  rspline   -gkDeReg, gkDeReg, 1, 5
kvibamp   =         gkvibamp * (2 ^ kRndVibA)
          if i(gkVibDel)>0 then              ; vibrato amplitude envelope
kVibEnv   transeg   0, i(gkVibDel), 4, 1
kvibamp   =         kvibamp * kVibEnv
          endif
          if gkPresEnv==1 then
; envelope
kpres     expsegr   i(gkPlev1), i(gkPtim1), i(gkPlev2), i(gkPtim2), i(gkPSusLev), i(gkPRelTim), i(gkPRelLev)
          else
; kpres aftouch 1, 5  ;AFTERTOUCH CONTROL OF BOW PRESSURE
; kpres ctrl7 1, 1, 1, 5 ;MOD. WHEEL CONTROL OF BOW PRESSURE
kpres     =         gkpres
          endif
; PITCH BEND INFORMATION IS READ
iSemitoneBendRange =         2               ; PITCH BEND RANGE IN SEMITONES (WILL BE DEFINED FURTHER LATER) - SUGGESTION - THIS COULD BE CONTROLLED BY AN FLTK COUNTER
imin      =         0                        ; EQUILIBRIUM POSITION
imax      =         iSemitoneBendRange * .0833333 ; MAX PITCH DISPLACEMENT (IN oct FORMAT)
kbend     init      0                        ; PITCH BEND VARIABLE (IN oct FORMAT)
kfreq     =         cpsoct(ioct+ kbend)
aenv      linsegr   1, 3600, 1, 0.01+i(gkPRelTim), 0 ; ANTI-CLICK ENVELOPE
abow      wgbow     gkamp*iamp, kfreq, kpres, krat, kvibf, kvibamp, gimix, i(gkminfreq)
abow      =         abow * aenv
          outs      abow*2.5, abow*2.5       ; SEND AUDIO TO OUTPUTS
gasendL   =         gasendL + (abow * gkRvbSend)
gasendR   =         gasendR + (abow * gkRvbSend)
          endif
          endin

          instr     2                        ; FLTK TRIGGERED INSTRUMENT
          if gkOnOff=0 then                  ; SENSE FLTK ON/OFF SWITCH
          turnoff                            ; TURNOFF THIS INSTRUMENT IMMEDIATELY
          endif
kSwitch   changed   gkminfreq                ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then
          reinit    START
          endif
iporttime =         0.01
kporttime linseg    0, 0.01, iporttime, 1, iporttime
krat      portk     gkrat, kporttime
kfreq     portk     gkfreq, kporttime

          if gkPosA>0 then                   ; randomise bowing position
kRatMod   rspline   -gkPosA, gkPosA, gkPosF*0.5, gkPosF*2
iRatRnd   random    -i(gkPosIRnd), i(gkPosIRnd)
krat      mirror    krat + kRatMod + iRatRnd, 0, 1
          endif
kRndVibF  rspline   -gkDeReg, gkDeReg, 1, 5  ; deregulation of vibrato amplitude and frequency for more humanistic results
kvibf     =         gkvibf * (2 ^ kRndVibF)
kRndVibA  rspline   -gkDeReg, gkDeReg, 1, 5
kvibamp   =         gkvibamp * (2 ^ kRndVibA)
          if i(gkVibDel)>0 then              ; vibrato amplitude envelope
kVibEnv   transeg   0, i(gkVibDel), 4, 1
kvibamp   =         kvibamp * kVibEnv
          endif
          if gkPresEnv==1 then
; envelope
kpres     expsegr   i(gkPlev1), i(gkPtim1), i(gkPlev2), i(gkPtim2), i(gkPSusLev), i(gkPRelTim), i(gkPRelLev)
          else
kpres     portk     gkpres, kporttime
          endif
START:
abow      wgbow     gkamp, kfreq, kpres, krat, kvibf, kvibamp, gimix, i(gkminfreq)
          rireturn
          outs      abow*2.5, abow*2.5
gasendL   =         gasendL + (abow * gkRvbSend)
gasendR   =         gasendR + (abow * gkRvbSend)
          endin

          instr     3                        ; LEGATO MIDI INSTRUMENT
kactive   active    1                        ; sense number of active instances of instr 1
          if kactive==0 then                 ; all no instances of instr 1 are playing, i.e. if all midi notes have been released...
          turnoff                            ; turn this instrument off
          endif
; CREATE PORTAMENTO ON PITCH PARAMETER
kporttime linseg    0, 0.01, 1               ; PORTAMENTO TIME RISES QUICKLY TO A HELD VALUE (0.1)
koct      lineto2   gkoct, kporttime * gkporttime ; APPLY PORTAMENTO TO NOTE CHANGES
kamp      lineto2   gkVAmp, kporttime * gkporttime ; APPLY PORTAMENTO TO AMPLITUDE
kRndVibF  rspline   -gkDeReg, gkDeReg, 1, 5  ; deregulation of vibrato amplitude and frequency for more humanistic results
kvibf     =         gkvibf * (2 ^ kRndVibF)
kRndVibA  rspline   -gkDeReg, gkDeReg, 1, 5
kvibamp   =         gkvibamp * (2 ^ kRndVibA)
          if i(gkVibDel)>0 then              ; vibrato amplitude envelope
kVibEnv   transeg   0, i(gkVibDel), 4, 1
kvibamp   =         kvibamp * kVibEnv
          endif
          if gkPresEnv==1 then
kpres     expsegr   i(gkPlev1), i(gkPtim1), i(gkPlev2), i(gkPtim2), i(gkPSusLev), i(gkPRelTim), i(gkPRelLev)
          else
kpres     =         gkpres
          endif
; PITCH BEND INFORMATION IS READ
iSemitoneBendRange =         2               ; PITCH BEND RANGE IN SEMITONES (WILL BE DEFINED FURTHER LATER) - SUGGESTION - THIS COULD BE CONTROLLED BY AN FLTK COUNTER
imin      =         0                        ; EQUILIBRIUM POSITION
imax      =         iSemitoneBendRange * .0833333 ; MAX PITCH DISPLACEMENT (IN oct FORMAT)
kbend     init      0                        ; PITCH BEND VARIABLE (IN oct FORMAT)
kfreq     =         cpsoct(koct+ kbend)
aenv      linsegr   1, 3600, 1, 0.01+i(gkPRelTim), 0 ; ANTI-CLICK ENVELOPE
abow      wgbow     kamp*gkamp, kfreq, kpres, gkrat, kvibf, kvibamp, gimix, i(gkminfreq)
abow      =         abow *aenv
          outs      abow*2.5, abow*2.5       ; SEND AUDIO TO OUTPUTS
gasendL   =         gasendL + (abow * gkRvbSend)
gasendR   =         gasendR + (abow * gkRvbSend)
          endin

          instr     999
aL, aR    reverbsc  gasendL, gasendR, gkRvbSize, 3000
          outs      aL*2.5, aR*2.5
          clear     gasendL, gasendR
          endin
</CsInstruments>
<CsScore>
i 99  0 36
i 999 0 36

; a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 2 0 14 0 0
</CsScore>
</CsoundSynthesizer>
