<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-mandolin.csd: Mandolin
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL      | WIDTH | HEIGHT | X | Y

; BUTTONS     ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      0                              ; Pluck!
; VALUE DISPLAY BOXES LABEL  | WIDTH | HEIGHT | X |  Y

; SLIDERS                     MIN  | MAX   | EXP | TYPE |   DISP   | WIDTH | HEIGHT | X   | Y
gkamp     init      0.3                            ; Amplitude, 0 to 1
gkfreq    init      250                            ; Frequency, 20 to 10000
gkpluck   init      0.1                            ; Pluck Position, 0.001 to 1
gkdetune  init      0.9                            ; Detune, 0.9 to 2
gkgain    init      0.97                           ; Gain, 0.97 to 1
gksize    init      1                              ; Size, 0.004 to 2
; SET INITIAL VALUES OF FLTK VALUATORS
; VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gifn      ftgen     2, 0, 16384, 1, "mandpluk.aiff", 0, 0, 1
          instr     1
iMIDIActiveValue =         1                       ; IF MIDI ACTIVATED
iMIDIflag =         0                              ; IF FLTK ACTIVATED
          mididefault iMIDIActiveValue, iMIDIflag  ; IF NOTE IS MIDI ACTIVATED REPLACE iMIDIflag WITH iMIDIActiveValue
          if iMIDIflag==1 then                     ; IF THIS IS A MIDI ACTIVATED NOTE...
ifreq     =         cpsmidinn(p4)                  ; READ MIDI PITCH VALUES - THIS VALUE CAN BE MAPPED TO GRAIN DENSITY AND/OR PITCH DEPENDING ON THE SETTING OF THE MIDI MAPPING SWITCHES
ivel      =         0+p5*(1-(0))/127               ; READ NOTE VELOCITY. WILL BE WITHIN THE RANGE 0 AND 1
iamp      init      i(gkamp) * ivel
          else                                     ; OTHERWISE (FLTK)...
ifreq     init      i(gkfreq)                      ; SMOOTH VARIABLE CHANGES WITH PORTK
iamp      init      i(gkamp)                       ; APPLY PORTAMENTO SMOOTHING
          endif                                    ; END OF THIS CONDITIONAL BRANCH
ares      mandol    iamp, ifreq, gkpluck, gkdetune, gkgain, gksize, gifn ; [, iminfreq]
aenv      linsegr   1, 0.01, 0                     ; ANTI-CLICK ENVELOPE
          outall    (ares*aenv)*7.1                ; SEND AUDIO TO OUTPUTS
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
