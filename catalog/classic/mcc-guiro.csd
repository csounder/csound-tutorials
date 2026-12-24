<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-guiro.csd: Guiro
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL   | WIDTH | HEIGHT | X | Y

; BUTTONS     ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      0     ; Scrape!
; VALUE DISPLAY BOXES LABEL  | WIDTH | HEIGHT | X |  Y

; SLIDERS                     MIN |  MAX  | EXP | TYPE |   DISP     | WIDTH | HEIGHT | X  | Y
gkamp     init      0.4   ; Amplitude, 0 to 1
gkdettack init      .01   ; idettack (i-rate), .001 to 1
gknum     init      128   ; Number of Grooves (i-rate), 1.01 to 100
gkdamp    init      .47   ; Damping (i-rate), 0 to .75
gkmaxshake init      0    ; Energy Feedback (i-rate), 0 to 1
gkfreq    init      2500  ; Main Resonant Frequency (i-rate), 200 to 8000
gkfreq1   init      4000  ; 1st Resonant Frequency (i-rate), 200 to 8000
; SET INITIAL VALUES OF FLTK VALUATORS
; VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1     ; GUIRO INSTRUMENT
aguiro    guiro     gkamp, i(gkdettack), i(gknum), i(gkdamp), i(gkmaxshake), i(gkfreq), i(gkfreq1)
          outs      aguiro, aguiro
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
