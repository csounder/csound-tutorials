<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-rhythmicon.csd: The Rhythmicon
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; VALUE DISPLAY BOXES    WIDTH | HEIGHT | X |  Y

; MIN   |    MAX | EXP | TYPE |    DISP   | WIDTH | HEIGHT | X | Y
gkrate    init      0.5                ; Fundemental Rate, 0.1 to 2
gkfund    init      50                 ; Fundemental Pitch, 20 to 2000
gkgain    init      0.3                ; Gain, 0 to 1
gkdur     init      1                  ; Note Duration, 0.1 to 3
gkrefl    init      0.6                ; Pluck Reflection, 0.001 to 0.999
gkVCOres  init      0.1                ; VCO Resonance, 0 to 1
gkVCOcf   init      8000               ; VCO Cutoff, 100 to 10000

; COUNTERS        MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X  | Y  | OPCODE
gkStartNote init      59               ; Starting Note (MIDI), 0 to 127

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS     TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkvoice   init      0
gkwave    init      0

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

ix        =         10
iwidth    =         50
iheight   =         100
iy        =         350
itype     =         2

; FLlabel isize, ifont, ialign, ired, igreen, iblue

; SWITCHES                                 ON | OFF | TYPE |  WIDTH | HEIGHT   | X | Y  | OPCODE | INS | STARTTIM | DUR | p4
gkC       init      0                  ; 1
ix        =         ix + iwidth
gkD       init      0                  ; 3
ix        =         ix + iwidth
gkE       init      0                  ; 5
ix        =         ix + iwidth
gkF       init      0                  ; 6
ix        =         ix + iwidth
gkG       init      0                  ; 8
ix        =         ix + iwidth
gkA       init      0                  ; 10
ix        =         ix + iwidth
gkB       init      0                  ; 12
ix        =         ix + iwidth
gkC2      init      0                  ; 13
ix        =         ix + iwidth
gkD2      init      0                  ; 15

ix        =         35
iy        =         iy - iheight

; FLlabel isize, ifont, ialign, ired, igreen, iblue

gkCsh     init      0                  ; 2
ix        =         ix + iwidth
gkDsh     init      0                  ; 4
ix        =         ix + iwidth
ix        =         ix + iwidth
gkFsh     init      0                  ; 7
ix        =         ix + iwidth
gkGsh     init      0                  ; 9
ix        =         ix + iwidth
gkAsh     init      0                  ; 11
ix        =         ix + iwidth
ix        =         ix + iwidth
gkCsh2    init      0                  ; 14
ix        =         ix + iwidth
gkDsh2    init      0                  ; 16

; INITIALIZE VALUATORS

; INSTRUCTIONS AND INFO PANEL

; FLlabel isize, ifont, ialign, ired, igreen, iblue

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

gisine    ftgen     0, 0, 131072, 10, 1

          instr     1                  ; MIDI
inum      =         p4                 ; READ IN MIDI NOTE NUMBER
iStartNote init      i(gkStartNote)    ; STARTING NOTE FOR THE RHYTHMICON
          if inum<=iStartNote then     ; IF A NOTE BELOW THE STARTING NOTE IS PLAYED...
          turnoff                      ; ...IT WILL BE IGNORED AND THIS INSTRUMENT WILL BE TURNED OFF
          endif                        ; END OF CONDITIONAL BRANCHING
inum      =         inum - iStartNote  ; CREATE A NEW VALUE FOR inum. I.E. COUNTING BEGINS AT RHYTHMICON START NOTE FROM 1
krate     =         gkrate * inum      ; RATE IS A PRODUCT OF RHYTHMICON NOTE COUNT AND 'RATE' SLIDER
ktrigger  metro     krate              ; GENERATE A METRONOME TRIGGER FOR THIS NOTE
          schedkwhen ktrigger, 0, 0, 30, 0, gkdur, gkfund * inum ; SCHEDULE NOTE PULSE (INSTR 30)
          endin

; DEFINE A MACRO FOR AN FLTK TRIGGERED NOTE

; CREATE INSTRUMENTS 11-26 USING A MACRO EXPANSION OF 'FLTK_NOTE' WITH ARGUMENTS
          instr     11
          if gkC=0 then
          turnoff
          endif
inum      =         p4
krate     =         gkrate * inum
ktrigger  metro     krate
          schedkwhen ktrigger, 0, 0, 30, 0, gkdur, gkfund * inum
          endin

          instr     12
          if gkCsh=0 then
          turnoff
          endif
inum      =         p4
krate     =         gkrate * inum
ktrigger  metro     krate
          schedkwhen ktrigger, 0, 0, 30, 0, gkdur, gkfund * inum
          endin

          instr     13
          if gkD=0 then
          turnoff
          endif
