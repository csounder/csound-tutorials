<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-voice-limit.csd: How Many Voices?
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkExit    init      0                                       ; Exit Example
; VALUE DISPLAY BOXES    WIDTH | HEIGHT | X |  Y

; MIN  | MAX | EXP | TYPE |  DISP  | WIDTH | HEIGHT | X | Y
gkatt     init      0.01                                    ; Attack Time, 0.01 to 12
gkdec     init      4                                       ; Decay Time, 0.01 to 8
gksus     init      0.6                                     ; Sustain Level, 0 to 1
gkrel     init      1                                       ; Release Time, 0.01 to 12
; COUNTERS       MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT  | X | Y | OPCODE
gkPolyLimit init      1                                     ; Polyphony Limit, 1 to 127

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; NUMBER OF ACTIVE NOTES
; (NOTES IN RELEASE STAGE REGARDED AS INACTIVE)
gkactive  init      0
          instr     1                                       ; NOTE TRIGGERING INSTRUMENT
gkactive  init      i(gkactive) + 1                         ; INCREMENT NOTE COUNTER
          if gkactive>i(gkPolyLimit) then                   ; IF POLYPHONY IS EXCEEDED (THROUGH THE ADDITION OF NEW NOTE)
          turnoff                                           ; REMOVE THIS NOTE
          endif
krel      release                                           ; IF NOTE HELD = 0, IF NOTE RELEASED = 1
ktrig     trigger   krel, 0.5, 0                            ; WHEN RELEASE FLAG CROSSES 0.5 UPWARDS, I.E. NOTE HAS BEEN RELEASED...
          if ktrig==1 then
gkactive  =         gkactive - 1                            ; ...DECREMENT ACTIVE NOTES COUNTER
          endif
icps      =         cpsmidinn(p4)                           ; READ CYCLES PER SECOND VALUES FROM MIDI KEYBOARD INPUT
iamp      =         1*p5/127
; ATT      |  DEC    |  SUS    |   REL
aenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)  ; MIDI SENSING ADSR ENVELOPE WITH LINEAR SEGMENTS
kfco      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)  ; MIDI SENSING ADSR ENVELOPE WITH LINEAR SEGMENTS
; OUTPUT OPCODE   AMP      CPS FUNCTION_TABLE
asig      vco2      0.3*iamp, icps, 0                       ; AUDIO OSCILLATOR
asig      moogvcf2  asig, icps*kfco*6*iamp, 0.6
          outall    (asig*aenv)*2.7                         ; SEND AUDIO BACK TO INSTR 1
          endin

          instr     999                                     ; QUIT
          exitnow                                           ; EXIT CSOUND IMMEDIATELY
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
