<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-sekere.csd: Sekere
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL   | WIDTH | HEIGHT | X | Y

; BUTTONS     ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      0                                           ; Shake!
; VALUE DISPLAY BOXES LABEL  | WIDTH | HEIGHT | X |  Y

; SLIDERS                    MIN |  MAX  | EXP | TYPE |   DISP     | WIDTH | HEIGHT | X  | Y
gkamp     init      0.7                                         ; Amplitude, 0 to 1
gkdettack init      .01                                         ; idettack (i-rate), .001 to 1
gknum     init      64                                          ; Number (i-rate), .0001 to 100
gkdamp    init      .5                                          ; Damping (i-rate), 0 to 1
gkmaxshake init      0                                          ; Energy Feedback (i-rate), 0 to 1
; SET INITIAL VALUES OF FLTK VALUATORS
; VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1
kSwitch   changed   gkamp, gkdettack, gknum, gkdamp, gkmaxshake ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then
          reinit    BEGIN
          endif
BEGIN:
asekere   sekere    i(gkamp), i(gkdettack), i(gknum), i(gkdamp), i(gkmaxshake)
          rireturn
          outs      asekere*1.2, asekere*1.2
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