inum      =         p4
krate     =         gkrate * inum
ktrigger  metro     krate
          schedkwhen ktrigger, 0, 0, 30, 0, gkdur, gkfund * inum
          endin

          instr     14
          if gkDsh=0 then
          turnoff
          endif
inum      =         p4
krate     =         gkrate * inum
ktrigger  metro     krate
          schedkwhen ktrigger, 0, 0, 30, 0, gkdur, gkfund * inum
          endin

          instr     15
          if gkE=0 then
          turnoff
          endif
inum      =         p4
krate     =         gkrate * inum
ktrigger  metro     krate
          schedkwhen ktrigger, 0, 0, 30, 0, gkdur, gkfund * inum
          endin

          instr     16
          if gkF=0 then
          turnoff
          endif
inum      =         p4
krate     =         gkrate * inum
ktrigger  metro     krate
          schedkwhen ktrigger, 0, 0, 30, 0, gkdur, gkfund * inum
          endin

          instr     17
          if gkFsh=0 then
          turnoff
          endif
inum      =         p4
krate     =         gkrate * inum
ktrigger  metro     krate
          schedkwhen ktrigger, 0, 0, 30, 0, gkdur, gkfund * inum
          endin

          instr     18
          if gkG=0 then
          turnoff
          endif
inum      =         p4
krate     =         gkrate * inum
ktrigger  metro     krate
          schedkwhen ktrigger, 0, 0, 30, 0, gkdur, gkfund * inum
          endin

          instr     19
          if gkGsh=0 then
          turnoff
          endif
inum      =         p4
krate     =         gkrate * inum
ktrigger  metro     krate
          schedkwhen ktrigger, 0, 0, 30, 0, gkdur, gkfund * inum
          endin

          instr     20
          if gkA=0 then
          turnoff
          endif
inum      =         p4
krate     =         gkrate * inum
ktrigger  metro     krate
          schedkwhen ktrigger, 0, 0, 30, 0, gkdur, gkfund * inum
          endin

          instr     21
          if gkAsh=0 then
          turnoff
          endif
inum      =         p4
krate     =         gkrate * inum
ktrigger  metro     krate
          schedkwhen ktrigger, 0, 0, 30, 0, gkdur, gkfund * inum
          endin

          instr     22
          if gkB=0 then
          turnoff
          endif
inum      =         p4
krate     =         gkrate * inum
ktrigger  metro     krate
          schedkwhen ktrigger, 0, 0, 30, 0, gkdur, gkfund * inum
          endin

          instr     23
          if gkC2=0 then
          turnoff
          endif
inum      =         p4
krate     =         gkrate * inum
ktrigger  metro     krate
          schedkwhen ktrigger, 0, 0, 30, 0, gkdur, gkfund * inum
          endin

          instr     24
          if gkCsh2=0 then
          turnoff
          endif
inum      =         p4
krate     =         gkrate * inum
ktrigger  metro     krate
          schedkwhen ktrigger, 0, 0, 30, 0, gkdur, gkfund * inum
          endin

          instr     25
          if gkD2=0 then
          turnoff
          endif
inum      =         p4
krate     =         gkrate * inum
ktrigger  metro     krate
          schedkwhen ktrigger, 0, 0, 30, 0, gkdur, gkfund * inum
          endin

          instr     26
          if gkDsh2=0 then
          turnoff
          endif
inum      =         p4
krate     =         gkrate * inum
ktrigger  metro     krate
          schedkwhen ktrigger, 0, 0, 30, 0, gkdur, gkfund * inum
          endin

          instr     30                 ; SOUND PRODUCING INSTRUMENT
aenv      linseg    0, 0.005, 1, p3-0.005, 0 ; AMPLITUDE ENVELOPE
ipick     init      0.1                ; PICK-UP POSITION
iplk      random    0.85, 0.98         ; PLUCK POSITION
iamp      init      1                  ; AMPLITUDE

          if gkvoice=0 then
asig      wgpluck2  iplk, 1, p4, ipick, gkrefl ; PLUCKED STRING PHYSICAL MODEL
asig      =         asig  * aenv * gkgain ; SCALE AUDIO SIGNAL USING AMPLITUDE ENVELOPE AND OUTPUT GAIN SLIDER
          elseif gkvoice=1 then
asig      vco       aenv * i(gkgain), p4, i(gkwave)+1, 0.5, gisine
kcf       expon     i(gkVCOcf), p3, 20
asig      moogvcf   asig, kcf, gkVCOres
          endif
          outs      asig, asig         ; SEND AUDIO TO OUTPUTS
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
