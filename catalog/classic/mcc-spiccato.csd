<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-spiccato.csd: The Bow Bounces
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

givibwav  ftgen     0, 0, 4096, 10, 1
giDry     ftgen     0, 0, 1024, -7, 1, 512, 1, 512, 0
giWet     ftgen     0, 0, 1024, -7, 0, 512, 1, 512, 1

indx      =         0
loop:
ival      table     indx, givibwav
isig      =         ival<0?-1 : 1
          tableiw   (abs(ival)^0.75)*isig, indx, givibwav
          loop_lt   indx, 1, ftlen(givibwav), loop

gasendL, gasendR init      0

gkactive  init      0                                   ; Will contain number of active instances of instr 3 when legato mode is chosen. NB. notes in release stage will not be regarded as active.

          opcode    sspline, k, Kiii
kdur, istart, iend, icurve xin                          ; READ IN INPUT ARGUMENTS
imid      =         istart+((iend-istart)/2)            ; SPLINE MID POINT VALUE
isspline  ftgentmp  0, 0, 4096, -16, istart, 4096*0.5, icurve, imid, (4096/2)-1, -icurve, iend ; GENERATE 'S' SPLINE
kspd      =         i(kdur)/kdur                        ; POINTER SPEED AS A RATIO (WITH REFERENCE TO THE ORIGINAL DURATION)
kptr      init      0                                   ; POINTER INITIAL VALUE
kout      tablei    kptr, isspline                      ; READ VALUE FROM TABLE
kptr      limit     kptr+((ftlen(isspline)/(i(kdur)*kr))*kspd), 0, ftlen(isspline)-1 ; INCREMENT THE POINTER BY THE REQUIRED NUMBER OF TABLE POINTS IN ONE CONTROL CYCLE AND LIMIT IT BETWEEN FIRST AND LAST TABLE POINT - FINAL VALUE WILL BE HELD IF POINTER ATTEMPTS TO EXCEED TABLE DURATION
          xout      kout                                ; SEND VALUE BACK TO CALLER INSTRUMENT
          endop

          opcode    wgbowSR, a, ikkkkkiikki             ; wgbow ENCAPSULATED WITHIN A UDO SO THAT ksmps CAN BE REDUCED TO IMPROVE SOUND QUALITY OF VIBRATO AND BOWING POSITION CHANGES
