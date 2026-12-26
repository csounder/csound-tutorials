<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-exciter.csd: Exciter
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL       | WIDTH | HEIGHT | X | Y

; BUTTONS                           ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                                ; On/Off
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE
; FLBUTBANK  TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | IOPCODE | P1 | P2 | P3
gkInput   init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE
; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; VALUE_DISPLAY_BOXES     WIDTH | HEIGHT | X | Y

; SLIDERS                    MIN | MAX  | EXP | TYPE | DISP     | WIDTH | HEIGHT | X | Y
gkFreq    init      3000                             ; Frequency minimum, 20 to 20000
gkCeil    init      20000                            ; Frequency maximum, 20 to 20000
gkHarmonics init      10                             ; Harmonics amount, 0.1 to 10
gkBlend   init      10                               ; 2nd/3rd order harmonic blend, -10 to 10
gkMix     init      0.5                              ; Dry/wet mix, 0 to 1
gkGain    init      1                                ; Gain, 0 to 5
; SET_INITIAL_VALUES  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1999                             ; the end
          event_i   "e", 0, 30
          endin

          instr     1
; SELECT INPUT
          if gkOnOff==0 then
          turnoff
          endif
          if gkInput==0 then
aInL, aInR diskin2   "ClassicalGuitar.wav", 1, 0, 1  ; SOUND FILE
          else
aInL      diskin2   "fox.wav", 1, 0, 1               ; the live input
aInR      =         aInL
          endif
; SMOOTH PARAMETER CHANGES
kPortTime linseg    0, 0.001, 0.02                   ; A FUNCTION THAT RAMPS UP QUICKLY TO A HELD VALUE
kFreq     portk     gkFreq, kPortTime                ; APPLY PORTAMENTO SMOOTHING
kCeil     portk     gkCeil, kPortTime                ; APPLY PORTAMENTO SMOOTHING
kHarmonics portk     gkHarmonics, kPortTime          ; APPLY PORTAMENTO SMOOTHING
kBlend    portk     gkBlend, kPortTime               ; APPLY PORTAMENTO SMOOTHING
kMix      portk     gkMix, kPortTime                 ; APPLY PORTAMENTO SMOOTHING
kGain     portk     gkGain, kPortTime                ; APPLY PORTAMENTO SMOOTHING
aExL      exciter   aInL, kFreq, kCeil, kHarmonics, kBlend ; 'EXCITE' EACH CHANNEL
aExR      exciter   aInR, kFreq, kCeil, kHarmonics, kBlend
aL        ntrpol    aInL, aExL, kMix                 ; CREATE A DRY WET MIX OF EACH CHANNEL
aR        ntrpol    aInR, aExR, kMix
          outs      aL*kGain, aR*kGain               ; SEND TO OUTPUTS. APPLY GAIN.
          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
f 0 3631

i 1 0 14
</CsScore>
</CsoundSynthesizer>
