<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-grain3-player.csd: Granular Player with Grain3
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr set by host

gichans   init      0
giReady   init      0
gSfilepath =         "808loop.wav"

; WINDOWING FUNCTIONS USED TO DYNAMICALLY SHAPE THE GRAINS
; NUM | INIT_TIME | SIZE | GEN_ROUTINE | PARTIAL_NUM | STRENGTH | PHASE
; GRAIN ENVELOPE WINDOW FUNCTION TABLES:
giwfn1    ftgen     0, 0, 131072, 20, 2, 1                      ; HANNING
iTime     =         15000
giwfn2    ftgen     0, 0, 131072, 7, 0, iTime, 1, 131072-iTime, 0 ; PERCUSSIVE - GEN08
giwfn3    ftgen     0, 0, 131072, 7, 0, 3072, 1, 128000, 0      ; PERCUSSIVE - STRAIGHT SEGMENTS
giwfn4    ftgen     0, 0, 131072, 5, 0.001, 3072, 1, 128000, 0.001 ; PERCUSSIVE - EXPONENTIAL SEGMENTS
giwfn5    ftgen     0, 0, 131072, 7, 0, 1536, 1, 128000, 1, 1536, 0 ; GATE - WITH DE-CLICKING RAMP UP AND RAMP DOWN SEGMENTS
giwfn6    ftgen     0, 0, 131072, 7, 0, 131072-iTime, 1, iTime, 0 ; REVERSE PERCUSSIVE - GEN08
giwfn7    ftgen     0, 0, 131072, 7, 0, 128000, 1, 3072, 0      ; REVERSE PERCUSSIVE - STRAIGHT SEGMENTS
giwfn8    ftgen     0, 0, 131072, 5, 0.001, 128000, 1, 3072, 0.001 ; REVERSE PERCUSSIVE - EXPONENTIAL SEGMENTS

giTriangle ftgen     0, 0, 4097, 20, 3

          opcode    Grain3b, a, kkkkkkkkkkiiikkiiikk
kpch, kphs, kspd, kfreeze, krange, kshape, kfmd, kpmd, kdur, kdens, imaxovr, isfn, iwfn, kfrpow, kprpow, iseed, imode, \
                      iPhsMode, kDensRnd, kSizeRnd xin

          if iPhsMode==1 then
kptr      =         kphs * (nsamp(isfn)/ftlen(isfn))            ; MATHEMATICALLY REINTERPRET USER INPUTTED PHASE VALUE INTO A FORMAT THAT IS USABLE AS AN INPUT ARGUMENT BY THE grain3 OPCODE

          elseif iPhsMode==2 then
kspd      *=        1 - kfreeze
          if kshape==1 then
kptr      phasor    (kspd * sr) / (nsamp(isfn) * krange)
kpch      =         kpch-kspd
          elseif kshape==2 then
kptr      oscili    1, (kspd * sr) / (nsamp(isfn) * krange * 2), giTriangle
kptrPrev  init      0
kpch      =         kptr > kptrPrev ? kpch - kspd : kpch + kspd
kptrPrev  =         kptr
          endif
kptr      *=        krange
kptr      mirror    kptr + kphs, 0, 1

kptr      =         kptr * (nsamp(isfn) / ftlen(isfn) )         ; MATHEMATICALLY REINTERPRET USER INPUTTED PHASE VALUE INTO A FORMAT THAT IS USABLE AS AN INPUT ARGUMENT BY THE grain3 OPCODE

          endif

kpch      =         (sr * kpch) / (ftlen(isfn) )                ; MATHEMATICALLY REINTERPRET USER INPUTTED PITCH RATIO VALUE INTO A FORMAT THAT IS USABLE AS AN INPUT ARGUMENT BY THE grain3 OPCODE - ftlen(x) FUNCTION RETURNS THE LENGTH OF A FUNCTION TABLE (no. x), REFER TO MANUAL FOR MORE INFO.
; kfmd          =        (sr * (kfmd * kpch)) / ftlen(isfn)
kfmd      =         (sr * (kfmd)) / ftlen(isfn)

ktrig     metro     kdens                                       ; TRIGGERS IN SYNC WITH GRAIN GENERATION

kDensRnd  trandom   ktrig, -kDensRnd, kDensRnd                  ; CREATE A RANDOM OFFSET FACTOR THAT WILL BE APPLIED TO FOR DENSITY
kdens     *=        octave(kDensRnd)