ivel, kcps, kpres, kBowPos, kvibf, kvibamp, ivibwav, iMinFrq, kPosA, kPosF, iPosIRnd xin
          setksmps  4                                   ; REDUCED ksmps. (ksmps = 1 DOESN'T SEEM TO WORK!)
kporttime linseg    0, 0.001, 0.05

          if kPosA>0 then                               ; random spline randomise bowing position
kRatMod   rspline   -kPosA, kPosA, kPosF*0.5, kPosF*2
kBowPos   mirror    kBowPos + kRatMod, 0, 1
          else
kBowPos   portk     kBowPos, kporttime
          endif
iPosRnd   random    -iPosIRnd, iPosIRnd                 ; init time bow random position
kBowPos   mirror    kBowPos + iPosRnd, 0, 1

abow      wgbow     ivel*0.7, kcps, kpres, kBowPos, kvibf, kvibamp, ivibwav, iMinFrq

          xout      abow
          endop

          opcode    RecursiveInstrument, aa, iiiip
inum, ivel, iLayers, iIntSemis, iCount xin
aL, aR    subinstr  p1+1, inum+((iCount-1)*iIntSemis), ivel ; call voice instrument as a subinstrument. Audio will be fed back to this instrument before being sent to the outputs.
          if iCount<iLayers then
aMixL, aMixR RecursiveInstrument inum, ivel, iLayers, iIntSemis, iCount+1
          endif
          xout      aL+aMixR, aR+aMixR
          endop

          instr     1                                   ; READ IN WIDGETS. ALWAYS ON.
gkBowPos  init      0.127236                            ; Bow position: Position, 0.01 to 0.5
gkPEnv    chnget    "PEnv"
gkvibamp  init      0.006                               ; Vibrato: Depth, 0 to 0.3
gkvibf    init      3.5                                 ; Vibrato: Rate, 0 to 30
gkVibRise init      2                                   ; Vibrato: Rise, 0 to 7
gkDereg   init      1                                   ; Vibrato: Deregulate, 0 to 5
gkLegTime init      0.2                                 ; Polyphony: Time, 0.001 to 2
gkRvbSize init      0.7                                 ; Reverb: Size, 0 to 0.99
gkRvbDryWet init      0.4                               ; Reverb: Dry/wet, 0 to 1
gkDry     table     gkRvbDryWet, giDry, 1
gkWet     table     gkRvbDryWet, giWet, 1
gkPosIRnd init      0.05                                ; Bow position: Random offset, 0 to 0.2
gkPosA    init      0.05                                ; Bow position: Modulation amplitude, 0 to 1
gkPosF    init      0.5                                 ; Bow position: Modulation frequency, 0.1 to 50
gklevel   init      1                                   ; Output: Level, 0 to 3
gkPanWidth init      0.2                                ; Output: Pan spread, 0 to 1
gkKybdShift init      0                                 ; Keyboard: Shift, 0 to 127
gkKybdScale init      1                                 ; Keyboard: Scale, 0 to 1
gkLayers  init      1                                   ; Layers: Layers, 1 to 10
gkIntSemis init      2                                  ; Layers: Semitones, 0 to 12
gkDetune  init      0                                   ; Layers: Detune, 0 to 100

gklegato  init      0                                   ; Polyphony: Legato
          if changed(gklegato)==1 then
          if gklegato==1 then
          chnset    "visible(1)", "LegTimeID"
          chnset    "visible(1)", "LegModeID"
          else
          chnset    "visible(0)", "LegTimeID"
          chnset    "visible(0)", "LegModeID"
          endif
          endif

; PRESETS
kpreset   init      1                                   ; Presets preset, 1 to 10: 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10

          if changed(kpreset)==1 then
; N 'PAtt'PAttLev'PDec'PSus'PRel'BowPos  'PosIRnd'PosA'PosF'KybdScale'KybdShift'vibamp'vibf'VibRise'Dereg'legato'LegMode'LegTime'RvbDryWet'RvbSize'PanWidth'level'Layers'IntSemis'Detune
          if kpreset==1 then
          chnset    k(0.1     ), "PAtt"
          chnset    k(-0.4  ), "PAttLev"
          chnset    k(0.1     ), "PDec"
          chnset    k(-90     ), "PSus"
          chnset    k(0.1     ), "PRel"
          chnset    k(0.127236   ), "BowPos"
          chnset    k(0.05  ), "PosIRnd"
          chnset    k(0.05     ), "PosA"
          chnset    k(0.5     ), "PosF"
          chnset    k(1), "KybdScale"
          chnset    k(0), "KybdShift"
          chnset    k(0.006   ), "vibamp"
          chnset    k(3.5     ), "vibf"
          chnset    k(2  ), "VibRise"
          chnset    k(1    ), "Dereg"
          chnset    k(0   ), "legato"
          chnset    k(1  ), "LegMode"
          chnset    k(0.2  ), "LegTime"
          chnset    k(0.4), "RvbDryWet"
          chnset    k(0.7  ), "RvbSize"
          chnset    k(0.2 ), "PanWidth"
          chnset    k(1    ), "level"
          chnset    k(1   ), "Layers"
          chnset    k(2 ), "IntSemis"
          chnset    k(0   ), "Detune"
          endif
          if kpreset==2 then
          chnset    k(0.004     ), "PAtt"
          chnset    k(-0.4  ), "PAttLev"
          chnset    k(0.05     ), "PDec"
          chnset    k(-90     ), "PSus"
          chnset    k(0.1     ), "PRel"
          chnset    k(0.32   ), "BowPos"
          chnset    k(0.05  ), "PosIRnd"
          chnset    k(0.05     ), "PosA"
          chnset    k(0.5     ), "PosF"
          chnset    k(1), "KybdScale"
          chnset    k(0), "KybdShift"
          chnset    k(0.006   ), "vibamp"
          chnset    k(3.5     ), "vibf"
          chnset    k(2  ), "VibRise"
          chnset    k(1    ), "Dereg"
          chnset    k(0   ), "legato"
          chnset    k(1  ), "LegMode"
          chnset    k(0.2  ), "LegTime"
          chnset    k(0.4), "RvbDryWet"
          chnset    k(0.7  ), "RvbSize"
          chnset    k(0.2 ), "PanWidth"
          chnset    k(2    ), "level"
          chnset    k(1   ), "Layers"
          chnset    k(2 ), "IntSemis"
          chnset    k(0   ), "Detune"
          endif
          if kpreset==3 then
          chnset    k(0.001     ), "PAtt"
          chnset    k(-90  ), "PAttLev"
          chnset    k(1     ), "PDec"
          chnset    k(-13     ), "PSus"
          chnset    k(2     ), "PRel"
          chnset    k(0.05   ), "BowPos"
          chnset    k(0.007  ), "PosIRnd"
          chnset    k(0.176     ), "PosA"
          chnset    k(0.1     ), "PosF"
          chnset    k(1), "KybdScale"
          chnset    k(0), "KybdShift"
          chnset    k(0.009   ), "vibamp"
          chnset    k(0.29     ), "vibf"
          chnset    k(7  ), "VibRise"
          chnset    k(0.177    ), "Dereg"
          chnset    k(0   ), "legato"
          chnset    k(1  ), "LegMode"
          chnset    k(0.2  ), "LegTime"
          chnset    k(0.3), "RvbDryWet"
          chnset    k(0.8  ), "RvbSize"
          chnset    k(0.53 ), "PanWidth"
          chnset    k(0.8    ), "level"
          chnset    k(1   ), "Layers"
          chnset    k(2 ), "IntSemis"
          chnset    k(0   ), "Detune"
          endif
          if kpreset==4 then
          chnset    k(0.001     ), "PAtt"
          chnset    k(-11.8  ), "PAttLev"
          chnset    k(0.43     ), "PDec"
          chnset    k(-90     ), "PSus"
          chnset    k(0.1     ), "PRel"
          chnset    k(0.21   ), "BowPos"
          chnset    k(0.007  ), "PosIRnd"
          chnset    k(0.00     ), "PosA"
          chnset    k(0.0     ), "PosF"
          chnset    k(1), "KybdScale"
          chnset    k(0), "KybdShift"
          chnset    k(0.028   ), "vibamp"
          chnset    k(9.5     ), "vibf"
          chnset    k(2  ), "VibRise"
          chnset    k(0.177    ), "Dereg"
          chnset    k(1   ), "legato"
          chnset    k(1  ), "LegMode"
          chnset    k(0.2  ), "LegTime"
          chnset    k(0.4), "RvbDryWet"
          chnset    k(0.7  ), "RvbSize"
          chnset    k(0.5 ), "PanWidth"
          chnset    k(2.5    ), "level"
          chnset    k(1   ), "Layers"
          chnset    k(2 ), "IntSemis"
          chnset    k(0   ), "Detune"
          endif
          if kpreset==5 then
          chnset    k(0.17     ), "PAtt"
          chnset    k(-11.9  ), "PAttLev"
          chnset    k(3     ), "PDec"
          chnset    k(-29.3     ), "PSus"
          chnset    k(0.1     ), "PRel"
          chnset    k(0.25   ), "BowPos"
          chnset    k(0.007  ), "PosIRnd"
          chnset    k(0.028     ), "PosA"
          chnset    k(25.6     ), "PosF"
          chnset    k(1), "KybdScale"
          chnset    k(0), "KybdShift"
          chnset    k(0.007   ), "vibamp"
          chnset    k(1.5     ), "vibf"
          chnset    k(2  ), "VibRise"
          chnset    k(1    ), "Dereg"
          chnset    k(1   ), "legato"
          chnset    k(1  ), "LegMode"
          chnset    k(0.044  ), "LegTime"
          chnset    k(0.6), "RvbDryWet"
          chnset    k(0.54  ), "RvbSize"
          chnset    k(0.002 ), "PanWidth"
          chnset    k(3    ), "level"
          chnset    k(1   ), "Layers"
          chnset    k(2 ), "IntSemis"
          chnset    k(0   ), "Detune"
          endif
          if kpreset==6 then
          chnset    k(0.5     ), "PAtt"
          chnset    k(-0.4  ), "PAttLev"
          chnset    k(0.277     ), "PDec"
          chnset    k(-90     ), "PSus"
          chnset    k(0.1     ), "PRel"
          chnset    k(0.127236   ), "BowPos"
          chnset    k(0.05  ), "PosIRnd"
          chnset    k(0.05     ), "PosA"
          chnset    k(0.5     ), "PosF"
          chnset    k(1), "KybdScale"
          chnset    k(0), "KybdShift"
          chnset    k(0.006   ), "vibamp"
          chnset    k(3.5     ), "vibf"
          chnset    k(2  ), "VibRise"
          chnset    k(1    ), "Dereg"
          chnset    k(0   ), "legato"
          chnset    k(1  ), "LegMode"
          chnset    k(0.2  ), "LegTime"
          chnset    k(0.4), "RvbDryWet"
          chnset    k(0.7  ), "RvbSize"
          chnset    k(0.2 ), "PanWidth"
          chnset    k(0.2    ), "level"
          chnset    k(1   ), "Layers"
          chnset    k(2 ), "IntSemis"
          chnset    k(0   ), "Detune"
          endif
          if kpreset==7 then
          chnset    k(0.5     ), "PAtt"
          chnset    k(-15  ), "PAttLev"
          chnset    k(1     ), "PDec"
          chnset    k(-15     ), "PSus"
          chnset    k(0.1     ), "PRel"
          chnset    k(0.1   ), "BowPos"
          chnset    k(0.05  ), "PosIRnd"
          chnset    k(0.05     ), "PosA"
          chnset    k(0.5     ), "PosF"
          chnset    k(0.95), "KybdScale"
          chnset    k(6), "KybdShift"
          chnset    k(0.013   ), "vibamp"
          chnset    k(0.3     ), "vibf"
          chnset    k(0  ), "VibRise"
          chnset    k(3.6    ), "Dereg"
          chnset    k(0   ), "legato"
          chnset    k(1  ), "LegMode"
          chnset    k(0.2  ), "LegTime"
          chnset    k(0.5), "RvbDryWet"
          chnset    k(0.56  ), "RvbSize"
          chnset    k(1 ), "PanWidth"
          chnset    k(0.75    ), "level"
          chnset    k(1   ), "Layers"
          chnset    k(2 ), "IntSemis"
          chnset    k(0   ), "Detune"
          endif
          if kpreset==8 then
          chnset    k(0.001     ), "PAtt"
          chnset    k(-4.96  ), "PAttLev"
          chnset    k(0.261     ), "PDec"
          chnset    k(-16     ), "PSus"
          chnset    k(0.1     ), "PRel"
          chnset    k(0.127236   ), "BowPos"
          chnset    k(0.004  ), "PosIRnd"
          chnset    k(0.009     ), "PosA"
          chnset    k(0.5     ), "PosF"
          chnset    k(0.235), "KybdScale"
          chnset    k(60), "KybdShift"
          chnset    k(0.006   ), "vibamp"
          chnset    k(3.5     ), "vibf"
          chnset    k(2  ), "VibRise"
          chnset    k(1    ), "Dereg"
          chnset    k(0   ), "legato"
          chnset    k(1  ), "LegMode"
          chnset    k(0.2  ), "LegTime"
          chnset    k(0.76), "RvbDryWet"
          chnset    k(0.85  ), "RvbSize"
          chnset    k(0.2 ), "PanWidth"
          chnset    k(1    ), "level"
          chnset    k(1   ), "Layers"
          chnset    k(2 ), "IntSemis"
          chnset    k(0   ), "Detune"
          endif
          if kpreset==9 then
          chnset    k(0.001     ), "PAtt"
          chnset    k(-4.96  ), "PAttLev"
          chnset    k(0.261     ), "PDec"
          chnset    k(-16     ), "PSus"
          chnset    k(0.1     ), "PRel"
          chnset    k(0.127236   ), "BowPos"
          chnset    k(0.004  ), "PosIRnd"
          chnset    k(0.114     ), "PosA"
          chnset    k(1.6     ), "PosF"
          chnset    k(1), "KybdScale"
          chnset    k(0), "KybdShift"
          chnset    k(0.069   ), "vibamp"
          chnset    k(0.018     ), "vibf"
          chnset    k(0  ), "VibRise"
          chnset    k(0.872    ), "Dereg"
          chnset    k(0   ), "legato"
          chnset    k(1  ), "LegMode"
          chnset    k(0.2  ), "LegTime"
          chnset    k(0.46), "RvbDryWet"
          chnset    k(0.85  ), "RvbSize"
          chnset    k(1 ), "PanWidth"
          chnset    k(1.5    ), "level"
          chnset    k(1   ), "Layers"
          chnset    k(2 ), "IntSemis"
          chnset    k(0   ), "Detune"
          endif
          if kpreset==10 then
          chnset    k(0.001     ), "PAtt"
          chnset    k(-4.96  ), "PAttLev"
          chnset    k(0.261     ), "PDec"
          chnset    k(-16     ), "PSus"
          chnset    k(0.1     ), "PRel"
          chnset    k(0.127236   ), "BowPos"
          chnset    k(0.004  ), "PosIRnd"
          chnset    k(0.009     ), "PosA"
          chnset    k(0.5     ), "PosF"
          chnset    k(1), "KybdScale"
          chnset    k(0), "KybdShift"
          chnset    k(0.006   ), "vibamp"
          chnset    k(3.5     ), "vibf"
          chnset    k(2  ), "VibRise"
          chnset    k(1    ), "Dereg"
          chnset    k(1   ), "legato"
          chnset    k(1  ), "LegMode"
          chnset    k(0.2  ), "LegTime"
          chnset    k(0.76), "RvbDryWet"
          chnset    k(0.85  ), "RvbSize"
          chnset    k(0.2 ), "PanWidth"
          chnset    k(1    ), "level"
          chnset    k(1   ), "Layers"
          chnset    k(2 ), "IntSemis"
          chnset    k(0   ), "Detune"
          endif
          endif
          endin

          instr     2
gkNoteTrig init      1                                  ; at the beginning of a new note set note trigger flag to '1'
inum      =         p4
gknum     =         inum
ivel      =         1*p5/127                            ; read in midi note velocity

          if i(gklegato)==0 then                        ; if we are *not* in legato mode...

aL, aR    RecursiveInstrument inum - (i(gkDetune)*0.01*0.5), ivel, i(gkLayers), i(gkIntSemis)+(i(gkDetune)*0.01)
          outs      aL*.98, aR*.98                      ; send audio to outputs

          else                                          ; otherwise... (i.e. legato mode)
iactive   =         i(gkactive)                         ; number of active notes of instr 3 (note in release are disregarded)
          if iactive==0 then                            ; ...if no notes are active
iCount    =         1
loop2:
          event_i   "i", p1+1, 0, 3600, inum - (i(gkDetune)*0.01*0.5), ivel, (iCount-1)*(i(gkIntSemis)+(i(gkDetune)*0.01)) ; ...start a new held note
          loop_le   iCount, 1, i(gkLayers), loop2
          endif
          endif
          endin

          instr     3
          if i(gklegato)==1 then                        ; if we are in legato mode...
krel      release                                       ; sense when note has been released
; gkactive = 1-krel   ;if note is in release, gkactive=0, otherwise=1
gkactive  =         1-krel                              ; if note is in release, gkactive=0, otherwise=1
          if krel==0 then
ktrig     changed   gknum                               ; ...GENERATE A TRIGGER IS A NEW NOTE NUMBER IS GENERATED (FROM INSTR. 1)
gkNoteTrig =         0
          endif
kOldNum   init      p4                                  ; OLD NOTE NUMBER = FIRST NOTE NUMBER UPON INITIAL NOTE BEING PLAYED
          if ktrig=1 then                               ; IF A NEW (LEGATO) NOTE HAS BEEN PRESSED
          reinit    S_CURVE_2                           ; BEGIN A REINITIALISATION PASS FROM LABEL
          endif                                         ; END OF CONDITIONAL BRANCH
S_CURVE_2:                                              ; A LABEL. REINITIALISATION BEGINS FROM HERE.
iLegMode  =         1                                   ; Polyphony: Mode, 1 to 2: Fixed Rate | Fixed Time
idiff     =         iLegMode == 0 ? 1+abs(i(gknum)-i(kOldNum)) : 1 ; ABSOLUTE DIFFERENCE BETWEEN OLD NOTE AND NEW NOTE IN STEPS (+ 1)
knum      sspline   (gkLegTime*idiff)+ksmps/sr, i(kOldNum), i(gknum), 1 ; CALL sspline UDO (PORTAMENTO TIME MULTIPLIED BY NOTE GAP (idiff))
          rireturn                                      ; RETURN FROM INITIALISATION PASS
kOldNum   =         knum                                ; SET OLD NUMBER CURRENT NUMBER
kactive   active    p1-1                                ; ...check number of active midi notes (previous instrument)
          if kactive==0 then                            ; if no midi notes are active...
          turnoff                                       ; ... turn this instrument off
          endif
          else                                          ; otherwise... (polyphonic / non-legato mode)
knum      =         p4
          endif

knum      +=        p6

iPAtt     =         0.1                                 ; Bow pressure: Attack, 0.001 to 3
iPAttLev  =         -0.4                                ; Bow pressure: Attack level, -90 to -0.4
iPDec     =         0.1                                 ; Bow pressure: Decay, 0.001 to 3
iPSus     =         -90                                 ; Bow pressure: Sustain, -90 to -0.4
iPRel     =         0.1                                 ; Bow pressure: Release, 0.001 to 3

; KEYBOARD NOTE NUMBER SCALING
knum      =         (knum*gkKybdScale)+gkKybdShift

kcps      =         cpsmidinn(knum)
ivel      =         p5

; bow pressure envelope
kpres     expsegr   90, iPAtt, -iPAttLev, iPDec, -iPSus, iPRel, 90
; PITCH BEND INFORMATION IS READ
aenv      linsegr   1, 3600, 1, 0.01+iPRel, 0           ; ANTI-CLICK ENVELOPE

; vibrato
kRndVibF  rspline   -gkDereg, gkDereg, 2, 5             ; deregulation of vibrato amplitude and frequency for more humanistic results
kvibf     =         gkvibf * (2 ^ kRndVibF)
kRndVibA  rspline   -gkDereg, gkDereg, 2, 5
kvibamp   =         gkvibamp * (2 ^ kRndVibA)
          if i(gkVibRise)>0 then                        ; vibrato amplitude envelope
kVibEnv   transeg   0, i(gkVibRise), 4, 1
kvibamp   =         kvibamp * kVibEnv
          endif

abow      wgbowSR   ivel*0.7, kcps, kpres, gkBowPos, kvibf, kvibamp, givibwav, 20, gkPosA, gkPosF, i(gkPosIRnd)

; kporttime linseg 0,0.001,0.05
; if gkPosA>0 then      ; random spline randomise bowing position
; kRatMod rspline -gkPosA,gkPosA,gkPosF*0.5,gkPosF*2
; kBowPos  mirror gkBowPos + kRatMod, 0, 1
; else
; kBowPos  portk gkBowPos, kporttime
; endif
; iPosRnd random -i(gkPosIRnd), i(gkPosIRnd)   ; init time bow random position
; kBowPos mirror kBowPos + iPosRnd, 0, 1
; abow wgbow ivel*0.7, kcps, kpres, kBowPos, kvibf, kvibamp, givibwav, 20

abow      =         abow * aenv * gklevel

ipan      random    0, 1
aL, aR    pan2      abow, 0.5 + ((ipan-0.5)*gkPanWidth)

aL        delay     aL, (ipan     * i(gkPanWidth) * 0.1) + ksmps/sr
aR        delay     aR, ((1-ipan) * i(gkPanWidth) * 0.1) + ksmps/sr

gasendL   =         gasendL + (aL * gkWet)
gasendR   =         gasendR + (aR * gkWet)

          outs      (aL * gkDry)*.98, (aR * gkDry)*.98  ; SEND AUDIO TO OUTPUTS
          endin

          instr     999
aL, aR    reverbsc  gasendL, gasendR, gkRvbSize, 8000
          outs      aL*.98, aR*.98
          clear     gasendL, gasendR
          endin
</CsInstruments>
<CsScore>
i 1   0 40
i 999 0 40
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
