<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-brass-model.csd: A Brass Instrument
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL     | WIDTH | HEIGHT | X | Y

; ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1         ; On/Off

; VALUE DISPLAY BOXES     WIDTH | HEIGHT | X |  Y

; SLIDERS                    MIN  |   MAX | EXP | TYPE |  DISP  | WIDTH | HEIGHT | X | Y
gkamp     init      0.18      ; (Opcode) Amplitude, 0.001 to 20
gkfreq    init      400       ; Frequency, 1 to 20000
gktens    init      0.4       ; Lip Tension, 0.001 to 5
gkatt     init      0.01      ; Attack Time, 0.0001 to 2
gkMinFrq  init      20        ; Minimum Frequency (i-rate), 1 to 5000
gkvibf    init      5         ; Vibrato Frequency (hertz), 0 to 16
gkvamp    init      0.01      ; Vibrato Amplitude, 0 to 0.1
gkoutamp  init      1         ; Output Amplitude, 0.1 to 100

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE

          instr     1         ; WGBRASS INSTRUMENT
          if gkOnOff==0 then  ; SENSE IF FLTK INSTRUMENT ON/OFF SWITCH IS NOT OFF (IN WHICH CASE SKIP THE NEXT LINE)
          turnoff             ; TURN THIS INSTRUMENT OFF IMMEDIATELY
          endif               ; A LABEL
givfn     ftgenonce 0, 0, 256, 10, 1 ; VIBRATO WAVEFORM (A SINE WAVE)
iporttime =         0.03
kporttime linseg    0, 0.001, iporttime, 1, iporttime
kfreq     portk     gkfreq, kporttime
ktens     portk     gktens, kporttime
ktrig     changed   gkMinFrq
          if ktrig==1 then
          reinit    UPDATE
          endif
UPDATE:
ares      wgbrass   gkamp, kfreq, ktens, i(gkatt), gkvibf, gkvamp, givfn, i(gkMinFrq)
          rireturn
          outall    (ares*gkoutamp)*6.4
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
