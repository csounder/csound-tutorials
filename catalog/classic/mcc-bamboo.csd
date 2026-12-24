<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-bamboo.csd: Bamboo
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL       | WIDTH | HEIGHT | X | Y

; BUTTONS     ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      -1    ; Shake!

; VALUE DISPLAY BOXES LABEL  | WIDTH | HEIGHT | X |  Y

; SLIDERS                     MIN | MAX    | EXP | TYPE |   DISP     | WIDTH | HEIGHT | X   | Y
gkamp     init      0.6   ; Amplitude, 0 to 1
gkdettack init      .01   ; idettack (i-rate), .001 to 1
gknum     init      1.25  ; Number of Bamboo Beads (i-rate), .0001 to 100
gkdamp    init      0     ; Internal Damping (i-rate), -1 to .05
gkmaxshake init      0    ; Energy Feedback (i-rate), 0 to 1
gkfreq    init      2800  ; Main Resonant Frequency (i-rate), 200 to 8000
gkfreq1   init      2240  ; 1st Resonant Frequency (i-rate), 200 to 8000
gkfreq2   init      3360  ; 2nd Resonant Frequency (i-rate), 200 to 8000
; SET INITIAL VALUES OF FLTK VALUATORS
; VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1
ktrigger  changed   gkdettack, gknum, gkdamp, gkmaxshake, gkfreq, gkfreq1, gkfreq2
          if ktrigger=1 then
          reinit    UPDATE
          endif
UPDATE:
abamboo   bamboo    gkamp, i(gkdettack), i(gknum), i(gkdamp), i(gkmaxshake), i(gkfreq), i(gkfreq1), i(gkfreq2)
          rireturn
          outs      abamboo, abamboo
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
