<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-fm-envelopes.csd: FM with Envelopes and Presets
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL                        | WIDTH | HEIGHT | X | Y

; BORDERS    ITYPE, IFONT, ISIZE, IWIDTH, IHEIGHT, IX, IY

; FLBUTBANK  TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | IOPCODE | P1 | P2 | P3
gkFLTK_MIDI init      0
; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; BUTTONS       ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR  | p4(CarRatio) | p5(ModRatio) | p6(BasFrq) | p7(index) | p8(NdxAtt) | p9(NdxDec) | p10(NdxSlev) | p11(NdxRel) | p12(NdxDel | p13(AmpAtt) | p14(AmpDec) | p15(AmpSlev) | p16(AmpRel) | p17(AmpDel)
gkMetalPlate init      0              ; Metal plate
gkClarinet init      0                ; Clarinet
gkTrumpet init      0                 ; Trumpet
gkBassoon init      0                 ; Bassoon
; GENERAL_TEXT_SETTINGS  SIZE | FONT | ALIGN | RED | GREEN | BLUE

; VALUE DISPLAY BOXES     WIDTH | HEIGHT | X |  Y

; SLIDERS                    MIN  |   MAX | EXP | TYPE |   DISP     | WIDTH | HEIGHT | X | Y
gkbasefreq init      325              ; Base frequency, 20 to 20000
gkindex   init      5                 ; Modulator: Modulation index, 0 to 20
gkCarAmp  init      0.2               ; Carrier: Amplitude, 0 to 1
; KNOBS        MIN  | MAX | EXP | TYPE | DISP | WIDTH | X | Y
gkndxatt  init      .005              ; Envelope: Attack, .005 to 8
gkndxdec  init      3                 ; Envelope: Decay, 0 to 15
gkndxslev init      0                 ; Envelope: Sustain, 0 to 1
gkndxrel  init      .5                ; Envelope: Release, 0 to 15
gkndxdel  init      0                 ; Delay: Delay, 0 to 8
gkampatt  init      .005              ; Envelope 2: Attack, .005 to 8
gkampdec  init      7                 ; Envelope 2: Decay, 0 to 15
gkampslev init      0                 ; Envelope 2: Sustain, 0 to 1
gkamprel  init      .5                ; Envelope 2: Release, 0 to 15
gkampdel  init      0                 ; Delay: Delay 2, 0 to 8
; VALUE BOXES         MIN | MAX | STEP | TYPE | WIDTH | HEIGHT | X  | Y
gkCarRatio init      1                ; Carrier: Frequency, .125 to 8
gkModRatio init      1.377            ; Modulator: Frequency, .125 to 8
; TEXT BOXES          TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; SET INITIAL VALUES

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1                 ; MIDI INPUT INSTRUMENT
          if gkFLTK_MIDI=1 then       ; IF FLTK/MIDI SWITCH IS SET TO 'FLTK'...
          turnoff                     ; TURN THIS INSTRUMENT OFF
          endif                       ; END OF CONDITIONAL BRANCHING
icps      =         cpsmidinn(p4)     ; READ CYCLES PER SECOND VALUE FROM MIDI INPUT
iamp      =         1*p5/127          ; READ IN A NOTE VELOCITY VALUE FROM THE MIDI INPUT
; P1 | P4 | P5
aoutL, aoutR subinstr  2, icps, iamp  ; ACTIVATE A SUB-INSTRUMENT
          outs      aoutL*.99, aoutR*.99 ; SEND AUDIO TO SPEAKERS
          endin

          instr     2                 ; FM INSTRUMENT
kactive1  active    1                 ; SENSE NUMBER OF ACTIVE INSTANCES OF INSTRUMENT 1 (I.E. MIDI ACTIVATED INSTRUMENT)
          if gkFLTK_MIDI=0&&kactive1=0 then ; IF FLTK/MIDI SWITCH IS SET TO 'MIDI' AND NO MIDI NOTES ARE ACTIVE...
          turnoff                     ; TURN THIS INSTRUMENT
          endif                       ; END OF CONDITIONAL BRANCHING
          if gkFLTK_MIDI = 1 then     ; IF FLTK/MIDI SWITCH IS SET TO 'FLTK'...
kCarAmp   =         gkCarAmp          ; SET kamp TO FLTK SLIDER VALUE gkamp
kbasefreq =         gkbasefreq        ; SET FUNDEMENTAL TO FLTK SLIDER gkfund
          else                        ; OTHERWISE...
kbasefreq =         p4                ; SET FUNDEMENTAL TO RECEIVED p4 RECEIVED FROM INSTR 1. I.E. MIDI PITCH
kCarAmp   =         p5 * gkCarAmp     ; SET AMPLITUDE TO RECEIVED p5 RECEIVED FROM INSTR 1 (I.E. MIDI VELOCITY) MULTIPLIED BY FLTK SLIDER gkamp.
          endif                       ; END OF CONDITIONAL BRANCHING
kndxenv   madsr     i(gkndxatt), i(gkndxdec), i(gkndxslev) + .0000001, i(gkndxrel), i(gkndxdel) ; LINE SEGMENT ENVELOPE WITH MIDI RELEASE MECHANISM
kpeakdeviation =         kbasefreq * gkindex * kndxenv
aModulator oscili    kpeakdeviation, kbasefreq * gkModRatio, 1
kampenv   mxadsr    i(gkampatt), i(gkampdec), i(gkampslev) + .0000001, i(gkamprel), i(gkampdel) ; EXPONENTIAL ENVELOPE WITH MIDI RELEASE MECHANISM
aCarrier  oscili    kCarAmp * kampenv, (kbasefreq * gkCarRatio) + aModulator, 1
          outs      aCarrier*.99, aCarrier*.99
          endin

          instr     3                 ; PRESET
; OPCODE  TRIGGER | VALUE | DESTINATION_HANDLE

          endin
</CsInstruments>
<CsScore>
f 1 0 129 10 1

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
