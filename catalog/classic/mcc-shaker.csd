<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-shaker.csd: Shaker
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL    | WIDTH | HEIGHT | X | Y

; BUTTONS     ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      0        ; Shake!

; VALUE DISPLAY BOXES LABEL  | WIDTH | HEIGHT | X |  Y

; SLIDERS                     MIN | MAX    | EXP | TYPE |   DISP     | WIDTH | HEIGHT | X   | Y
gkamp     init      0.2      ; Amplitude, 0 to 1
gkfreq    init      1        ; Frequency, .5 to 20000
gkbeans   init      30       ; Number of Beans, 1 to 500
gkdamp    init      0.99     ; Damping, 0.98 to 1
gkdecay   init      0        ; Decay Time (i-rate), 0 to 1
gkoutgain init      0.5      ; Output Gain, 0 to 10
; COUNTERS       MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gktimes   init      5        ; Number of Shakes, 0 to 50
; SET INITIAL VALUES OF FLTK VALUATORS
; VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1
kSwitch   changed   gkdecay  ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then
          reinit    BEGIN
          endif
BEGIN:
ashaker   shaker    gkamp, gkfreq, gkbeans, gkdamp, gktimes, i(gkdecay)
          rireturn
          outs      (ashaker * gkoutgain)*2.3, (ashaker * gkoutgain)*2.3
          endin
</CsInstruments>
<CsScore>
i 1 0 1
i 1 1 1
i 1 2 1
i 1 3 1
i 1 4 1
i 1 5 1
i 1 6 1
i 1 7 1
</CsScore>
</CsoundSynthesizer>
