<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-bend-midiin.csd: Pitch Bend without a Note
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; SWITCHES                                  ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                       ; On/Off
; FLTK-COUNTERS        MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkBendRange init      2                     ; Bend Range (semitones), -48 to 48
; INITIALISE VALUATORS  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL                      WIDTH | HEIGHT | X | Y
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
giwave    ftgen     0, 0, 4096, 10, 1, 1/4, 1/9, 1/16, 1/25, 1/36, 1/49, 1/64, 1/81 ; A RICH WAVEFORM
          instr     1                       ; SIMPLE SYNTHESIZER WITH PITCH BEND
kstatus, kchan, kdata1, kdata2 midiin       ; read in midi
          if kstatus=224 then               ; conditionally branch when trigger is received and when status byte is something other than zero
kval      =         (kdata2-64)/32
          endif
kbend     =         kval*gkBendRange        ; kbend RESCALED TO COVER SEMITONE RANGE DEMANDED BY FLTK COUNTER
kbend     =         semitone(kbend)         ; CONVERTED TO A RATIO OF TRANSPOSITION
kporttime linseg    0, 0.01, 0.01           ; A FUNCTION THAT QUICKLY RAMPS UP FROM ZERO TO A HELD VALUE THAT WILL BE USED AS PORTAMENTO TIME
kbend     portk     kbend, kporttime        ; APPLY PORTAMENTO SMOOTHING TO PITCH BEND VARIABLE
; OUTPUT OPCODE AMPLITUDE |  FREQUENCY   | FUNCTION_TABLE
asig      poscil    0.2, 440*kbend, giwave  ; CREATE AUDIO OSCILLATOR
          outall    asig*4.3                ; SEND AUDIO OUTPUT OF OSCILLATOR TO THE OUTPUT
          if gkOnOff==0 then
          turnoff
          endif
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