kSizeRnd  trandom   ktrig, -kSizeRnd, kSizeRnd                  ; CREATE A RANDOM OFFSET FACTOR THAT WILL BE APPLIED TO FOR DENSITY
kdur      *=        octave(kSizeRnd)

asig      grain3    kpch, kptr, kfmd, kpmd, kdur, kdens, imaxovr, isfn, iwfn, kfrpow, kprpow, iseed, imode
          xout      asig

          endop

          opcode    NextPowerOf2i, i, i
iInVal    xin
icount    =         1
LOOP:
          if 2^icount>iInVal then
          goto DONE
          else
icount    =         icount + 1
          goto LOOP
          endif
DONE:
          xout      2 ^ icount
          endop

          opcode    FileNameFromPath, S, S                      ; Extract a file name (as a string) from a full path (also as a string)
Ssrc      xin                                                   ; Read in the file path string
icnt      strlen    Ssrc                                        ; Get the length of the file path string
LOOP:                                                           ; Loop back to here when checking for a backslash
iasc      strchar   Ssrc, icnt                                  ; Read ascii value of current letter for checking
          if iasc==92 igoto ESCAPE                              ; If it is a backslash, escape from loop
          loop_gt   icnt, 1, 0, LOOP                            ; Loop back and decrement counter which is also used as an index into the string
ESCAPE:                                                         ; Escape point once the backslash has been found
Sname     strsub    Ssrc, icnt+1, -1                            ; Create a new string of just the file name
          xout      Sname                                       ; Send it back to the caller instrument
          endop

          opcode    ParallelWidgets, k, SS
SStr1, SStr2 xin
k1        chnget    SStr1
k2        chnget    SStr2
          if changed:k(k1)==1 then
          chnset    k1, SStr2
          elseif changed:k(k2)==1 then
          chnset    k2, SStr1
          endif
          xout      k1
          endop

          instr     1
kPortTime linseg    0, 0.01, 0.001
gkloop    chnget    "loop"
gkPlayStop init      0                                          ; Play/stop

gkPhsMode init      2                                           ; Ptr mode, 1 to 2: Manual | Speed

gklevel   =         0.7                                         ; Control level, 0 to 3
gklevel   port      gklevel, 0.05
gkdur     init      0.15                                        ; Size, 0.01 to 5
gkpch     =         1                                           ; Transpose, -2 to 2
gkpch     portk     gkpch, kPortTime
gkLPF     init      0                                           ; Lowpass

gkwfn     init      1                                           ; Window, 1 to 8: Hanning | Perc. 1 | Perc. 2 | Perc. 3 | Gate | Rev Perc. 1 | Rev.Perc 2 | Rev.Perc 3

gkspd     init      1                                           ; Speed, -2 to 2
gkfreeze  init      0                                           ; Freeze
gkrange   init      1                                           ; Range, 0.01 to 1
gkshape   init      1                                           ; Shape, 1 to 2: phasor | tri.
gkfmd     init      0                                           ; Randomize: Transposition modulation, 0 to 0.3
gkpmd     init      0                                           ; Randomize: Ptr modulation, 0 to 1
gkDensRnd init      0                                           ; Randomize: Density modulation, 0 to 2
gkSizeRnd init      0                                           ; Randomize: Size modulation, 0 to 8
gkDensLFODep init      0                                        ; LFO: Density, -4 to 4
gkAmpLFODep init      0                                         ; LFO: Amplitude, -1 to 1
gkSizeLFODep init      0                                        ; LFO: Size, -2 to 2
gkLFORte  init      0.1                                         ; LFO: Rate, 0.01 to 8
gkDualOnOff init      0                                         ; Voice 2: On
gkDensRatio ParallelWidgets "DensRatio", "DensRatioN"
gkPtrDiff ParallelWidgets "PtrDiff", "PtrDiffN"
gkTransDiff ParallelWidgets "TransDiff", "TransDiffN"
gkDelay   =         0                                           ; Voice 2: Delay, 0 to 1
gkDelay   port      gkDelay, 0.1

          if changed(gkPhsMode)==1 then
          if gkPhsMode==1 then

          elseif gkPhsMode==2 then

          endif
          endif

gSfilepath =         "808loop.wav"
kNewFileTrg changed   gSfilepath                                ; if a new file is loaded generate a trigger
          if kNewFileTrg==1 then                                ; if a new file has been loaded...
          event     "i", 99, 0, 0                               ; call instrument to update sample storage function table
          endif

