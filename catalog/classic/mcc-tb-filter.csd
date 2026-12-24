<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-tb-filter.csd: tbvcf: The Filter of the TB-303
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL   | WIDTH | HEIGHT | X | Y

; SWITCHES                           ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                    ; On/Off

; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

; COUNTERS        MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkskip    init      0                    ; Initialisation 0-On 1-Off, 0 to 1
; SLIDERS                    MIN | MAX | EXP | TYPE | DISP | WIDTH | HEIGHT | X  | Y
gkfco     init      1500                 ; Filter Cutoff, 20 to 20000
gkres     init      0.7                  ; Resonance, 0 to 2
gkdist    init      2                    ; Distortion, 0 to 2
gkasym    init      .5                   ; Asymmetry, 0 to 1
gkfrq     init      100                  ; Oscillator Frequency, 20 to 20000
gkgain    init      0.5                  ; Amplitude Rescaling, 0 to 1
; SET INITIAL VALUES OF FLTK VALUATORS
; VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gir       ftgen     1, 0, 131072, 10, 1  ; SINE WAVE FUNCTION TABLE
          instr     1
          if gkOnOff=0 then              ; IF On/Off SWITCH IS SET TO 'OFF'...
          turnoff                        ; TURN THIS INSTRUMENT OFF
          endif                          ; END OF CONDITIONAL BRANCHING
kporttime linseg    0, 0.001, 0.005, 1, 0.005 ; CREATE A VARIABLE FUNCTION THAT RAPIDLY RAMPS UP TO A SET VALUE
kfrq      portk     gkfrq, kporttime     ; SMOOTH MOVEMENT OF SLIDER VARIABLE
kfco      portk     gkfco, kporttime     ; SMOOTH MOVEMENT OF SLIDER VARIABLE
asig      vco       1, kfrq, 1, 0        ; GENERATE A TRIANGLE WAVE AUDIO SIGNAL (NOTE THAT tbvcf EXPECTS A SIGNAL WITHIN THE RANGE -1 TO 1)
kSwitch   changed   gkskip               ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then              ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif
START:
kporttime linseg    0, .01, .01, 1, .01  ; kporttime ramps up to a held value of .01 in .01 of a second
kfco      portk     gkfco, kporttime     ; PORTAMENTO IS APPLIED TO THE SLIDER VARIABLE gkfco IN ORDER TO SMOOTH ITS MOVEMENT SLIGHTLY
ares      tbvcf     asig, kfco, gkres, gkdist, gkasym, i(gkskip)
          outs      (ares * gkgain)*3.8, (ares * gkgain)*3.8 ; FILTER OUTPUT IS SENT TO THE AUDIO OUTPUTS AND SCALED UP IN ORDER TO BE AUDIBLE
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
