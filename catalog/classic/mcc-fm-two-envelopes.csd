<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-fm-two-envelopes.csd: FM: Two Modulators with Envelopes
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

; GENERAL_TEXT_SETTINGS  SIZE | FONT | ALIGN | RED | GREEN | BLUE

; VALUE DISPLAY BOXES     WIDTH | HEIGHT | X |  Y

; SLIDERS                    MIN  |   MAX | EXP | TYPE |   DISP     | WIDTH | HEIGHT | X | Y
gkbasefreq init      325                                        ; Base frequency, 20 to 20000
gkindex   init      5                                           ; Modulator: Modulation index 1, 0 to 20
gkindex2  init      .702                                        ; Modulator: Modulation index 2, 0 to 20
gkCarAmp  init      .61                                         ; Carrier: Amplitude, 0 to 30000
; KNOBS        MIN  | MAX | EXP | TYPE |  DISP    | WIDTH | X  | Y
gkndxatt  init      .002                                        ; Envelope: Attack, .001 to 8
gkndxdec  init      3                                           ; Envelope: Decay, 0 to 15
gkndxslev init      0                                           ; Envelope: Sustain, 0 to 1
gkndxrel  init      .5                                          ; Envelope: Release, 0 to 15
gkndxdel  init      0                                           ; Delay: Delay, 0 to 8
gkndxatt2 init      .002                                        ; Envelope 2: Attack, .001 to 8
gkndxdec2 init      3                                           ; Envelope 2: Decay, 0 to 15
gkndxslev2 init      0                                          ; Envelope 2: Sustain, 0 to 1
gkndxrel2 init      .5                                          ; Envelope 2: Release, 0 to 15
gkndxdel2 init      0                                           ; Delay: Delay 2, 0 to 8
gkampatt  init      .002                                        ; Envelope 3: Attack, .001 to 8
gkampdec  init      7                                           ; Envelope 3: Decay, 0 to 15
gkampslev init      0                                           ; Envelope 3: Sustain, 0 to 1
gkamprel  init      .5                                          ; Envelope 3: Release, 0 to 15
gkampdel  init      0                                           ; Delay: Delay 3, 0 to 8
; VALUE BOXES         MIN | MAX | STEP | TYPE | WIDTH | HEIGHT | X  | Y
gkCarRatio init      1                                          ; Carrier: Frequency, .125 to 8
gkModRatio init      1.377                                      ; Modulator: Modulator 1 frequency, .125 to 8
gkModRatio2 init      1.3853                                    ; Modulator: Modulator 2 frequency, .125 to 8
; TEXT BOXES          TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; SET INITIAL VALUES   VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE

          instr     1                                           ; MIDI INPUT INSTRUMENT
          if gkFLTK_MIDI=1 then                                 ; IF FLTK/MIDI SWITCH IS SET TO 'FLTK'...
          turnoff                                               ; TURN THIS INSTRUMENT OFF
          endif                                                 ; END OF CONDITIONAL BRANCHING
icps      =         cpsmidinn(p4)                               ; READ CYCLES PER SECOND VALUE FROM MIDI INPUT
iamp      =         1*p5/127                                    ; READ IN A NOTE VELOCITY VALUE FROM THE MIDI INPUT
; P1 | P4 | P5
aoutL, aoutR subinstr  2, icps, iamp                            ; ACTIVATE A SUB-INSTRUMENT
          outs      aoutL, aoutR                                ; SEND AUDIO TO SPEAKERS
          endin

          instr     2                                           ; FM INSTRUMENT
kactive1  active    1                                           ; SENSE NUMBER OF ACTIVE INSTANCES OF INSTRUMENT 1 (I.E. MIDI ACTIVATED INSTRUMENT)
          if gkFLTK_MIDI=0&&kactive1=0 then                     ; IF FLTK/MIDI SWITCH IS SET TO 'MIDI' AND NO MIDI NOTES ARE ACTIVE...
          turnoff                                               ; TURN THIS INSTRUMENT
          endif                                                 ; END OF CONDITIONAL BRANCHING
          if gkFLTK_MIDI = 1 then                               ; IF FLTK/MIDI SWITCH IS SET TO 'FLTK'...
kbasefreq =         gkbasefreq                                  ; SET kbasefreq (BASE FREQUENCY) TO SLIDER VARIABLE gkbasefreq
kCarAmp   =         gkCarAmp                                    ; SET kCarAmp (CARRIER AMPLITUDE) TO SLIDER VARIABLE gkCarAmp
          else                                                  ; OTHERWISE...
kbasefreq =         p4                                          ; SET FUNDEMENTAL TO RECEIVED p4 RECEIVED FROM INSTR 1. I.E. MIDI PITCH
kCarAmp   =         p5 * gkCarAmp                               ; SET AMPLITUDE TO RECEIVED p5 RECEIVED FROM INSTR 1 (I.E. MIDI VELOCITY) MULTIPLIED BY FLTK SLIDER gkamp.
          endif                                                 ; END OF CONDITIONAL BRANCHING
kndxenv   madsr     i(gkndxatt), i(gkndxdec), i(gkndxslev) + .0000001, i(gkndxrel), i(gkndxdel) ; LINE SEGMENT ENVELOPE WITH MIDI RELEASE MECHANISM
kndxenv2  madsr     i(gkndxatt2), i(gkndxdec2), i(gkndxslev2) + .0000001, i(gkndxrel2), i(gkndxdel2) ; LINE SEGMENT ENVELOPE WITH MIDI RELEASE MECHANISM
kpeakdeviation =         kbasefreq * gkindex * kndxenv          ; DERIVE PEAK DEVIATION FOR MODULATOR 1
kpeakdeviation2 =         kbasefreq * gkindex2 * kndxenv2       ; DERIVE PEAK DEVIATION FOR MODULATOR 1
aModulator oscili    kpeakdeviation, kbasefreq * gkModRatio, 1  ; CREATE MODULATOR 1
aModulator2 oscili    kpeakdeviation2, kbasefreq * gkModRatio2, 1 ; CREATE MODULATOR 2
aampenv   mxadsr    i(gkampatt), i(gkampdec), i(gkampslev) + .0000001, i(gkamprel), i(gkampdel) ; EXPONENTIAL SEGMENT ENVELOPE WITH MIDI RELEASE MECHANISM
aCarrier  oscili    kCarAmp * aampenv, (kbasefreq * gkCarRatio) + aModulator + aModulator2, 1 ; CREATE CARRIER (ADD MODULATOR OUTPUTS TO FREQUENCY INPUT)
          outs      aCarrier, aCarrier                          ; SEND AUDIO TO OUTPUTS
          endin
</CsInstruments>
<CsScore>
f 1 0 129 10 1  ; A SINE WAVE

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