; START/STOP SOUNDING INSTRUMENT
ktrig     trigger   gkPlayStop, 0.5, 0
          schedkwhen ktrig, 0, 0, 2, 0, -1

; MOUSE SCRUBBING
gkMOUSE_DOWN_RIGHT chnget    "MOUSE_DOWN_RIGHT"                 ; Read in mouse left click status
kStartScrub trigger   gkMOUSE_DOWN_RIGHT, 0.5, 0
          if gkMOUSE_DOWN_RIGHT==1 then
          if kStartScrub==1 then
          reinit    RAMP_FUNC
          endif
RAMP_FUNC:
krampup   linseg    0, 0.001, 1
          rireturn
kMOUSE_X  chnget    "MOUSE_X"
kMOUSE_Y  chnget    "MOUSE_Y"
kMOUSE_X  =         (kMOUSE_X - 5) / 930
kMOUSE_Y  portk     1 - ((kMOUSE_Y - 5) / 170), krampup * 0.05  ; SOME SMOOTHING OF DENSITY CHANGES VIA THE MOUSE ENHANCES PERFORMANCE RESULTS. MAKE ANY ADJUSTMENTS WITH ADDITIONAL CONSIDERATION OF guiRefresh VALUE
gkphs     limit     kMOUSE_X, 0, 1
gkdens    limit     ((kMOUSE_Y^3) * 499) + 1, 1, 500
          schedkwhen kStartScrub, 0, 0, 2, 0, -1
          else
gkphs     init      0                                           ; Manual, 0 to 1
gkdens    init      20                                          ; Density, 0.2 to 500
          endif

          endin

          instr     99                                          ; load sound file
gichans   filenchnls gSfilepath                                 ; derive the number of channels (mono=1,stereo=2) in the sound file
iFtlen    NextPowerOf2i filelen:i(gSfilepath)*sr
gitableL  ftgen     1, 0, iFtlen, 1, gSfilepath, 0, 0, 1
          if gichans==2 then
gitableR  ftgen     2, 0, iFtlen, 1, gSfilepath, 0, 0, 2
          endif
giReady   =         1                                           ; if no string has yet been loaded giReady will be zero

; WRITE FILE NAME TO GUI
Sname     FileNameFromPath gSfilepath                           ; Call UDO to extract file name from the full path

          endin

          instr     2                                           ; triggered by 'play/stop' button

          if gkPlayStop==0&&gkMOUSE_DOWN_RIGHT==0 then
          turnoff
          endif
          if giReady = 1 then                                   ; i.e. if a file has been loaded

; ENVELOPE
iAttTim   =         0                                           ; Envelope: Attack, 0 to 5
iRelTim   =         0.05                                        ; Envelope: Release, 0.01 to 5
          if iAttTim>0 then                                     ; is amplitude envelope attack time is greater than zero...
aenv      cossegr   0, iAttTim, 1, iRelTim, 0                   ; create an amplitude envelope with an attack, a sustain and a release segment (senses realtime release)
          else
aenv      cossegr   1, iRelTim, 0                               ; create an amplitude envelope with a sustain and a release segment (senses realtime release)
          endif

kporttime linseg    0, 0.001, 0.05                              ; portamento time function. (Rises quickly from zero to a held value.)

kSwitch   changed   gkPhsMode, gkwfn
          if kSwitch==1 then                                    ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                                       ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif
START:
iwfn      =         giwfn1 + i(gkwfn) - 1

; LFO
kDensLFO  poscil    gkDensLFODep, gkLFORte
kdens     =         gkdens * octave(kDensLFO)
kAmpLFO   poscil    gkAmpLFODep * 0.5, gkLFORte
klevel    =         gklevel * (1 - ((kAmpLFO + (abs(gkAmpLFODep) * 0.5)) ^ 2))
kSizeLFO  poscil    gkSizeLFODep, gkLFORte
kdur      =         gkdur * octave(kSizeLFO)

iPhsMode  =         i(gkMOUSE_DOWN_RIGHT)==1?1 : i(gkPhsMode)

          if gichans==1 then                                    ; if mono...
a1        Grain3b   gkpch, gkphs, gkspd, gkfreeze, gkrange, gkshape, gkfmd, gkpmd, kdur, kdens, 600, 1, iwfn, -2, -2, \
                      rnd(1000), 8, iPhsMode, gkDensRnd, gkSizeRnd
          if gkDualOnOff==1 then
