<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-adsynt-pair.csd: A Bank of Sines in One Opcode
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; LABEL            | WIDTH | HEIGHT | X | Y

; SWITCHES                                             ON | OFF | TYPE | WIDTH | HEIGHT | X  | Y | OPCODE | INS | STARTTIM | DUR p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 p16 p17 p18 p19 p20 p21 p22 p23 p24 p25 p26 p27 p28 p29 p30 p31 p32 p33
gkOnOff   init      1                               ; On/Off(MIDI)

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; FLBUTBANK  TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | IOPCODE | P1 | P2 | P3
gkOpcode  init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; VALUE DISPLAY BOXES     WIDTH | HEIGHT | X | Y

; SLIDERS            MIN  | MAX | EXP | TYPE | DISP   | WIDTH | HEIGHT | X | Y
gkamp     init      0.1                             ; Amplitude, 0 to 1
gkfrq     init      300                             ; Frequency, 20 to 5000
gkmorf    init      0                               ; Morph, 0 to 1
gkpeak    init      50                              ; Peak, 0 to 200
gkshift   init      0.5                             ; Shift, 0 to 1

; SET INITIAL VALUES

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE

gisine    ftgen     0, 0, 131072, 10, 1

; albert clock bell belfast
girtos21  ftgen     0, 0, -22, -2, 2.043260, 1.482916, 1.000000, 3.328848, 4.761811, 1.477056, 0.612007, 2.661295, \
                      1.002793, 4.023776, 0.254139, 2.043916, 4.032463, 2.659438, 4.775560, 5.500494, 3.331014, \
                      0.809697, 2.391301, 0.254098, 1.901476, 2.366563
giamps21_1 ftgen     0, 0, -22, -7, 1, 22, 1        ; flat amplitude response curve
giFiltTab ftgen     1, 0, -22, 20, 7, 1, 50         ; kaiser window curve
giTabs4Morf21 ftgen     0, 0, 2, -2, giamps21_1, giFiltTab

          instr     2
ktrig     changed   gkpeak, gkshift
          if ktrig==1 then
          reinit    REBUILD_TABLE
          endif
REBUILD_TABLE:
giPeakTab ftgen     1, 0, -22, 20, 7, 1, i(gkpeak)
icount    =         0
loop:
; print ftlen(giFiltTab)
ival      tablei    (icount/(ftlen(giFiltTab)-1)) - 0.5 + i(gkshift), giPeakTab, 1, 0, 1 ; raw index, no wrap
          tableiw   ival, icount, giFiltTab
ival      table     icount, giFiltTab
; printf_i "count:%d  val:%f\n", 1, icount, ival
          loop_lt   icount, 1, ftlen(giPeakTab), loop

          endin

          instr     1
iMIDIActiveValue =         1                        ; IF MIDI ACTIVATED
iMIDIflag =         0                               ; IF FLTK ACTIVATED

          if gkOnOff==0&&iMIDIflag==0 then
          turnoff
          endif
kamp      transeg   1, p3, -4, 1
          if iMIDIflag==0 then
kcps      =         gkfrq
kmorf     =         gkmorf
          else
kcps      init      cpsmidinn(p4)
kmorf     init      (1*p5/127)
          endif
iwfn      =         gisine
ifreqfn   =         girtos21
icnt      =         ftlen(ifreqfn)
iMorfTab  ftgentmp  0, 0, -ftlen(ifreqfn), -2, 0
ktrig     changed   gkpeak, gkshift
          if ktrig==1 then
          reinit    REINIT_FTMORF
          endif
REINIT_FTMORF:
          ftmorf    kmorf, giTabs4Morf21, iMorfTab  ; MORPH BETWEEN UNSCALED SPECTRUM AND SCALED SPECTRUM
          rireturn
kEnv      linsegr   0, 0.01, 1, 0.05, 0
          if gkOpcode==0 then
asig      adsynt    gkamp*0.1*kEnv, kcps, iwfn, ifreqfn, iMorfTab, icnt
          else
asig      adsynt2   gkamp*0.1*kEnv, kcps, iwfn, ifreqfn, iMorfTab, icnt
          endif
          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
i 2 0 14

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
</CsScore>
</CsoundSynthesizer>
