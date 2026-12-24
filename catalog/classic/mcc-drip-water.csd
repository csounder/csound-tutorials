<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-drip-water.csd: Dripping Water
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL       | WIDTH | HEIGHT | X | Y

; BUTTONS                                                       ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM |  DUR
gk1Drip   init      0    ; Single Drip
gkOnOff   init      1    ; Turn the Tap On/Off

; VALUE DISPLAY BOXES  WIDTH | HEIGHT | X | Y

; SLIDERS               MIN  |  MAX  |  EXP | TYPE | DISP       | WIDTH | HEIGHT | X | Y
gkamp     init      0.2  ; Amplitude, 0 to 1
gkdettack init      .01  ; idettack (i-rate), .001 to 1
gknum     init      10   ; Number of Drips (i-rate), .0001 to 100
gkdamp    init      0    ; Damping (i-rate), 0 to 2
gkmaxshake init      0   ; Energy Feedback (i-rate), 0 to 1
gkfreq    init      450  ; Main Resonant Frequency (i-rate), 200 to 8000
gkfreq1   init      600  ; 1st Resonant Frequency (i-rate), 200 to 8000
gkfreq2   init      750  ; 2nd Resonant Frequency (i-rate), 200 to 8000
gktimedelta init      .5 ; Drip Speed (i-rate), 2 to .1
; SET INITIAL VALUES OF FLTK VALUATORS
; VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1    ; TRIGGERS RECURRENT DRIPPING
; SENSE FLTK ON/OFF SWITCH
          if gkOnOff=0 then
          turnoff
          endif
; ktrigger, kmintim,    kmaxnum, kinsnum, kwhen, kdur
          schedkwhen 1, gktimedelta, 0, 2, 0, -1
          endin

          instr     2    ; DRIPWATER INSTRUMENT
adripwater dripwater gkamp, i(gkdettack), i(gknum), i(gkdamp), i(gkmaxshake), i(gkfreq), i(gkfreq1), i(gkfreq2)
          outs      adripwater, adripwater
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