a1b       Grain3b   gkpch + gkTransDiff, gkphs + gkPtrDiff, gkspd, gkfreeze, gkrange, gkshape, gkfmd, gkpmd, kdur, \
                      kdens*gkDensRatio, 600, 1, iwfn, -2, -2, rnd(1000), 8, iPhsMode, gkDensRnd, gkSizeRnd
          if gkDelay>0 then
a1b       vdelay    a1b, (gkDelay * 1000) / kdens, 5000
          endif
a1        +=        a1b
          endif
          if gkLPF==1 then                                      ; anti-quantisation filter
kcf       =         limit:k(abs(gkpch), 0.001, 1)^2
a1        butlp     a1, (sr/2) * a(kcf)
          endif
          outs      (a1 * aenv * klevel)*.12, (a1 * aenv * klevel)*.12 ; send mono audio to both outputs
          elseif gichans==2 then                                ; otherwise, if stereo...
a1        Grain3b   gkpch, gkphs, gkspd, gkfreeze, gkrange, gkshape, gkfmd, gkpmd, kdur, kdens, 600, 1, iwfn, -2, -2, \
                      rnd(1000), 8, iPhsMode, gkDensRnd, gkSizeRnd
a2        Grain3b   gkpch, gkphs, gkspd, gkfreeze, gkrange, gkshape, gkfmd, gkpmd, kdur, kdens, 600, 2, iwfn, -2, -2, \
                      rnd(1000), 8, iPhsMode, gkDensRnd, gkSizeRnd
          if gkDualOnOff==1 then
a1b       Grain3b   gkpch+gkTransDiff, gkphs+gkPtrDiff, gkspd, gkfreeze, gkrange, gkshape, gkfmd, gkpmd, kdur, \
                      kdens*gkDensRatio, 600, 1, iwfn, -2, -2, rnd(1000), 8, iPhsMode, gkDensRnd, gkSizeRnd
a2b       Grain3b   gkpch+gkTransDiff, gkphs+gkPtrDiff, gkspd, gkfreeze, gkrange, gkshape, gkfmd, gkpmd, kdur, \
                      kdens*gkDensRatio, 600, 2, iwfn, -2, -2, rnd(1000), 8, iPhsMode, gkDensRnd, gkSizeRnd
          if gkDelay>0 then
a1b       vdelay    a1b, (gkDelay * 1000) / kdens, 5000
a2b       vdelay    a2b, (gkDelay * 1000) / kdens, 5000
          endif
a1        +=        a1b
a2        +=        a2b
          endif
          if gkLPF==1 then                                      ; anti-quantisation filter
kcf       =         limit:k(abs(gkpch), 0.001, 1)^2
a1        butlp     a1, (sr/2) * a(kcf)
a2        butlp     a2, (sr/2) * a(kcf)
          endif
          outs      (a1 * aenv * klevel)*.12, (a2 * aenv * klevel)*.12 ; send stereo signal to outputs
          endif
          rireturn

          endif
          endin

          instr     3                                           ; MIDI note triggered version
icps      =         cpsmidinn(p4)                               ; read in midi note data as cycles per second
iamp      =         1*p5/127                                    ; read in midi velocity (as a value within the range 0 - 1)
kBend     init      0
iAttTim   =         0                                           ; Envelope: Attack, 0 to 5
iRelTim   =         0.05                                        ; Envelope: Release, 0.01 to 5
iMidiRef  =         60                                          ; MidiRef, 0 to 127

          if giReady = 1 then                                   ; i.e. if a file has been loaded
iAttTim   =         0                                           ; Envelope: Attack, 0 to 5
iRelTim   =         0.05                                        ; Envelope: Release, 0.01 to 5
          if iAttTim>0 then                                     ; is amplitude envelope attack time is greater than zero...
aenv      cossegr   0, iAttTim, 1, iRelTim, 0                   ; create an amplitude envelope with an attack, a sustain and a release segment (senses realtime release)
          else
aenv      cossegr   1, iRelTim, 0                               ; create an amplitude envelope with a sustain and a release segment (senses realtime release)
          endif

kporttime linseg    0, 0.001, 0.05                              ; portamento time function. (Rises quickly from zero to a held value.)

kBend     portk     kBend, kporttime
kdens     =         icps * semitone(kBend) * (cpsmidinn(iMidiRef)/cpsmidinn(60))

kSwitch   changed   gkPhsMode, gkwfn
          if kSwitch==1 then                                    ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                                       ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif
START:
iwfn      =         giwfn1 + i(gkwfn) - 1

; LFO
kDensLFO  poscil    gkDensLFODep, gkLFORte
kdens     =         kdens * octave(kDensLFO)
kAmpLFO   poscil    gkAmpLFODep * 0.5, gkLFORte
klevel    =         gklevel * (1 - ((kAmpLFO + (abs(gkAmpLFODep) * 0.5)) ^ 2))
kSizeLFO  poscil    gkSizeLFODep, gkLFORte
kdur      =         gkdur * octave(kSizeLFO)

iPhsMode  =         i(gkMOUSE_DOWN_RIGHT) == 1 ? 1 : i(gkPhsMode)

          if gichans==1 then                                    ; if mono...
a1        Grain3b   gkpch, gkphs, gkspd, gkfreeze, gkrange, gkshape, gkfmd, gkpmd, kdur, kdens, 600, 1, iwfn, -2, -2, \
                      rnd(1000), 8, iPhsMode, gkDensRnd, gkSizeRnd
          if gkDualOnOff==1 then
a1b       Grain3b   gkpch + gkTransDiff, gkphs + gkPtrDiff, gkspd, gkfreeze, gkrange, gkshape, gkfmd, gkpmd, kdur, \
                      kdens*gkDensRatio, 600, 1, iwfn, -2, -2, rnd(1000), 8, iPhsMode, gkDensRnd, gkSizeRnd
          if gkDelay>0 then
a1b       vdelay    a1b, (gkDelay * 1000) / kdens, 5000
          endif
a1        +=        a1b
          endif
          outs      (a1 * aenv * klevel)*.12, (a1 * aenv * klevel)*.12 ; send mono audio to both outputs
          if gkLPF==1 then                                      ; anti-quantisation filter
kcf       =         limit:k(abs(gkpch), 0.001, 1)^2
a1        butlp     a1, (sr/2) * a(kcf)
          endif
          elseif gichans==2 then                                ; otherwise, if stereo...
a1        Grain3b   gkpch, gkphs, gkspd, gkfreeze, gkrange, gkshape, gkfmd, gkpmd, kdur, kdens, 600, 1, iwfn, -2, -2, \
                      rnd(1000), 8, iPhsMode, gkDensRnd, gkSizeRnd
a2        Grain3b   gkpch, gkphs, gkspd, gkfreeze, gkrange, gkshape, gkfmd, gkpmd, kdur, kdens, 600, 2, iwfn, -2, -2, \
                      rnd(1000), 8, iPhsMode, gkDensRnd, gkSizeRnd
          if gkDualOnOff==1 then
a1b       Grain3b   gkpch+gkTransDiff, gkphs+gkPtrDiff, gkspd, gkfreeze, gkrange, gkshape, gkfmd, gkpmd, kdur, \
                      kdens*gkDensRatio, 600, 1, iwfn, -2, -2, rnd(1000), 8, iPhsMode, gkDensRnd, gkSizeRnd
a2b       Grain3b   gkpch+gkTransDiff, gkphs+gkPtrDiff, gkspd, gkfreeze, gkrange, gkshape, gkfmd, gkpmd, kdur, \
                      kdens*gkDensRatio, 600, 2, iwfn, -2, -2, rnd(1000), 8, iPhsMode, gkDensRnd, gkSizeRnd
          if gkDelay>0 then
a1b       vdelay    a1b, (gkDelay * 1000) / kdens, 5000
a2b       vdelay    a2b, (gkDelay * 1000) / kdens, 5000
          endif
a1        +=        a1b
a2        +=        a2b
          endif
          if gkLPF==1 then                                      ; anti-quantisation filter
kcf       =         limit:k(abs(gkpch), 0.001, 1)^2
a1        butlp     a1, (sr/2) * a(kcf)
a2        butlp     a2, (sr/2) * a(kcf)
          endif
          outs      (a1 * aenv * klevel)*.12, (a2 * aenv * klevel)*.12 ; send stereo signal to outputs
          endif
          rireturn

          endif

          endin
</CsInstruments>
<CsScore>
i 99 0 0  ; read the sound file
i 1  0 36
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 0   0.57 48 100
i 3 0.6 0.57 55 80
i 3 1.2 0.57 60 90
i 3 1.8 0.57 63 85
i 3 2.4 0.57 67 95
i 3 3   0.57 72 110
i 3 3.6 0.57 70 90
i 3 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
